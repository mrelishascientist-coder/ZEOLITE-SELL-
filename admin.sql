-- Replace YOUR_EMAIL (twice) with your login email, in small letters
grant select, update (status) on public.requests to authenticated;
drop policy if exists "owner reads requests" on public.requests;
create policy "owner reads requests" on public.requests
  for select to authenticated using ((auth.jwt() ->> 'email') = 'YOUR_EMAIL');
drop policy if exists "owner updates requests" on public.requests;
create policy "owner updates requests" on public.requests
  for update to authenticated
  using ((auth.jwt() ->> 'email') = 'YOUR_EMAIL')
  with check ((auth.jwt() ->> 'email') = 'YOUR_EMAIL');
