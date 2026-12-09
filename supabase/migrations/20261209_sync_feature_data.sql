alter table public.calculator_state
  add column if not exists feature_data jsonb not null default '{}'::jsonb;

notify pgrst, 'reload schema';
