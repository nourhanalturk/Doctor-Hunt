-- Patient feedbacks & reviews for completed consultations.
-- Additive only: one new table, one summary view, and triggers.
-- No existing table/column is renamed or dropped, so current app builds keep
-- working without changes.
--
-- Run this once from the Supabase dashboard -> SQL Editor.
-- It is idempotent: safe to run again.

-- ---------------------------------------------------------------------------
-- 1. Reviews table
--    - appointment_id is stored as text because the app treats it as a String
--      and the comparison below uses ::text, so it works whether the existing
--      appointments.appointment_id column is uuid or text.
--    - One review per appointment is enforced by a unique index.
--    - patient_id is the Supabase auth user id (same value the app stores in
--      appointments.patient_id).
-- ---------------------------------------------------------------------------
create table if not exists public.doctor_reviews (
  id uuid primary key default gen_random_uuid(),
  appointment_id text not null,
  doctor_id bigint not null
    references public.home_data(id) on delete cascade,
  patient_id uuid not null,
  rating smallint not null,
  comment text,
  created_at timestamptz not null default now(),
  constraint doctor_reviews_rating_range
    check (rating between 1 and 5),
  constraint doctor_reviews_comment_length
    check (comment is null or char_length(comment) <= 500)
);

create unique index if not exists uq_doctor_reviews_appointment
  on public.doctor_reviews (appointment_id);

create index if not exists idx_doctor_reviews_doctor
  on public.doctor_reviews (doctor_id, created_at desc);

create index if not exists idx_doctor_reviews_patient
  on public.doctor_reviews (patient_id, created_at desc);

comment on table public.doctor_reviews is
  'Patient feedback (1-5 stars + optional comment) for a completed consultation.';

-- ---------------------------------------------------------------------------
-- 2. Validate a review against its appointment.
--    Runs as definer so it can read appointments even under RLS. This is the
--    authoritative guard: the review must belong to the same patient/doctor
--    and the appointment must already be done.
-- ---------------------------------------------------------------------------
create or replace function public.validate_doctor_review()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_patient_id text;
  v_doctor_id bigint;
  v_status text;
begin
  select a.patient_id::text, a.doctor_id, lower(coalesce(a.status::text, ''))
    into v_patient_id, v_doctor_id, v_status
    from public.appointments a
   where a.appointment_id::text = new.appointment_id;

  if v_patient_id is null then
    raise exception 'REVIEW_APPOINTMENT_NOT_FOUND';
  end if;

  if v_patient_id <> new.patient_id::text then
    raise exception 'REVIEW_PATIENT_MISMATCH';
  end if;

  if v_doctor_id is null or v_doctor_id <> new.doctor_id then
    raise exception 'REVIEW_DOCTOR_MISMATCH';
  end if;

  if v_status not in ('done', 'completed') then
    raise exception 'REVIEW_APPOINTMENT_NOT_COMPLETED';
  end if;

  new.comment := nullif(btrim(coalesce(new.comment, '')), '');

  return new;
end;
$$;

drop trigger if exists trg_validate_doctor_review on public.doctor_reviews;
create trigger trg_validate_doctor_review
  before insert or update on public.doctor_reviews
  for each row execute function public.validate_doctor_review();

-- ---------------------------------------------------------------------------
-- 3. Keep home_data.rating in sync with real reviews.
--    home_data.rating is what the app already displays, so it now reflects the
--    average of submitted reviews (2 decimals). The seeded value is only kept
--    when a doctor has no reviews left.
-- ---------------------------------------------------------------------------
create or replace function public.refresh_doctor_rating(p_doctor_id bigint)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  update public.home_data h
     set rating = coalesce(
           (
             select round(avg(r.rating)::numeric, 2)
               from public.doctor_reviews r
              where r.doctor_id = p_doctor_id
           ),
           h.rating
         )
   where h.id = p_doctor_id;
end;
$$;

create or replace function public.sync_doctor_rating_from_reviews()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  if tg_op = 'DELETE' then
    perform public.refresh_doctor_rating(old.doctor_id);
    return old;
  end if;

  if tg_op = 'UPDATE' and new.doctor_id <> old.doctor_id then
    perform public.refresh_doctor_rating(old.doctor_id);
  end if;

  perform public.refresh_doctor_rating(new.doctor_id);

  return new;
end;
$$;

drop trigger if exists trg_sync_doctor_rating on public.doctor_reviews;
create trigger trg_sync_doctor_rating
  after insert or update or delete on public.doctor_reviews
  for each row execute function public.sync_doctor_rating_from_reviews();

-- ---------------------------------------------------------------------------
-- 4. Drop reviews when their appointment is deleted, so no orphan feedback
--    stays attached to a removed visit.
-- ---------------------------------------------------------------------------
create or replace function public.delete_reviews_for_appointment()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  delete from public.doctor_reviews
   where appointment_id = old.appointment_id::text;

  return old;
end;
$$;

drop trigger if exists trg_delete_reviews_for_appointment on public.appointments;
create trigger trg_delete_reviews_for_appointment
  after delete on public.appointments
  for each row execute function public.delete_reviews_for_appointment();

-- ---------------------------------------------------------------------------
-- 5. RLS
--    - Any signed-in patient can read reviews (needed to show them later).
--    - A patient can only insert/update/delete their own review.
--    - The trigger above still validates the appointment.
-- ---------------------------------------------------------------------------
alter table public.doctor_reviews enable row level security;

drop policy if exists "doctor_reviews_read_authenticated"
  on public.doctor_reviews;
create policy "doctor_reviews_read_authenticated"
  on public.doctor_reviews
  for select
  to authenticated
  using (true);

drop policy if exists "doctor_reviews_insert_own"
  on public.doctor_reviews;
create policy "doctor_reviews_insert_own"
  on public.doctor_reviews
  for insert
  to authenticated
  with check (patient_id = auth.uid());

drop policy if exists "doctor_reviews_update_own"
  on public.doctor_reviews;
create policy "doctor_reviews_update_own"
  on public.doctor_reviews
  for update
  to authenticated
  using (patient_id = auth.uid())
  with check (patient_id = auth.uid());

drop policy if exists "doctor_reviews_delete_own"
  on public.doctor_reviews;
create policy "doctor_reviews_delete_own"
  on public.doctor_reviews
  for delete
  to authenticated
  using (patient_id = auth.uid());

grant select, insert, update, delete on public.doctor_reviews
  to authenticated;

-- ---------------------------------------------------------------------------
-- 6. Read-only summary per doctor (count + average). Useful later for the
--    doctor details screen. RLS of doctor_reviews still applies
--    (security_invoker).
-- ---------------------------------------------------------------------------
create or replace view public.doctor_review_summary
with (security_invoker = true) as
select
  doctor_id,
  count(*)::int as review_count,
  round(avg(rating)::numeric, 2) as average_rating
from public.doctor_reviews
group by doctor_id;

grant select on public.doctor_review_summary to authenticated;

-- ---------------------------------------------------------------------------
-- 7. Quick verification after running:
--    select to_regclass('public.doctor_reviews');      -- not null
--    select * from public.doctor_review_summary;       -- empty, no error
-- ---------------------------------------------------------------------------
