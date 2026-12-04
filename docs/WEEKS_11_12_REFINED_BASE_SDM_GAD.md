# CSPC SpaceHub — Refined Midterm Base, SDM, UI Controls, Validation, and GAD

**Document status:** Updated design and implementation package based on the supplied SpaceHub source archive.
**GAD selection:** Option C — Gender Equity and Safe Space Reporting Module.
**Existing application stack:** Node.js, Express 5, EJS, MySQL-compatible database (`mysql2`), server-side sessions.

> Implementation boundary: The existing reservation, facility, building-administrator, system-administrator, calendar, notification, maintenance, and QR check-in modules are retained. The GAD submission and review workflow is added as a separate module. The supplied source archive does not contain the instructor's marked-up feedback or the original midterm diagrams; therefore, this is a refined project baseline, not a claim that specific unprovided comments have been incorporated.

## 1. Refined Midterm Base

### 1.1 System actors

- **Student / Faculty:** authenticate, view facilities, make and manage reservations, view calendar, scan QR for check-in/out, manage profile/settings, and submit a confidential GAD concern or accommodation request.
- **Building Administrator** (internally retained `college_admin` role): manage facilities and reservation requests within the assigned building, maintenance, building reports, and building audit activity. This role does not receive GAD report-review access.
- **System Administrator:** manage campus buildings and administrator accounts and, in this initial GAD release, review confidential GAD submissions.
- **Database:** persists accounts, facilities, reservations, notifications, maintenance, audit events, and confidential GAD records.

### 1.2 Refined use-case inventory

| Actor | Use cases |
|---|---|
| Student / Faculty | Sign in/out; manage profile; browse rooms/labs; create/cancel reservation; view reservation status; scan facility QR; check in/out; view calendar and notifications; submit safety report; request accommodation; view own identified-submission status |
| Building Administrator | View assigned-building dashboard; manage assigned-building facilities; review reservation requests; schedule maintenance; view building reports; inspect permitted audit trail |
| System Administrator | Manage buildings; create/manage building administrators; view system overview; review confidential GAD submissions; update GAD status and response |

### 1.3 Use-case diagram (Mermaid)

```mermaid
flowchart LR
  SF[Student / Faculty]
  BA[Building Administrator]
  SA[System Administrator]
  subgraph SpaceHub
    UC1((Manage account))
    UC2((Browse facilities))
    UC3((Reserve facility))
    UC4((QR check-in / check-out))
    UC5((View calendar and notifications))
    UC6((Submit confidential GAD concern))
    UC7((Request accommodation))
    UC8((Manage building facilities))
    UC9((Process reservation requests))
    UC10((Manage maintenance and reports))
    UC11((Manage buildings and admins))
    UC12((Review GAD submissions))
  end
  SF --> UC1
  SF --> UC2
  SF --> UC3
  SF --> UC4
  SF --> UC5
  SF --> UC6
  SF --> UC7
  BA --> UC8
  BA --> UC9
  BA --> UC10
  SA --> UC11
  SA --> UC12
```

### 1.4 Context diagram

```mermaid
flowchart LR
  U[Students / Faculty] -->|Credentials, reservations, QR check-in, GAD submissions| SH((CSPC SpaceHub))
  SH -->|Facility availability, reservation status, notifications, report receipt| U
  B[Building Administrator] -->|Facility updates, reservation decisions, maintenance updates| SH
  SH -->|Building-scoped requests, facility and maintenance data| B
  S[System Administrator] -->|Building/admin management, GAD review actions| SH
  SH -->|System overview, restricted GAD submissions| S
  SH <--> DB[(SpaceHub MySQL Database)]
  SH -->|Email notices where configured| EM[Email Service]
```

### 1.5 Logical DFD Level 1

```mermaid
flowchart TB
  U[Student / Faculty]
  BA[Building Administrator]
  SA[System Administrator]
  P1((1.0 Identity and Access))
  P2((2.0 Facility and Reservation Management))
  P3((3.0 QR Check-in / Check-out))
  P4((4.0 Maintenance and Notifications))
  P5((5.0 GAD Safe Space Support))
  D1[(Users / Sessions)]
  D2[(Buildings / Rooms)]
  D3[(Reservations)]
  D4[(Maintenance / Notifications / Audit)]
  D5[(Confidential GAD Reports / Access Logs)]
  U --> P1 --> D1
  U --> P2
  P2 <--> D2
  P2 <--> D3
  P2 --> U
  U --> P3
  P3 <--> D3
  P3 <--> D2
  P2 --> BA
  BA --> P2
  BA --> P4 <--> D4
  U --> P5
  P5 <--> D5
  SA --> P5
  P5 --> SA
  P1 <--> D1
```

