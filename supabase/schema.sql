-- PixCred: esquema inicial para pré-cadastro de interesse.
-- Execute no SQL Editor do projeto Supabase depois de criar o projeto.
-- Não armazene CPF, documentos, senhas, extratos ou dados bancários nesta tabela.

create extension if not exists pgcrypto;

create table if not exists public.interests (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  kind text not null check (kind in ('seeking_credit','institution_partner','own_lender')),
  full_name text not null check (char_length(full_name) between 2 and 100),
  contact text not null check (char_length(contact) between 5 and 120),
  amount_range text null check (amount_range is null or amount_range in ('ate_1000','1000_5000','5000_10000','acima_10000')),
  consent boolean not null default false check (consent = true),
  status text not null default 'received' check (status in ('received','contacted','referred','closed','discarded'))
);

create table if not exists public.admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.interests enable row level security;
alter table public.admins enable row level security;

create or replace function public.pixcred_is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.admins
    where user_id = (select auth.uid())
  );
$$;

revoke all on function public.pixcred_is_admin() from public;
grant execute on function public.pixcred_is_admin() to authenticated;

-- Público pode apenas inserir pré-cadastros com status inicial.
drop policy if exists "public can submit interest" on public.interests;
create policy "public can submit interest"
on public.interests for insert to anon, authenticated
with check (consent = true and status = 'received');

-- Somente administradores listam e alteram registros.
drop policy if exists "admins can read interests" on public.interests;
create policy "admins can read interests"
on public.interests for select to authenticated
using (public.pixcred_is_admin());

drop policy if exists "admins can update interests" on public.interests;
create policy "admins can update interests"
on public.interests for update to authenticated
using (public.pixcred_is_admin())
with check (public.pixcred_is_admin());

-- Cada administrador pode consultar somente o próprio vínculo.
drop policy if exists "admins can read own membership" on public.admins;
create policy "admins can read own membership"
on public.admins for select to authenticated
using (user_id = (select auth.uid()));

grant insert on public.interests to anon, authenticated;
grant select, update on public.interests to authenticated;
grant select on public.admins to authenticated;

-- IMPORTANTE: crie o primeiro usuário pelo Authentication do Supabase.
-- Depois copie o UUID dele e execute, substituindo o UUID abaixo:
-- insert into public.admins (user_id) values ('UUID-DO-USUARIO-ADMIN');
-- Nunca habilite cadastro público de administradores.
