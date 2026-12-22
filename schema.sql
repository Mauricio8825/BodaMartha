-- Ejecutar en SQL Editor de un proyecto Supabase dedicado a la boda.
-- Invitados: insertar solamente. Organizadores autenticados y autorizados: leer.
begin;
create schema if not exists wedding_private;
revoke all on schema wedding_private from public, anon, authenticated;
create table if not exists wedding_private.admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);
revoke all on table wedding_private.admins from public, anon, authenticated;
create or replace function public.is_wedding_admin()
returns boolean language sql stable security definer set search_path = ''
as $$ select exists (select 1 from wedding_private.admins where user_id = (select auth.uid())); $$;
revoke all on function public.is_wedding_admin() from public, anon;
grant execute on function public.is_wedding_admin() to authenticated;

create table if not exists public.rsvp (
 id uuid primary key default gen_random_uuid(),
 created_at timestamptz not null default now(),
 guest_name text not null check (char_length(trim(guest_name)) between 3 and 120),
 attending boolean not null,
 companion_name text,
 constraint companion_valid check (
   (companion_name is null) or
   (attending = true and char_length(trim(companion_name)) between 3 and 120)
 )
);
alter table public.rsvp enable row level security;
revoke all on table public.rsvp from public, anon, authenticated;
grant insert (guest_name, attending, companion_name) on public.rsvp to anon;
grant select on public.rsvp to authenticated;
drop policy if exists "Guest submits RSVP" on public.rsvp;
create policy "Guest submits RSVP" on public.rsvp for insert to anon with check (true);
drop policy if exists "Only wedding organizers can view" on public.rsvp;
create policy "Only wedding organizers can view" on public.rsvp for select to authenticated
using ((select public.is_wedding_admin()));
commit;

-- DESPUÉS de crear manualmente una cuenta de organizador en Authentication > Users:
-- Sustituir UUID_DEL_USUARIO con el UUID real. Ejecutar aparte:
-- insert into wedding_private.admins (user_id) values ('UUID_DEL_USUARIO'::uuid);