### 1.6 System architecture

```mermaid
flowchart TB
  subgraph Client[Presentation Layer]
    Browser[Desktop / Mobile Browser]
    EJS[EJS Views + HTML/CSS/JavaScript]
  end
  subgraph App[Application Layer — Express]
    Session[Session + CSRF + Authentication]
    Routes[Route Modules]
    Policy[Role / Building Authorization]
    Services[Audit, QR, Email, Time Utilities]
  end
  subgraph Data[Data Layer]
    DB[(MySQL-compatible Database)]
    Tables[Users, Buildings, Rooms, Reservations, Maintenance, Notifications, Audit]
    GAD[(GAD Reports + GAD Access Logs)]
  end
  Browser <--> EJS
  EJS <--> Session
  Session --> Routes
  Routes --> Policy
  Routes --> Services
  Routes <--> DB
  DB --- Tables
  DB --- GAD
```

## 2. SDM Declaration and Justification (Weeks 11–12)

### 2.1 Formal declaration

The development team adopts **Agile Scrum** as the Software Development Methodology (SDM) for CSPC SpaceHub. Work is organized into prioritized increments, with requirements reviewed, implemented, tested, demonstrated, and refined through feedback. Scrum is selected because SpaceHub contains separable functional modules and its requirements may be clarified during stakeholder and instructor reviews.

### 2.2 Dennis Selection Criteria

| Dennis criterion | Assessment for SpaceHub | Justification / implication |
|---|---|---|
| Requirements Stability | Moderate; some requirements are stable while UI, role scope, and GAD needs can evolve | Iterative backlog refinement accommodates clarified requirements without redesigning the entire system for each change. Core reservation and account rules remain controlled baseline requirements. |
| Team Technical Capability | Suitable for the current team and stack, subject to testing and code review | The project already uses JavaScript, Express, EJS, SQL, Git, and a relational database. Tasks can be divided by route/module, with integration review for shared authentication and schema changes. |
| Architectural Complexity / Risk | Moderate to high | Role-based access, building-level data scope, concurrent reservations, QR check-in, sessions, and confidential GAD data create integration and security risks. Incremental delivery supports early verification of each boundary. |
| Schedule Constraints | Constrained by academic milestones | Prioritize a working end-to-end core, then deliver and validate enhancements in short iterations. High-risk security and database work must not be deferred to the final sprint. |

### 2.3 Proposed sprint structure

| Sprint / iteration | Main work | Reviewable output |
|---|---|---|
| Sprint 0 — Refine | Confirm requirements, roles, feedback, risks, acceptance criteria | Refined backlog, diagrams, architecture baseline |
| Sprint 1 — Core access and facilities | Authentication, profiles, buildings, rooms, role scope | Working role-aware facility browsing and administration |
| Sprint 2 — Reservations and QR | Reservation lifecycle, calendar, QR check-in/out, notifications | End-to-end reservation and attendance workflow |
| Sprint 3 — GAD and validation | Confidential reporting, accommodation request, validation and access logging | GAD workflow with privacy and authorization tests |
| Sprint 4 — Stabilization | Integration, security, usability, UAT, defect fixes, deployment checks | Test evidence, accepted build, release notes |

Each sprint follows planning, design, implementation, testing, review/demo, and retrospective. The sprint plan is proposed and should be aligned with the team's actual academic calendar and task assignments.

## 3. High-Fidelity Wireframe Zone Standard

Every major screen follows three consistent zones: **Top Header/Navigation**, **Middle Work Area**, and **Bottom Status Bar**. The diagrams below are layout specifications for the team's high-fidelity frames; they are not screenshots of the running site.

### 3.1 Student / Faculty — Dashboard and facilities

