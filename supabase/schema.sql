create table if not exists public.calculator_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  principal bigint not null check (principal > 0),
  current_asset bigint not null check (current_asset >= 0),
  previous_asset bigint not null check (previous_asset >= 0),
  client_updated_at timestamptz not null default now()
);

alter table public.calculator_state
  add column if not exists feature_data jsonb not null default '{}'::jsonb;

notify pgrst, 'reload schema';

alter table public.calculator_state enable row level security;

create policy "Users can read their own calculator state"
  on public.calculator_state for select to authenticated
  using ((select auth.uid()) = user_id);

create policy "Users can insert their own calculator state"
  on public.calculator_state for insert to authenticated
  with check ((select auth.uid()) = user_id);

create policy "Users can update their own calculator state"
  on public.calculator_state for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

grant select, insert, update on public.calculator_state to authenticated;
