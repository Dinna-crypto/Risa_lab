# Lovable build prompt — CampusFest GrowthOS (Challenge A)

Build a polished, responsive full-stack web app called **CampusFest GrowthOS** for the RISA Labs Growth APM assignment, Challenge A (Attendee Growth). Use React + TypeScript + Tailwind + shadcn/ui, Supabase (PostgreSQL, Auth, Storage) and Recharts. It must be a real working product, not a static mockup.

## Product goal
Help a festival growth team maximize **unique actual external attendees**, monitor the complete funnel, diagnose campaign performance, manage campaigns/tasks, and use an embedded AI Growth Analyst grounded in current database records.

## Data and source rules
The attached source dataset is CampusFest 2025 (fictional event, 12–13 Apr 2025; source history 15 Jan–20 Apr 2025; Asia/Kolkata; INR). Import the supplied CSVs. Stable IDs are authoritative; names are display labels only. Deduplicate retry duplicates by stable IDs. Use latest eligible full-state Registration History row per registration_id as of selected snapshot date. Never use future history in an earlier snapshot. Distinguish plans from completed actions.

Core source tables/CSVs: campaigns, daily_marketing, people, interest_and_engagement, registrations, registration_history, check_ins, targets, event. Keep the original source records accessible for testing. Use imported tables as historical facts; do not overwrite them with new campaign-plan records.

## Verified historical baseline (must match calculations)
- External people: 3,625 (People.person_type='external').
- Registrations: 2,840 unique registration_id / person_id.
- Unique external attendees: 2,050 unique person_id with at least one deduplicated Check-ins.event_id where result='admitted', verification='verified', and joined People.person_type='external'.
- There are 3,390 raw check-in rows, 3,370 unique event_id values, and 2,050 unique external attendees. Multiple scans do not mean multiple people.
- Latest Registration History status per registration_id as of 20 Apr 2025: confirmed 2,540; cancelled 183; waitlisted 88; interested 29. These are registrations/status records, not unique attendee counts.
- Daily Marketing sums: impressions 1,032,918; clicks 32,188; reported_reach 668,711; landing_page_sessions 24,736; registration_starts 5,574; spend ₹274,000.
- Latest revised targets effective 15 Mar 2025: 3,600 identified external people; 3,200 registrations; 2,200 unique external visitors; budget ₹300,000.
- Overall registration-to-attendance ratio = 2,050 / 2,840 = 72.18%; cost per unique external attendee = ₹274,000 / 2,050 = ₹133.66.
- First-touch campaign attendee attribution totals 1,925; 125 attendees have no campaign attribution. Do not force-assign these.
- Campaign performance based on People.first_campaign_id, unique people and campaign spend: Campus Ambassadors 600 identified / 520 registered / 390 attendees / ₹42,000 spend / ₹107.69 per attendee; Paid Social 960 / 680 / 340 / ₹93,000 / ₹273.53; Creator Partners 490 / 350 / 175 / ₹59,000 / ₹337.14; College Partnerships 500 / 450 / 385 / ₹31,000 / ₹80.52; Student Referrals 410 / 350 / 275 / ₹19,000 / ₹69.09; Organic Search 290 / 250 / 195 / ₹14,000 / ₹71.79; Community Groups 250 / 200 / 165 / ₹16,000 / ₹96.97.

## Critical data caveats
- All source data is synthetic.
- Dataset does not state the city. Show Bengaluru as a **proposed planning choice**, never as historical fact.
- Impressions/clicks/reach/sessions are aggregate channel activity and not globally unique identified people. Do not claim they are a person-level funnel.
- Campaign attribution is observational, not causal. Label campaign performance “first-touch attributed” and do not claim incremental uplift.
- Use Asia/Kolkata for dates and currency INR.

## Navigation and pages
1. **Overview**: headline KPI cards (identified external people, registrations, unique external attendees, attendance rate, spend, cost/attendee), funnel with definitions, target vs actual, budget pacing, attendance trend by day, campaign efficiency table and alerts.
2. **Campaigns**: CRUD for new planning campaigns; list historical campaigns separately from planned/created campaigns; fields name, channel, audience, objective, owner, budget, target attendees, start/end, status. Campaign detail with spend, attributed registrations/attendees, CAC and notes. Allow editing budgets/targets; analytics update immediately.
3. **Tasks**: CRUD tasks linked to campaign, owner, due date, priority, status, description. Persist changes in Supabase. Filters by owner/status/priority and overdue tasks.
4. **Audience & Attendance**: deduplicated external people, registrations, latest status snapshots, unique attendees, daily check-in counts; filters by campaign and date. Avoid exposing unnecessary personal names in default dashboard.
5. **AI Growth Analyst**: embedded chat panel that answers using live Supabase data. Show data sources/metric definitions with each answer. Provide suggested prompts.
6. **Methodology**: definitions, snapshot date, attribution method, caveats and imported-source coverage.

