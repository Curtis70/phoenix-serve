-- Phoenix Serve: one-time setup additions for the existing CRM database.
-- Run once in Supabase → SQL Editor (or ask Claude to apply it).
-- Safe to re-run.

-- 1) The first person to sign in becomes the owner (only works while no owner exists).
create or replace function public.claim_owner()
returns boolean language plpgsql security definer set search_path to 'public' as $$
begin
  if auth.uid() is null then return false; end if;
  if exists (select 1 from profiles where role = 'owner') then return false; end if;
  update profiles set role = 'owner' where id = auth.uid();
  return found;
end $$;
revoke all on function public.claim_owner() from public, anon;
grant execute on function public.claim_owner() to authenticated;

-- 2) Let the owner assign roles (staff / server / client) from My Account → Users.
drop policy if exists owner_update_profiles on public.profiles;
create policy owner_update_profiles on public.profiles
  for update to authenticated
  using (public.my_role() = 'owner')
  with check (public.my_role() = 'owner');
