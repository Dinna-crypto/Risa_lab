# RISA Labs Growth APM Assignment — Challenge A: Attendee Growth
**Prepared by: Dinesh Ankam**  
**Product concept: CampusFest GrowthOS**

## The three required submission deliverables

### 1. Three-slide strategy PDF
File: `Challenge_A_3_Slides_Bright.pdf`

Exactly three slides:
1. Growth ambition, quantitative funnel and base/stretch targets.
2. Five ranked growth bets, budget allocation, expected contribution and trade-offs.
3. KPI thresholds, experimentation, scale/change/stop decisions and AI-assisted operating loop.

### 2. Working product — CampusFest GrowthOS
**Status: Not yet deployed.** This pack contains the dataset, database starter schema and Lovable build prompt needed to create the product. A public demo URL must be generated from the user's Lovable workspace after implementation and testing. Do not present this starter pack as a live application.

The product must include:
- Analytics dashboard: actual attendee funnel, campaign performance, spend, target vs actual, conversion and cost per verified attendee.
- Campaign management: create, edit, pause and track campaigns with owners, budgets, goals and status.
- Task management: create/update tasks, owners, due dates, priority and completion state.
- Embedded AI Growth Analyst: answer from live application data, calculate metrics, diagnose bottlenecks, recommend actions, and ask for confirmation before creating/updating tasks.
- Persistent database updates: changing source or planning data must refresh affected analytics and chatbot answers.

Suggested stack: Lovable frontend, Supabase/PostgreSQL persistence, Gemini API via secure server-side function. Keep API keys out of browser code. Configure Row Level Security before publishing.

### 3. README
This file provides research context, source facts, assumptions, calculations, prioritization, data sources, setup steps, tools and limitations.

---

## Research and source context

The provided `Attendee Dataset.xlsx` describes **CampusFest 2025**, a fictional two-day event held 12–13 April 2025. Its source records cover 15 January–20 April 2025. Timezone: Asia/Kolkata. The source `Read me` sheet states that records are synthetic.

The source does not name a city. **Bengaluru is a proposed next-edition choice, not a historical dataset fact.** Rationale: a dense college ecosystem, student communities, campus clubs and creator networks offer plausible partnership-led distribution. Validate venue, campus access and local operating costs before committing.

## Verified historical facts

- External people: 3,625 (from `People`, `person_type = external`).
- Registrations: 2,840 (distinct registration records).
- Unique external attendees: 2,050.
- Total marketing spend: ₹274,000.
- Marketing activity: 1,032,918 impressions; 32,188 clicks; 668,711 summed reported reach; 24,736 landing sessions; 5,574 registration starts.
- Latest target version (effective 15 March 2025): 3,600 identified external people, 3,200 registrations, 2,200 unique external visitors, ₹300,000 marketing budget.
- Latest registration statuses as of 20 April 2025: 2,540 confirmed, 183 cancelled, 88 waitlisted, 29 interested. These are registration statuses, not unique people.

### Attendance definition
Count each external `person_id` once if there is at least one deduplicated check-in event where `result = admitted` and `verification = verified`. Repeated scans by the same person are not additional attendees. Internal people are excluded.

### Campaign attribution definition
Use `People.first_campaign_id` for first-touch campaign attribution. This is observational attribution, not causal proof. 1,925 of 2,050 unique external attendees have campaign attribution; 125 do not. Do not silently assign unattributed attendees to campaigns.

## Detailed calculations

| Measure | Calculation | Result |
|---|---|---:|
| Identified → registration | 2,840 ÷ 3,625 | 78.34% |
| Registration → attendance | 2,050 ÷ 2,840 | 72.18% |
| Cost per unique external attendee | ₹274,000 ÷ 2,050 | ₹133.66 |
| Identified people target attainment | 3,625 ÷ 3,600 | 100.69% |
| Registration target attainment | 2,840 ÷ 3,200 | 88.75% |
| Attendance target attainment | 2,050 ÷ 2,200 | 93.18% |
| Marketing budget utilization | ₹274,000 ÷ ₹300,000 | 91.33% |

**Important funnel caveat:** impressions, clicks, reported reach and landing sessions are aggregate campaign activity measures, not globally unique people and not person-level sequential funnel counts. Do not display them as a deduplicated reach-to-attendance funnel.

### Historical campaign performance

Cost per attendee = campaign marketing spend ÷ unique external attendees attributed to that first-touch campaign.

| Campaign | Identified external | Registrations | Attributed attendees | Spend | Cost/attendee |
|---|---:|---:|---:|---:|---:|
| Student Referrals | 410 | 350 | 275 | ₹19,000 | ₹69.09 |
| Organic Search | 290 | 250 | 195 | ₹14,000 | ₹71.79 |
| College Partnerships | 500 | 450 | 385 | ₹31,000 | ₹80.52 |
| Community Groups | 250 | 200 | 165 | ₹16,000 | ₹96.97 |
| Campus Ambassadors | 600 | 520 | 390 | ₹42,000 | ₹107.69 |
| Paid Social | 960 | 680 | 340 | ₹93,000 | ₹273.53 |
| Creator Partners | 490 | 350 | 175 | ₹59,000 | ₹337.14 |

