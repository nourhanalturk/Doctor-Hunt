-- Allow the completed appointment statuses used by patient feedbacks.
-- The previous constraint only accepted: pending, confirmed, canceled.
-- Additive change: no existing row uses a removed value, so validation passes.
-- Both spellings of cancelled are kept to stay compatible with app code that
-- used the double-l variant.

alter table public.appointments
  drop constraint if exists appointments_status_check;

alter table public.appointments
  add constraint appointments_status_check
  check (
    status in (
      'pending',
      'confirmed',
      'canceled',
      'cancelled',
      'done',
      'completed'
    )
  );