## Dashboard interaction
- Snapshot date selector (default 20 Apr 2025) with all historical calculations respecting “as of end of selected day” in Asia/Kolkata.
- Campaign/date filters.
- Charts: funnel, target vs actual, spend vs attendees by campaign, daily attendance, campaign cost per attendee.
- Clearly distinguish actual, target, forecast, and assumptions.
- Add editable planning assumptions: base target 2,600 actual attendees, stretch target 3,000; these are proposed scenarios, not historical results. Proposed budget ceiling ₹300,000. Venue capacity is unknown and must be flagged as an assumption requiring validation.
- Do not fabricate a future attendance forecast from unavailable data. If adding projections, state the formula and inputs visibly.

## Growth strategy content
Proposed location: Bengaluru (reason: dense student/college ecosystem and partner/creator opportunities; this is a recommendation, not source fact).
Proposed target: base 2,600 unique attendees; stretch 3,000; subject to venue capacity validation.
Five planning bets (assumptions, not observed historical causal effects):
1. College partnerships — ₹70,000; +180 target incremental attendees.
2. Student referrals — ₹45,000; +130.
3. Campus ambassador expansion — ₹60,000; +110.
4. Registration-to-attendance reminders — ₹35,000; +80.
5. Performance-based paid social — ₹60,000; +50.
Total planned spend ₹270,000, reserve ₹30,000 contingency. Contributions sum to +550 vs historical 2,050 = 2,600 base. Stretch 3,000 requires further upside and must be shown as stretch, not guaranteed. Note possible overlap between tactics and validate incrementality through holdouts/unique referral codes.
Decision thresholds are proposed and editable: college partnership cost/attendee <=₹120; referral attendance conversion >=70%; reminder attendance conversion >=75%; paid social cost/attendee <=₹200; review weekly and scale/change/stop based on sample size. Mark these as operating assumptions.

## AI requirements (important)
Do NOT use hardcoded canned answers. Implement a server-side Edge Function or secure backend endpoint that queries current Supabase data and sends a compact, computed context to Gemini. Keep Gemini API key server-side in secrets; never expose it in client code. The model must:
- Answer only from retrieved current app data and explicitly stated assumptions.
- Compute rates from counts, avoid adding rates or double-counting unique people.
- Compare campaigns and identify bottlenecks with supporting numbers.
- Cite table/metric names and snapshot date in its response.
- Distinguish source facts, user-created plan records and assumptions.
- Say “the available data cannot determine this” when fields are absent (e.g. city, capacity, causal lift, actual future attendance).
- Suggest actions, but never create/update tasks or budgets without explicit user confirmation.
- After confirmation, create a task in Supabase and return its task ID.
- Re-read data for every user question so changed records change the answer.

Suggested test prompts: “How many unique external attendees did we have?”; “Why is Paid Social inefficient compared with referrals?”; “What is the current budget utilization?”; “Create a task to test a referral incentive next week” (must ask for/confirm owner and due date if missing); “Did the creator campaign cause 175 extra attendees?” (must say causality cannot be inferred); “What city was CampusFest held in?” (must say source does not specify); “If I increase referral budget, how many extra attendees will I get?” (must distinguish scenario assumptions from evidence).

## Quality and security
- Use Supabase RLS; authenticated team users can read imported historical data and manage planning campaigns/tasks. Do not expose secrets.
- Validate numeric fields and dates; show empty/error/loading states.
- Persist all mutations. Recalculate analytics from database queries, not duplicated frontend constants.
- Add a visible “Synthetic historical dataset” label.
- Seed the database from provided CSV files; provide an import checklist and SQL migration.
- Responsive desktop-first dashboard with polished enterprise-grade UI, dark navy/indigo accent, accessible contrast, clean charts, compact tables.
- Add README with setup, schema, metric definitions, assumptions, testing and deployment steps.

Start by creating the full app structure, schema, and import workflow. Then implement Overview, Campaigns, Tasks, and AI Growth Analyst end-to-end. Do not stop at a visual mockup.