-- Roll a Slime · Tarea 6
-- Tabla "coleccion": un registro por cada slime que una persona guarda.
-- Las cuentas (correo y contraseña) las maneja Supabase Auth: aquí no hay contraseñas.

create table public.coleccion (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  slime text not null check (slime in ('gotita', 'menta', 'chicle', 'limon', 'mora', 'hielo', 'lava', 'neon', 'galaxia')),
  created_at timestamptz not null default now(),
  unique (user_id, slime)
);

-- RLS: cada persona solo puede leer e insertar sus propios registros.
alter table public.coleccion enable row level security;

create policy "Cada quien ve solo su coleccion"
  on public.coleccion for select
  to authenticated
  using ((select auth.uid()) = user_id);

create policy "Cada quien guarda solo en su coleccion"
  on public.coleccion for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

grant select, insert on public.coleccion to authenticated;