```text
┌──────────────────────────────────────────────────────────────────┐
│ TOP ZONE: CSPC SpaceHub | Dashboard | Facilities | Calendar | User│
├──────────────────────────────────────────────────────────────────┤
│ MIDDLE ZONE:                                                     │
│  Welcome / account summary                                       │
│  [Pending reservations] [Approved reservations] [Completed]     │
│  Upcoming reservations table                                     │
│  Facility shortcuts: Rooms | Laboratories | Make Reservation     │
│  Support shortcut: Safe Space & Support                           │
├──────────────────────────────────────────────────────────────────┤
│ BOTTOM ZONE: System status | Notification count | Help / policy  │
└──────────────────────────────────────────────────────────────────┘
```

### 3.2 Reservation form

```text
┌──────────────────────────────────────────────────────────────────┐
│ TOP ZONE: Logo | Reservations | My Reservations | Profile        │
├──────────────────────────────────────────────────────────────────┤
│ MIDDLE ZONE:                                                     │
│  Facility [Dropdown]   Date [Date picker]                        │
│  Start time [Dropdown] End time [Dropdown]                        │
│  Purpose [Dropdown]    Number of users [Numeric input]            │
│  Details [Text area]                                              │
│  Availability / validation feedback                               │
│  [Review Reservation]                                             │
├──────────────────────────────────────────────────────────────────┤
│ BOTTOM ZONE: Required-field status | Reservation policy          │
└──────────────────────────────────────────────────────────────────┘
```

### 3.3 Building Administrator

```text
┌──────────────────────────────────────────────────────────────────┐
│ TOP ZONE: SpaceHub | Building Dashboard | Requests | Facilities   │
├──────────────────────────────────────────────────────────────────┤
│ MIDDLE ZONE:                                                     │
│  Assigned building identity                                      │
│  [Pending requests] [Facilities] [Maintenance]                    │
│  Reservation request queue                                        │
│  Facility / maintenance management actions                        │
│  Building-scoped reports                                          │
├──────────────────────────────────────────────────────────────────┤
│ BOTTOM ZONE: Building scope | Last refresh | System status        │
└──────────────────────────────────────────────────────────────────┘
```

### 3.4 System Administrator

```text
┌──────────────────────────────────────────────────────────────────┐
│ TOP ZONE: SpaceHub | System Overview | Buildings | Admin Accounts │
├──────────────────────────────────────────────────────────────────┤
│ MIDDLE ZONE:                                                     │
│  Campus-wide metrics                                              │
│  Buildings and assigned administrators                            │
│  College/building setup and account management                    │
│  Restricted GAD Support Review entry                              │
├──────────────────────────────────────────────────────────────────┤
│ BOTTOM ZONE: System-wide status | Security notice | Audit status  │
└──────────────────────────────────────────────────────────────────┘
```

### 3.5 Safe Space & Support

```text
┌──────────────────────────────────────────────────────────────────┐
│ TOP ZONE: SpaceHub | Dashboard | Safe Space & Support | Profile   │
├──────────────────────────────────────────────────────────────────┤
│ MIDDLE ZONE:                                                     │
│  Privacy / emergency-service notice                               │
│  Submission type [Dropdown]  Category [Dropdown]                 │
│  Relevant date [Date]         Campus location [Text]              │
│  Description [Text area]                                         │
│  Preferred safe contact [Optional input]                          │
│  [ ] Submit anonymously          [Submit confidentially]          │
│  Identified submission status list                                │
├──────────────────────────────────────────────────────────────────┤
│ BOTTOM ZONE: Privacy reminder | Support limitation | Status       │
└──────────────────────────────────────────────────────────────────┘
```

## 4. Selection Control Audit

| Data / decision | Control | Reason and rule |
|---|---|---|
| Reservation facility | Dropdown | One facility is selected; options must be currently available and valid. |
| Reservation date | Date picker | One date; past dates are rejected by server-side validation. |
| Start / end time | Dropdown | One value per field; end must be later than start. |
| Reservation purpose | Dropdown | Select from defined purposes; additional details use a text area. |
| Number of users | Numeric input | One positive whole number within the configured maximum; if above room capacity, the additional-chairs selection is required. |
| Optional equipment/preferences where offered | Checkboxes | Multiple independent options may be selected. |
| GAD submission type | Radio buttons | Exactly one of Safety concern, Accommodation request, or Confidential feedback is selected. |
| Anonymous GAD submission | Checkbox | Boolean opt-in; unchecked means identified submission. |
| Building / facility / purpose / category / status | Dropdowns | One option from a defined allowlist; the server validates submitted values against the same allowed set. |
| GAD submission type/category | Dropdown | One predefined category; server validates against allowlists. |
| GAD narrative | Text area | Allows explanatory text with a defined length limit. |
| Date of incident / requested accommodation | Date input | Optional; strict date format and valid calendar date. |
| Email / contact number, if collected in a future form | Type-specific input + server validation | Browser input hints improve usability; server remains authoritative. |

