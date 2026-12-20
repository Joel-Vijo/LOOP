create table if not exists public.lesson_progress (
  user_id uuid not null references auth.users (id) on delete cascade,
  lesson_id text not null,
  first_seen_at timestamptz not null default now(),
  primary key (user_id, lesson_id)
);

create table if not exists public.saved_lessons (
  user_id uuid not null references auth.users (id) on delete cascade,
  lesson_id text not null,
  created_at timestamptz not null default now(),
  primary key (user_id, lesson_id)
);

create table if not exists public.liked_lessons (
  user_id uuid not null references auth.users (id) on delete cascade,
  lesson_id text not null,
  created_at timestamptz not null default now(),
  primary key (user_id, lesson_id)
);

create table if not exists public.quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  lesson_id text not null,
  selected_index integer not null check (selected_index >= 0),
  is_correct boolean not null,
  attempted_at timestamptz not null default now()
);

create index if not exists quiz_attempts_user_attempted_at_idx
  on public.quiz_attempts (user_id, attempted_at desc);

alter table public.lesson_progress enable row level security;
alter table public.saved_lessons enable row level security;
alter table public.liked_lessons enable row level security;
alter table public.quiz_attempts enable row level security;

create policy "Users can read their lesson progress"
  on public.lesson_progress for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "Users can record their lesson progress"
  on public.lesson_progress for insert to authenticated
  with check ((select auth.uid()) = user_id);

create policy "Users can read their saved lessons"
  on public.saved_lessons for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "Users can save lessons for themselves"
  on public.saved_lessons for insert to authenticated
  with check ((select auth.uid()) = user_id);
create policy "Users can remove their saved lessons"
  on public.saved_lessons for delete to authenticated
  using ((select auth.uid()) = user_id);

create policy "Users can read their liked lessons"
  on public.liked_lessons for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "Users can like lessons for themselves"
  on public.liked_lessons for insert to authenticated
  with check ((select auth.uid()) = user_id);
create policy "Users can remove their lesson likes"
  on public.liked_lessons for delete to authenticated
  using ((select auth.uid()) = user_id);

create policy "Users can read their quiz attempts"
  on public.quiz_attempts for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "Users can record their quiz attempts"
  on public.quiz_attempts for insert to authenticated
  with check ((select auth.uid()) = user_id);

grant select, insert on public.lesson_progress to authenticated;
grant select, insert, delete on public.saved_lessons to authenticated;
grant select, insert, delete on public.liked_lessons to authenticated;
grant select, insert on public.quiz_attempts to authenticated;