These are historical first-touch associations. They do not establish incremental lift or causal effectiveness. Compare cost metrics only with the same attendee and spend definitions.

## Proposed growth target and assumptions

These are planning assumptions, not source facts or guaranteed outcomes.

| Metric | Historical | Base plan | Stretch plan |
|---|---:|---:|---:|
| Identified external people | 3,625 | 4,300 | 5,000 |
| Registrations | 2,840 | 3,500 | 4,050 |
| Unique actual attendees | 2,050 | 2,600 | 3,000 |
| Registration-to-attendance | 72.18% | 74.29% | 74.07% |
| Marketing budget | ₹274,000 actual | ≤₹300,000 | ≤₹300,000 |
| Cost per attendee at full budget | ₹133.66 actual | ₹115.38 | ₹100.00 |

Formula: target cost per attendee = planned budget ceiling ÷ planned unique actual attendees.

The stretch target requires venue capacity confirmation, event operations planning, sufficient security and check-in throughput. The dataset provides no venue capacity. The base/stretch conversion ratios are calculated from the proposed registration and attendee counts.

## Five prioritized growth bets

Prioritization framework: **Impact × confidence ÷ effort**, with additional preference for trackability, fast learning and lower dependence on paid media.

| Rank | Initiative | Budget | Assumed incremental attendees |
|---|---|---:|---:|
| 1 | College partnerships | ₹70,000 | +180 |
| 2 | Student referral programme | ₹45,000 | +130 |
| 3 | Campus ambassador expansion | ₹60,000 | +110 |
| 4 | Registration-to-attendance reminders | ₹35,000 | +80 |
| 5 | Performance-based paid social | ₹60,000 | +50 |
| | Planned allocation | ₹270,000 | +550 |
| | Contingency | ₹30,000 | — |

The +550 contributions are hypotheses, not modelled causal effects. They may overlap. Use unique referral/college codes, controlled tests or holdout groups, and count verified unique attendees. Do not add the contributions mechanically unless overlap is resolved.

### Measurement thresholds (proposed operating rules)
- College partnerships: scale when cost per verified attendee ≤ ₹120; replace inactive partners.
- Student referrals: aim for ≥70% verified attendance among referred registrations; test reward design if below.
- Campus ambassadors: review weekly qualified registrations against cohort targets; coach or reassign inactive ambassadors.
- Reminder campaigns: aim for ≥75% registration-to-attendance; test message timing and reconfirmation if below.
- Paid social: scale only when cost per verified attendee ≤ ₹200; pause weak creatives and prioritize retargeting.

Thresholds are proposed guardrails and should be recalibrated after early campaign data.

## Data sources and included files

Primary source: user-provided `Attendee Dataset.xlsx`.

The ZIP includes CSV exports of all workbook tabs, a field guide, validated metrics JSON, campaign performance CSV, SQL schema starter, and a Lovable build prompt. Stable IDs are used for joins. Deduplicate repeated source IDs before import; preserve original IDs.

## Lovable + Supabase setup instructions

1. Create a new Lovable project and paste `LOVABLE_BUILD_PROMPT.md`.
2. Create a Supabase project and connect it to Lovable.
3. Review and apply `supabase_schema.sql`; adapt it to the actual imported source tables.
4. Import CSVs into matching tables. Keep source facts separate from editable planning campaigns and tasks.
5. Set primary keys using stable source IDs. Deduplicate exact repeated IDs; validate foreign-key relationships and row counts.
6. Configure Row Level Security policies for every exposed table. Do not publish with unrestricted write access.
7. Implement server-side metric queries so dashboard and chatbot use the same definitions.
8. Add Gemini API credentials as a server-side secret or edge-function secret. Never expose the key in client-side JavaScript.
9. Implement chatbot tools/functions that query current database values. Require user confirmation before writing campaign/task changes.
10. Test all metrics against `validated_metrics.json`; then test edits, reload persistence, changed data, unknown questions and insufficient evidence.
11. Publish the Lovable app and include its accessible URL in the final submission only after testing.

## Tools used / proposed

- Python and Pandas: workbook inspection, CSV exports and metric validation.
- ReportLab: three-slide PDF generation.
- Lovable: proposed application UI and workflow implementation.
- Supabase/PostgreSQL: proposed persistence and relational data store.
- Gemini API: proposed embedded AI Growth Analyst.
- Git/version control: recommended for source and prompt versioning.

Only the dataset analysis and starter assets are complete in this pack. The Lovable app, live Gemini integration, database deployment and public demo URL remain to be implemented and verified.

## Known limitations and integrity notes

1. All event and attendee records are synthetic.
2. Historical data is from CampusFest 2025; next-edition targets are proposed.
3. City is not specified by the source; Bengaluru is a recommendation.
4. Venue capacity is absent; validate before committing to 3,000 attendees.
5. Aggregate impressions, clicks, reported reach and sessions are not unique people.
6. First-touch campaign attribution is observational, not causal.
7. 125 unique external attendees have no first-touch campaign attribution.
8. Campaign lift estimates may overlap and require controlled measurement.
9. A public working-product link does not yet exist. Do not claim the app is live until Lovable deployment, database persistence, RLS and AI grounding have been tested.
