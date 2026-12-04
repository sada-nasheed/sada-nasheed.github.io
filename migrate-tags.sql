-- صدى: تقسيمة الموضوع + الطابع. شغّله مرة واحدة في Supabase > SQL Editor.
alter table public.nasheeds    add column if not exists topics text[] not null default '{}', add column if not exists moods text[] not null default '{}';
alter table public.submissions add column if not exists topics text[] not null default '{}', add column if not exists moods text[] not null default '{}';
alter table public.nasheeds    drop constraint if exists nasheeds_cat_check;
alter table public.submissions drop constraint if exists submissions_cat_check;
-- نقل التصنيف القديم للتقسيمة الجديدة
update public.nasheeds set
  topics = case when cat in ('hamasi','kids') then '{other}' else array[cat] end,
  moods  = case when cat in ('hamasi','kids') then array[cat] else '{}' end
where topics = '{}';
update public.submissions set
  topics = case when cat in ('hamasi','kids') then '{other}' else array[cat] end,
  moods  = case when cat in ('hamasi','kids') then array[cat] else '{}' end
where topics = '{}';
notify pgrst, 'reload schema';
