-- Jalankan sekali di Supabase > SQL Editor.
-- Menyimpan pengaturan toko & draft invoice terakhir per akun Google, agar sinkron antar perangkat.
create table if not exists public.rb_app_state (
  owner_email text not null,
  key text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (owner_email, key)
);

alter table public.rb_app_state enable row level security;

drop policy if exists "rb_app_state owner" on public.rb_app_state;
create policy "rb_app_state owner" on public.rb_app_state
  for all to authenticated
  using (lower(owner_email) = lower(auth.jwt() ->> 'email'))
  with check (lower(owner_email) = lower(auth.jwt() ->> 'email'));
