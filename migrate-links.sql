-- صدى: أكتر من رابط للأنشودة. شغّله مرة واحدة في Supabase > SQL Editor.
alter table public.nasheeds    add column if not exists links text[] not null default '{}';
alter table public.submissions add column if not exists links text[] not null default '{}';
notify pgrst, 'reload schema';
