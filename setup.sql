create table if not exists public.case_events (id bigint generated always as identity primary key, room text not null check (room ~ '^[a-z0-9]{6,32}$'), role integer not null check (role in (0,1)), kind text not null check (kind in ('seen','unlock','share','note')), item integer not null check (item between -1 and 17), body text not null default '' check (length(body)<=2000));
alter table public.case_events enable row level security;
grant select, insert on public.case_events to anon;
create policy "demo read" on public.case_events for select to anon using (true);
create policy "demo insert" on public.case_events for insert to anon with check (true);
