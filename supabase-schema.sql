-- CTEV Brace Reminder: Supabase schema
-- Jalankan seluruh skrip ini di Supabase Dashboard > SQL Editor > New query.
-- Semua tabel memiliki user_id dan RLS agar pengguna hanya mengakses datanya sendiri.

create extension if not exists pgcrypto;

create table if not exists public.brace_schedules (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null,
  time time not null,
  day_rule text not null default 'everyday'
    check (day_rule in ('everyday','weekdays','weekends')),
  description text default '',
  enabled boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.daily_checklists (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  check_date date not null,
  items jsonb not null default '{}'::jsonb,
  completed_count integer not null default 0 check (completed_count between 0 and 5),
  created_at timestamptz not null default now(),
  unique(user_id, check_date)
);

create table if not exists public.daily_notes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  note_date date not null,
  skin_condition text not null default 'Normal',
  comfort_level text not null default 'Nyaman',
  note_text text default '',
  created_at timestamptz not null default now()
);

create table if not exists public.control_appointments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  control_date date not null,
  control_time time,
  place text default '',
  note text default '',
  created_at timestamptz not null default now()
);

alter table public.brace_schedules enable row level security;
alter table public.daily_checklists enable row level security;
alter table public.daily_notes enable row level security;
alter table public.control_appointments enable row level security;

-- Hapus policy lama dengan nama sama agar skrip aman dijalankan ulang.
drop policy if exists "Users manage own brace schedules" on public.brace_schedules;
create policy "Users manage own brace schedules" on public.brace_schedules
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users manage own daily checklists" on public.daily_checklists;
create policy "Users manage own daily checklists" on public.daily_checklists
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users manage own daily notes" on public.daily_notes;
create policy "Users manage own daily notes" on public.daily_notes
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users manage own control appointments" on public.control_appointments;
create policy "Users manage own control appointments" on public.control_appointments
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

create index if not exists brace_schedules_user_id_idx on public.brace_schedules(user_id);
create index if not exists daily_checklists_user_date_idx on public.daily_checklists(user_id, check_date desc);
create index if not exists daily_notes_user_date_idx on public.daily_notes(user_id, note_date desc);
create index if not exists control_appointments_user_date_idx on public.control_appointments(user_id, control_date);
