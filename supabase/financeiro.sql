-- Finanças do Edson (financeiro.edsonmota.com)
-- Projeto Supabase da conta "Edson" (cwqitqccfdowjzhtmkmy). Rodar inteiro no SQL Editor.
-- Só o dono cadastrado em fin_owner lê e grava. Ninguém mais, nem com login.

create table if not exists public.fin_owner (
  user_id uuid primary key references auth.users on delete cascade
);
alter table public.fin_owner enable row level security;
revoke all on public.fin_owner from anon, authenticated;

create or replace function public.fin_is_owner() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.fin_owner where user_id = auth.uid())
$$;
revoke all on function public.fin_is_owner() from public, anon;
grant execute on function public.fin_is_owner() to authenticated;

create table if not exists public.fin_docs (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  path text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, path)
);
alter table public.fin_docs enable row level security;

drop policy if exists "financeiro: so o dono" on public.fin_docs;
create policy "financeiro: so o dono" on public.fin_docs
  for all to authenticated
  using (user_id = auth.uid() and public.fin_is_owner())
  with check (user_id = auth.uid() and public.fin_is_owner());

revoke all on public.fin_docs from anon;
grant select, insert, update, delete on public.fin_docs to authenticated;
