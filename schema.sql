-- รันใน Supabase → SQL Editor
create table if not exists works (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  image_url text,
  event_date date default current_date,
  created_at timestamptz default now()
);
alter table works enable row level security;
create policy "ทุกคนดูได้" on works for select using (true);
create policy "แอดมินเพิ่มได้" on works for insert to authenticated with check (true);
create policy "แอดมินแก้ได้" on works for update to authenticated using (true);
create policy "แอดมินลบได้" on works for delete to authenticated using (true);

insert into storage.buckets (id, name, public) values ('works','works',true) on conflict do nothing;
create policy "ทุกคนดูรูปได้" on storage.objects for select using (bucket_id='works');
create policy "แอดมินอัปโหลดรูป" on storage.objects for insert to authenticated with check (bucket_id='works');
create policy "แอดมินลบรูป" on storage.objects for delete to authenticated using (bucket_id='works');
