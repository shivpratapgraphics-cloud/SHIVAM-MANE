-- SHIVPRATAP GRAPHICS: Supabase SQL setup (run in SQL Editor)
create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  username text not null unique
);
create table if not exists public.categories (
  id uuid primary key default gen_random_uuid(),
  name_mr text not null,
  name_en text,
  created_at timestamptz not null default now()
);
create table if not exists public.service_links (
  id uuid primary key default gen_random_uuid(),
  category_id uuid not null references public.categories(id) on delete cascade,
  title_mr text not null,
  title_en text,
  url text not null,
  description_mr text,
  description_en text,
  documents text,
  start_date date,
  end_date date,
  manual_status text not null default 'new' check (manual_status in ('new','open','soon','closed')),
  show_notice boolean not null default true,
  created_at timestamptz not null default now()
);

-- Safe migration if service_links table already existed from earlier version:
alter table public.service_links add column if not exists documents text;
alter table public.service_links add column if not exists start_date date;
alter table public.service_links add column if not exists end_date date;
alter table public.service_links add column if not exists manual_status text not null default 'new';
alter table public.service_links add column if not exists show_notice boolean not null default true;

alter table public.admin_users enable row level security;
alter table public.categories enable row level security;
alter table public.service_links enable row level security;

drop policy if exists "Public can read categories" on public.categories;
create policy "Public can read categories" on public.categories for select to anon, authenticated using (true);
drop policy if exists "Public can read service links" on public.service_links;
create policy "Public can read service links" on public.service_links for select to anon, authenticated using (true);

drop policy if exists "Admins manage categories" on public.categories;
create policy "Admins manage categories" on public.categories for all to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
drop policy if exists "Admins manage links" on public.service_links;
create policy "Admins manage links" on public.service_links for all to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
drop policy if exists "Admins can read own admin record" on public.admin_users;
create policy "Admins can read own admin record" on public.admin_users for select to authenticated using (user_id = auth.uid());

create or replace function public.get_admin_email(p_username text)
returns text language sql security definer set search_path = ''
as $$
 select u.email from auth.users u
 join public.admin_users a on a.user_id=u.id
 where lower(a.username)=lower(trim(p_username)) limit 1;
$$;
revoke all on function public.get_admin_email(text) from public;
grant execute on function public.get_admin_email(text) to anon, authenticated;

-- Optional starter categories:
insert into public.categories(name_mr,name_en)
select v.mr,v.en from (values
 ('सरकारी दाखले','Government Certificates'),
 ('शेतकरी सेवा','Farmer Services'),
 ('शासकीय योजना','Government Schemes'),
 ('रेशन कार्ड','Ration Card'),
 ('शिक्षण व शिष्यवृत्ती','Education & Scholarship'),
 ('नोकरी व भरती','Jobs & Recruitment'),
 ('आधार व PAN','Aadhaar & PAN'),
 ('व्यवसाय नोंदणी','Business Registration'),
 ('इतर ऑनलाइन फॉर्म','Other Online Forms')
) v(mr,en)
where not exists(select 1 from public.categories c where c.name_mr=v.mr);

-- After creating the Auth user in Supabase Authentication > Users,
-- insert its UUID and your chosen username:
-- insert into public.admin_users(user_id,username)
-- values ('PASTE_AUTH_USER_UUID','your-username');