**Input-mask note:** Date and time fields use native HTML `date` and `time` controls, which provide browser-native structured entry. Email fields use `type=email`; numeric counts use `type=number` with minimum/maximum bounds. Do not apply a fabricated mask to the school ID or free-text contact details unless CSPC confirms the exact identifier/contact format. Any future school-ID or telephone mask must be enforced on both client and server.

## 5. Six Input Validation Checks Matrix

| Check | Technical rule in SpaceHub | Actionable error message |
|---|---|---|
| Completeness | Required reservation fields, report type radio group, category, and GAD description must be present; trim whitespace before checking. Browser-side form validation now highlights missing/invalid fields; route-level server checks remain authoritative. | “This field is required. Please provide a value.” |
| Check Digit | Apply only to identifiers that have an institutionally defined check-digit algorithm. No check-digit rule is currently evidenced in the supplied SpaceHub schema for school IDs or reservation references. | “The identifier's check digit is invalid. Check the number and try again.” (Use only after the official algorithm is confirmed.) |
| Format | Browser controls validate email/date/time/number formats; route-level server validation must also validate email policy, real calendar dates, bounded text lengths, and integer fields. | “Enter a valid email address/date/whole number using the required format.” |
| Range | Number of users must be a positive whole number within the configured booking maximum. If the group exceeds room capacity, the existing workflow requires an explicit additional-chairs choice and records that choice in the reservation details; descriptions and contact fields must remain within configured limits; dates must follow booking policy. | “Enter a valid group size. Your group exceeds room capacity; indicate whether additional chairs are needed.” |
| Consistency | End time must follow start time; reservation slot must not conflict with active reservations; check-out must follow check-in; anonymous submissions must not retain account linkage. | “The selected time conflicts with an existing reservation. Choose another time.” |
| Database Checks | Verify referenced user/facility exists, facility is bookable, unique email/reference constraints hold, and transaction-time availability is rechecked. Use parameterized SQL and handle duplicate/foreign-key errors. | “The selected facility is no longer available. Refresh the page and choose another option.” |

## 6. GAD Feature Requirement — Option C

### 6.1 Selected option and objective

SpaceHub implements **Option C: Gender Equity and Safe Space Reporting Module**. Its objective is to provide a campus-oriented channel for confidential safety concerns, harassment/discrimination concerns, accessibility or lactation/caregiving accommodation requests, and confidential feedback related to campus facilities and services.

### 6.2 Functional requirements

- GAD-FR-01: An authenticated student/faculty user can submit a safety concern, accommodation request, or confidential feedback.
- GAD-FR-02: The form provides predefined categories and optional date/location details.
- GAD-FR-03: The submitter can choose anonymous submission. Anonymous records are not linked to the submitter's user account; account-based status tracking is therefore unavailable for those records.
- GAD-FR-04: The form accepts optional preferred contact details for identified submissions. Anonymous submissions discard contact details to preserve anonymity.
- GAD-FR-05: The submitter receives a reference number and can view the status of identified submissions associated with their account.
- GAD-FR-06: Only the System Administrator role can review and update GAD submissions in this initial release. Building Administrators and ordinary users cannot browse the report queue.
- GAD-FR-07: Each privileged report view and status update is written to `gad_access_logs`.
- GAD-FR-08: General audit logs record that a submission/status action occurred but do not duplicate confidential narrative content.
- GAD-FR-09: The interface explains that the form is not an emergency service and directs users in immediate danger to campus authorities/local emergency services.

### 6.3 Non-functional and privacy requirements

- Enforce authentication, CSRF protection, server-side input validation, parameterized SQL, and role authorization.
- Minimize personal information. Do not request gender identity, pronouns, or demographic details unless they are necessary and explicitly justified for a later approved requirement.
- Restrict GAD record access separately from building-level reservation access.
- Keep confidential report text out of ordinary audit details, notifications, and public pages.
- Establish a campus-approved GAD focal-person/office, escalation process, retention period, and emergency referral protocol before production use. The current archive does not identify a designated GAD office or officer role; the initial implementation therefore restricts review to System Administrators as a technical access boundary, not as a substitute for institutional policy.

