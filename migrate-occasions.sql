-- صدى: التقسيمة المعتمدة (موضوع + طابع + مناسبة). شغّله مرة واحدة في Supabase > SQL Editor.
alter table public.nasheeds    add column if not exists occasions text[] not null default '{}';
alter table public.submissions add column if not exists occasions text[] not null default '{}';
alter table public.nasheeds    add column if not exists links text[] not null default '{}';
alter table public.submissions add column if not exists links text[] not null default '{}';
-- فلسطين واليمن والشهداء اتشالوا من المواضيع: أناشيدهم تروح «الأمة»
update public.nasheeds set topics = array(select distinct case when x in ('palestine','yemen','shuhada') then 'ummah' else x end from unnest(topics) x)
  where topics && array['palestine','yemen','shuhada'];
update public.submissions set topics = array(select distinct case when x in ('palestine','yemen','shuhada') then 'ummah' else x end from unnest(topics) x)
  where topics && array['palestine','yemen','shuhada'];
notify pgrst, 'reload schema';
