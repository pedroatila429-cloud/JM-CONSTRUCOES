create table if not exists public.jm_app_state (
  id integer primary key check (id = 1),
  data jsonb not null,
  version bigint not null default 1
);

alter table public.jm_app_state enable row level security;

revoke all on public.jm_app_state from anon;
grant select, insert, update on public.jm_app_state to authenticated;

drop policy if exists "Authenticated users can read JM state" on public.jm_app_state;
create policy "Authenticated users can read JM state"
  on public.jm_app_state for select to authenticated
  using (auth.uid() is not null);

drop policy if exists "Authenticated users can create JM state" on public.jm_app_state;
create policy "Authenticated users can create JM state"
  on public.jm_app_state for insert to authenticated
  with check (auth.uid() is not null and id = 1);

drop policy if exists "Authenticated users can update JM state" on public.jm_app_state;
create policy "Authenticated users can update JM state"
  on public.jm_app_state for update to authenticated
  using (auth.uid() is not null and id = 1)
  with check (auth.uid() is not null and id = 1);
