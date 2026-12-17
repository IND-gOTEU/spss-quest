-- SPSS QUEST: Google OAuth + суралцагчийн ахицын хүснэгтүүд
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  xp integer not null default 0,
  updated_at timestamptz not null default now()
);
create table if not exists public.lesson_progress (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  lesson_id integer not null check (lesson_id between 1 and 6),
  completed_at timestamptz not null default now(),
  unique(user_id, lesson_id)
);
create table if not exists public.quiz_attempts (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  score integer not null check (score between 0 and 8),
  attempted_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.lesson_progress enable row level security;
alter table public.quiz_attempts enable row level security;
drop policy if exists "Profile public read" on public.profiles;
create policy "Profile public read" on public.profiles for select using (true);
drop policy if exists "Own profile insert" on public.profiles;
create policy "Own profile insert" on public.profiles for insert with check (auth.uid() = id);
drop policy if exists "Own profile update" on public.profiles;
create policy "Own profile update" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);
drop policy if exists "Own lesson progress" on public.lesson_progress;
create policy "Own lesson progress" on public.lesson_progress for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Own quiz attempts" on public.quiz_attempts;
create policy "Own quiz attempts" on public.quiz_attempts for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
