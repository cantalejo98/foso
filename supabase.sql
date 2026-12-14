-- FOSO · tabla en tu proyecto de Supabase (el mismo de Gastón)
-- Pégalo en Supabase → SQL Editor → New query → Run. Solo hay que hacerlo una vez.
create table if not exists public.foso_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data text not null,
  at bigint not null default 0
);
alter table public.foso_data enable row level security;
drop policy if exists "foso: leer lo propio" on public.foso_data;
drop policy if exists "foso: crear lo propio" on public.foso_data;
drop policy if exists "foso: editar lo propio" on public.foso_data;
create policy "foso: leer lo propio" on public.foso_data for select using (auth.uid() = user_id);
create policy "foso: crear lo propio" on public.foso_data for insert with check (auth.uid() = user_id);
create policy "foso: editar lo propio" on public.foso_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