### 6.4 Data schema addition

| Table | Important fields | Purpose |
|---|---|---|
| `gad_reports` | `reference_no`, `reporter_user_id` (nullable), `report_type`, `category`, `incident_or_needed_date`, `location`, `description`, `is_anonymous`, `preferred_contact`, `status`, `admin_response`, `reviewed_by`, timestamps | Stores confidential submissions and workflow status. |
| `gad_access_logs` | `actor_user_id`, `report_id`, `action`, `ip_address`, `created_at` | Records who accessed or updated a confidential record. |

The SQL migration is `database/migrations/20261203_gad_safe_space.sql`. It is separate from the base schema and must be applied to both local and production databases before enabling the feature.

### 6.5 GAD data flow

```mermaid
flowchart TD
  A[Authenticated student/faculty] --> B[Safe Space form]
  B --> C{Valid fields?}
  C -->|No| D[Show actionable validation error]
  D --> B
  C -->|Yes| E{Anonymous?}
  E -->|Yes| F[Save report without reporter ID or contact]
  E -->|No| G[Save report with account link and optional contact]
  F --> H[(Confidential GAD report store)]
  G --> H
  H --> I[Generate reference / receipt]
  H --> J[System Administrator restricted review]
  J --> K[Access log]
  J --> L[Update status and response]
  L --> K
  L --> M[Status visible to identified submitter]
```

### 6.6 GAD acceptance tests

| ID | Test | Expected result |
|---|---|---|
| GAD-T01 | Submit valid identified report | Report is stored with authenticated user ID; reference is generated. |
| GAD-T02 | Submit valid anonymous report | Report is stored with `reporter_user_id = NULL`, `is_anonymous = 1`, and no preferred contact value. |
| GAD-T03 | Submit without type/category/description | Submission is rejected with actionable message. |
| GAD-T04 | Submit description shorter than 20 or longer than 5,000 characters | Server rejects the submission. |
| GAD-T05 | Student attempts `/support/admin` | Access denied; no report data is returned. |
| GAD-T06 | Building Administrator attempts `/support/admin` | Access denied; building role does not grant GAD review permission. |
| GAD-T07 | System Administrator opens a report | Report detail is displayed and a `VIEW` access log is inserted. |
| GAD-T08 | System Administrator updates status | Status/response are saved and an `UPDATE_STATUS` access log is inserted. |
| GAD-T09 | Identified submitter opens support page | Only their own identified submissions are listed. |
| GAD-T10 | Inspect ordinary audit details | Confidential report narrative/contact details are not copied into general audit logs. |

## 7. Deployment and verification checklist

1. Back up the target database.
2. Apply `database/migrations/20261203_gad_safe_space.sql` to the local database.
3. Deploy the updated application code.
4. Apply the same migration to the production database using the approved database console/migration process.
5. Confirm `gad_reports` and `gad_access_logs` exist.
6. Test student/faculty submission, anonymous submission, and identified status display.
7. Test that Building Administrators and students cannot access `/support/admin`.
8. Test System Administrator review and access logging.
9. Confirm no sensitive report narrative is included in general audit logs or routine notifications.
10. Obtain campus approval for the real-world recipient, response timeline, escalation, retention, and emergency process before advertising this as an official reporting channel.

## 8. Scope and evidence notes

- The supplied source archive confirms the existing application uses Express routes, EJS views, a MySQL-compatible database layer, session-based authentication, CSRF middleware, building-scoped administrator middleware, QR check-in routes, and an audit utility.
- The supplied archive did not include a separate midterm manuscript with instructor/peer annotations. The diagrams and requirements here are a reconstructed/refined baseline from the code and the assignment text, not a transcription of unavailable instructor feedback.
- The authenticated application layout now has a persistent bottom status zone, and the shared client-side validation script provides field-level, actionable feedback for native required/type/length/range/pattern constraints plus password-confirmation and date-order consistency checks. Server-side validation remains authoritative and is route-specific; this is not a claim that every existing route has been exhaustively audited. A check-digit algorithm is intentionally not invented because the archive does not define one for the current SpaceHub identifiers.
- The new GAD module is a technical prototype. Institutional ownership, safeguarding policy, legal/privacy review, staff training, and a response protocol are prerequisites for production use as an official campus reporting channel.
