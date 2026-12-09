-- Step 1: additive schema for supported / charitable consultations.
-- Safe to run on the existing database: no existing column is renamed or dropped.
-- Old app code keeps working because every new appointments column has a default
-- or is nullable.

-- ---------------------------------------------------------------------------
-- 1. Funding sources
-- ---------------------------------------------------------------------------
create table if not exists public.support_funds (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  sponsor text,
  total_amount numeric(12, 2) not null check (total_amount >= 0),
  remaining_amount numeric(12, 2) not null check (remaining_amount >= 0),
  currency text not null default 'USD',
  status text not null default 'active'
    check (status in ('active', 'paused', 'closed')),
  created_at timestamptz not null default now(),
  constraint support_funds_remaining_lte_total
    check (remaining_amount <= total_amount)
);

-- ---------------------------------------------------------------------------
-- 2. Per-doctor allocation from a funding source
-- ---------------------------------------------------------------------------
create table if not exists public.doctor_support_allocations (
  id uuid primary key default gen_random_uuid(),
  fund_id uuid not null
    references public.support_funds(id) on delete cascade,
  doctor_id bigint not null
    references public.home_data(id) on delete cascade,
  allocated_amount numeric(12, 2) not null default 0
    check (allocated_amount >= 0),
  used_amount numeric(12, 2) not null default 0
    check (used_amount >= 0),
  allocated_hours integer not null default 0
    check (allocated_hours >= 0),
  used_hours integer not null default 0
    check (used_hours >= 0),
  status text not null default 'active'
    check (status in ('active', 'paused', 'closed')),
  created_at timestamptz not null default now(),
  constraint doctor_support_used_lte_allocated
    check (used_amount <= allocated_amount),
  constraint doctor_support_hours_used_lte_allocated
    check (used_hours <= allocated_hours)
);

create index if not exists idx_doctor_support_allocations_doctor
  on public.doctor_support_allocations (doctor_id, status);

create index if not exists idx_doctor_support_allocations_fund
  on public.doctor_support_allocations (fund_id, status);

-- ---------------------------------------------------------------------------
-- 3. Appointment-level support data
-- ---------------------------------------------------------------------------
alter table public.appointments
  add column if not exists consultation_type text not null default 'paid';

alter table public.appointments
  add column if not exists support_status text not null default 'not_required';

alter table public.appointments
  add column if not exists support_document_path text;

alter table public.appointments
  add column if not exists support_fund_id uuid;

alter table public.appointments
  add column if not exists covered_amount numeric(10, 2) not null default 0;

alter table public.appointments
  add column if not exists support_requested_at timestamptz;

alter table public.appointments
  add column if not exists support_reviewed_at timestamptz;

alter table public.appointments
  add column if not exists support_review_note text;

do $$
begin
  if not exists (
    select 1
    from pg_constraint
    where conname = 'appointments_consultation_type_check'
      and conrelid = 'public.appointments'::regclass
  ) then
    alter table public.appointments
      add constraint appointments_consultation_type_check
      check (consultation_type in ('paid', 'supported'));
  end if;
end $$;

do $$
begin
  if not exists (
    select 1
    from pg_constraint
    where conname = 'appointments_support_status_check'
      and conrelid = 'public.appointments'::regclass
  ) then
    alter table public.appointments
      add constraint appointments_support_status_check
      check (support_status in ('not_required', 'pending', 'approved', 'rejected'));
  end if;
end $$;

do $$
begin
  if not exists (
    select 1
    from pg_constraint
    where conname = 'appointments_covered_amount_check'
      and conrelid = 'public.appointments'::regclass
  ) then
    alter table public.appointments
      add constraint appointments_covered_amount_check
      check (covered_amount >= 0);
  end if;
end $$;

do $$
begin
  if not exists (
    select 1
    from pg_constraint
    where conname = 'appointments_support_fund_id_fkey'
      and conrelid = 'public.appointments'::regclass
  ) then
    alter table public.appointments
      add constraint appointments_support_fund_id_fkey
      foreign key (support_fund_id)
      references public.support_funds(id)
      on delete set null;
  end if;
end $$;

create index if not exists idx_appointments_support_status
  on public.appointments (support_status);

create index if not exists idx_appointments_support_fund
  on public.appointments (support_fund_id);

-- ---------------------------------------------------------------------------
-- 4. Supported volunteer hours on the existing availability row.
--    Do not insert a second available_times row for the same doctor/date:
--    the current app uses .single() for doctor_id + available_date.
-- ---------------------------------------------------------------------------
alter table public.available_times
  add column if not exists supported_available_time time[] not null default '{}';

-- ---------------------------------------------------------------------------
-- 5. RLS for new tables only. Existing tables keep their current policies.
--    Only authenticated users can read active funds/allocations; writes stay
--    restricted to the service role (Supabase dashboard / backend jobs).
-- ---------------------------------------------------------------------------
alter table public.support_funds enable row level security;
alter table public.doctor_support_allocations enable row level security;

drop policy if exists "support_funds_read_active_authenticated"
  on public.support_funds;
create policy "support_funds_read_active_authenticated"
  on public.support_funds
  for select
  to authenticated
  using (status = 'active');

drop policy if exists "doctor_support_allocations_read_active_authenticated"
  on public.doctor_support_allocations;
create policy "doctor_support_allocations_read_active_authenticated"
  on public.doctor_support_allocations
  for select
  to authenticated
  using (status = 'active');

-- ---------------------------------------------------------------------------
-- 6. Documentation only: home_data is the app's doctor catalog.
-- ---------------------------------------------------------------------------
comment on table public.home_data is
  'Doctor catalog used by the app (legacy table name; semantically doctor profiles/listings).';
