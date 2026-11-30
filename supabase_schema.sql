-- CampusFest GrowthOS starter schema (Supabase/PostgreSQL)
create extension if not exists pgcrypto;

create table if not exists campaigns (
  campaign_id text primary key,
  campaign_name text not null,
  channel text,
  target_audience text,
  objective text,
  owner_name text,
  created_at timestamptz,
  planned_start_at timestamptz,
  planned_end_at timestamptz,
  is_planning_record boolean not null default false,
  budget_inr numeric(14,2),
  target_attendees integer,
  status text default 'planned',
  created_by uuid references auth.users(id),
  inserted_at timestamptz not null default now()
);

create table if not exists people (
  person_id text primary key,
  person_name text,
  person_type text not null,
  first_seen_at timestamptz,
  first_touch_source text,
  first_campaign_id text references campaigns(campaign_id),
  first_campaign_name text,
  owner_name text
);

create table if not exists registrations (
  registration_id text primary key,
  person_id text not null references people(person_id),
  campaign_id text references campaigns(campaign_id),
  registered_at timestamptz
);

create table if not exists registration_history (
  history_id text primary key,
  registration_id text not null references registrations(registration_id),
  person_id text not null references people(person_id),
  effective_at timestamptz not null,
  status text not null
);

create table if not exists check_ins (
  event_id text primary key,
  person_id text not null references people(person_id),
  registration_id text references registrations(registration_id),
  campaign_id text references campaigns(campaign_id),
  occurred_at timestamptz not null,
  result text,
  verification text,
  source text
);

create table if not exists daily_marketing (
  activity_id text primary key,
  campaign_id text references campaigns(campaign_id),
  activity_date date not null,
  impressions bigint default 0,
  clicks bigint default 0,
  reported_reach bigint default 0,
  landing_page_sessions bigint default 0,
  registration_starts bigint default 0,
  marketing_spend_inr numeric(14,2) default 0,
  platform text
);

create table if not exists interest_and_engagement (
  interaction_id text primary key,
  person_id text references people(person_id),
  campaign_id text references campaigns(campaign_id),
  occurred_at timestamptz,
  event_type text,
  detail text
);

create table if not exists growth_targets (
  target_version text primary key,
  effective_at timestamptz not null,
  identified_external_people_goal integer,
  registration_goal integer,
  unique_external_visitors_goal integer,
  marketing_budget_inr numeric(14,2)
);

create table if not exists tasks (
  task_id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  campaign_id text references campaigns(campaign_id) on delete set null,
  owner_name text,
  due_date date,
  priority text not null default 'medium' check (priority in ('low','medium','high','urgent')),
  status text not null default 'todo' check (status in ('todo','in_progress','blocked','done')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  created_by uuid references auth.users(id)
);

create index if not exists idx_people_first_campaign on people(first_campaign_id);
create index if not exists idx_registration_history_latest on registration_history(registration_id, effective_at desc);
create index if not exists idx_checkins_person on check_ins(person_id);
create index if not exists idx_marketing_campaign_date on daily_marketing(campaign_id, activity_date);
create index if not exists idx_tasks_due_status on tasks(due_date, status);

-- RLS: enable on user-managed entities. Configure authenticated team membership policy
-- in Lovable/Supabase after deciding the team's auth model.
alter table campaigns enable row level security;
alter table tasks enable row level security;
-- Historical import tables can be read-only for authenticated users; add policies after auth setup.
