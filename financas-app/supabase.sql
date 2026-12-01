-- Cole este script no SQL Editor do Supabase e clique em Run.
create table if not exists public.app_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.app_state enable row level security;
create policy "dono le" on public.app_state for select using ((select auth.uid()) = user_id);
create policy "dono insere" on public.app_state for insert with check ((select auth.uid()) = user_id);
create policy "dono atualiza" on public.app_state for update using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "dono apaga" on public.app_state for delete using ((select auth.uid()) = user_id);
