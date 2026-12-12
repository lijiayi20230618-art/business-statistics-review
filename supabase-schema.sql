create table if not exists public.learning_profiles (user_id uuid primary key references auth.users(id) on delete cascade, data jsonb not null default '{}'::jsonb, updated_at timestamptz not null default now());
alter table public.learning_profiles enable row level security;
create policy "Users can read own learning profile" on public.learning_profiles for select to authenticated using ((select auth.uid()) = user_id);
create policy "Users can insert own learning profile" on public.learning_profiles for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Users can update own learning profile" on public.learning_profiles for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
grant select, insert, update on public.learning_profiles to authenticated;
revoke all on public.learning_profiles from anon;
