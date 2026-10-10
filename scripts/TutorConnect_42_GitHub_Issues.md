# TutorConnect — 42 GitHub Issue Drafts

Copy each **Title** into GitHub’s issue title field and the text under **Body** into its description. These are **review/specification issues**, not 42 separate coding tickets. The submitted SRS is the source; “Open question” items are unresolved and are not assumed requirements.

**Suggested labels:** `use-case`, `data-model`, `functional-requirement`, `non-functional` (one type label per issue).
**Suggested milestone:** Software Design Specification for issues that must be resolved before the SDS; leave others unassigned until prioritized. **Do not close** an issue merely because the text appears in the submitted SRS.

---

## UC-01 — Log In

**Title:** UC-01 — Log In

**Body**

**Type:** Use case  
**SRS reference:** §2.2  
**Related:** FR-01; NFR-06; NFR-07

**Submitted SRS:** Actor(s): Student, Tutor, Administrator. User enters login information to access the system.

**Review / open question:** Clarify who creates/registers user accounts (professor comment on FR-01).

**Checklist**

- [ ] Confirm actor, trigger, and preconditions.
- [ ] Write main success flow and exceptions.
- [ ] Record postconditions and related FRs.
- [ ] Update working specification / SDS workflow as needed.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## UC-02 — Search for Tutor

**Title:** UC-02 — Search for Tutor

**Body**

**Type:** Use case  
**SRS reference:** §2.2  
**Related:** FR-03

**Submitted SRS:** Actor(s): Student. Student searches for tutors based on a subject.

**Review / open question:** Clarify what happens when no tutors match.

**Checklist**

- [ ] Confirm actor, trigger, and preconditions.
- [ ] Write main success flow and exceptions.
- [ ] Record postconditions and related FRs.
- [ ] Update working specification / SDS workflow as needed.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## UC-03 — View Tutor Availability

**Title:** UC-03 — View Tutor Availability

**Body**

**Type:** Use case  
**SRS reference:** §2.2  
**Related:** FR-05

**Submitted SRS:** Actor(s): Student. Student views available tutoring time slots.

**Review / open question:** Clarify how booked or invalid slots are excluded.

**Checklist**

- [ ] Confirm actor, trigger, and preconditions.
- [ ] Write main success flow and exceptions.
- [ ] Record postconditions and related FRs.
- [ ] Update working specification / SDS workflow as needed.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## UC-04 — Book Appointment

**Title:** UC-04 — Book Appointment

**Body**

**Type:** Use case  
**SRS reference:** §2.2  
**Related:** FR-08; FR-10

**Submitted SRS:** Actor(s): Student. Student selects an available time slot and creates an appointment.

**Review / open question:** Confirm what happens if a slot is booked by another student before submission.

**Checklist**

- [ ] Confirm actor, trigger, and preconditions.
- [ ] Write main success flow and exceptions.
- [ ] Record postconditions and related FRs.
- [ ] Update working specification / SDS workflow as needed.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## UC-05 — View Appointments

**Title:** UC-05 — View Appointments

**Body**

**Type:** Use case  
**SRS reference:** §2.2  
**Related:** FR-09; FR-13

**Submitted SRS:** Actor(s): Student, Tutor, Administrator. User views relevant scheduled appointments.

**Review / open question:** Confirm which appointment details each role can see.

**Checklist**

- [ ] Confirm actor, trigger, and preconditions.
- [ ] Write main success flow and exceptions.
- [ ] Record postconditions and related FRs.
- [ ] Update working specification / SDS workflow as needed.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## UC-06 — Cancel Appointment

**Title:** UC-06 — Cancel Appointment

**Body**

**Type:** Use case  
**SRS reference:** §2.2  
**Related:** FR-11

**Submitted SRS:** Actor(s): Student. Student cancels a scheduled appointment.

**Review / open question:** Confirm when the canceled slot becomes available again.

**Checklist**

- [ ] Confirm actor, trigger, and preconditions.
- [ ] Write main success flow and exceptions.
- [ ] Record postconditions and related FRs.
- [ ] Update working specification / SDS workflow as needed.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## UC-07 — Manage Availability

**Title:** UC-07 — Manage Availability

**Body**

**Type:** Use case  
**SRS reference:** §2.2  
**Related:** FR-06; FR-07

**Submitted SRS:** Actor(s): Tutor. Tutor creates, updates, or removes available time slots.

**Review / open question:** Professor asks how time validity is checked; define invalid and overlapping times.

**Checklist**

- [ ] Confirm actor, trigger, and preconditions.
- [ ] Write main success flow and exceptions.
- [ ] Record postconditions and related FRs.
- [ ] Update working specification / SDS workflow as needed.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## UC-08 — Manage Users

**Title:** UC-08 — Manage Users

**Body**

**Type:** Use case  
**SRS reference:** §2.2  
**Related:** FR-12

**Submitted SRS:** Actor(s): Administrator. Administrator manages basic user information.

**Review / open question:** Professor wrote “Students?”; explicitly clarify whether students are included in administrator user management.

**Checklist**

- [ ] Confirm actor, trigger, and preconditions.
- [ ] Write main success flow and exceptions.
- [ ] Record postconditions and related FRs.
- [ ] Update working specification / SDS workflow as needed.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## UC-09 — Manage Tutors and Subjects

**Title:** UC-09 — Manage Tutors and Subjects

**Body**

**Type:** Use case  
**SRS reference:** §2.2  
**Related:** FR-14; FR-15

**Submitted SRS:** Actor(s): Administrator. Administrator manages tutor and subject information.

**Review / open question:** Clarify effects of removing a tutor on their appointments (professor comment on FR-14).

**Checklist**

- [ ] Confirm actor, trigger, and preconditions.
- [ ] Write main success flow and exceptions.
- [ ] Record postconditions and related FRs.
- [ ] Update working specification / SDS workflow as needed.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## UC-10 — Manage Appointments

**Title:** UC-10 — Manage Appointments

**Body**

**Type:** Use case  
**SRS reference:** §2.2  
**Related:** FR-13

**Submitted SRS:** Actor(s): Administrator. Administrator views and manages appointments.

**Review / open question:** Clarify which fields administrators may update and how conflicts are prevented.

**Checklist**

- [ ] Confirm actor, trigger, and preconditions.
- [ ] Write main success flow and exceptions.
- [ ] Record postconditions and related FRs.
- [ ] Update working specification / SDS workflow as needed.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## DM-01 — User

**Title:** DM-01 — User

**Body**

**Type:** Data model  
**SRS reference:** §3.1.1  
**Related:** §3.2 relationships; §3.3 ERD

**Submitted SRS:** Stores login and basic information for Student, Tutor, and Administrator users. Attributes in SRS: User ID, Name, Email, Password, Role.

**Review / open question:** Professor asks who registers users (FR-01); confirm account provisioning and whether passwords are stored as secure hashes, not plaintext.

**Checklist**

- [ ] Confirm entity purpose and attributes.
- [ ] Define keys, relationships, and relevant constraints.
- [ ] Resolve ambiguities and update ERD/schema design.
- [ ] Record any changes from the submitted SRS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## DM-02 — Tutor Profile

**Title:** DM-02 — Tutor Profile

**Body**

**Type:** Data model  
**SRS reference:** §3.1.2  
**Related:** §3.2 relationships; §3.3 ERD

**Submitted SRS:** Stores tutor-specific information; a tutor profile is associated with a User account. Attributes in SRS: Tutor ID, User ID, Description.

**Review / open question:** Professor asks why Tutor Profile is separate from User and whether inheritance would be better. Decide and justify one-to-one profile design or revise it.

**Checklist**

- [ ] Confirm entity purpose and attributes.
- [ ] Define keys, relationships, and relevant constraints.
- [ ] Resolve ambiguities and update ERD/schema design.
- [ ] Record any changes from the submitted SRS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## DM-03 — Subject

**Title:** DM-03 — Subject

**Body**

**Type:** Data model  
**SRS reference:** §3.1.3  
**Related:** §3.2 relationships; §3.3 ERD

**Submitted SRS:** Stores subjects available for tutoring. Attributes in SRS: Subject ID, Subject Name, Description.

**Review / open question:** Confirm how tutors link to multiple subjects and subjects link to multiple tutors.

**Checklist**

- [ ] Confirm entity purpose and attributes.
- [ ] Define keys, relationships, and relevant constraints.
- [ ] Resolve ambiguities and update ERD/schema design.
- [ ] Record any changes from the submitted SRS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## DM-04 — Availability

**Title:** DM-04 — Availability

**Body**

**Type:** Data model  
**SRS reference:** §3.1.4  
**Related:** §3.2 relationships; §3.3 ERD

**Submitted SRS:** Stores time periods when tutors are available. Attributes in SRS: Availability ID, Tutor ID, Date, Start Time, End Time, Availability Status.

**Review / open question:** Professor asks about validity of times (FR-06). Define constraints for start/end times, past dates, and overlap.

**Checklist**

- [ ] Confirm entity purpose and attributes.
- [ ] Define keys, relationships, and relevant constraints.
- [ ] Resolve ambiguities and update ERD/schema design.
- [ ] Record any changes from the submitted SRS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## DM-05 — Appointment

**Title:** DM-05 — Appointment

**Body**

**Type:** Data model  
**SRS reference:** §3.1.5  
**Related:** §3.2 relationships; §3.3 ERD

**Submitted SRS:** Stores scheduled tutoring sessions; SRS names Scheduled and Canceled statuses. Attributes in SRS: Appointment ID, Student ID, Tutor ID, Availability ID, Date, Start Time, End Time, Status.

**Review / open question:** Professor notes Tutor ID may be redundant because Availability already has Tutor ID. Also review repeated date/time fields; confirm whether Completed status is needed.

**Checklist**

- [ ] Confirm entity purpose and attributes.
- [ ] Define keys, relationships, and relevant constraints.
- [ ] Resolve ambiguities and update ERD/schema design.
- [ ] Record any changes from the submitted SRS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-01 — User Login

**Title:** FR-01 — User Login

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.1  
**Related:** UC-01; NFR-06; NFR-07

**Submitted SRS:** Registered users log in with email and password; valid credentials lead to the role-specific dashboard; invalid/missing inputs display errors.

**Review / open question:** Professor: “Who will register users?” Decide who creates accounts and how initial credentials are provided.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-02 — User Logout

**Title:** FR-02 — User Logout

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.1  
**Related:** UC-01; NFR-06

**Submitted SRS:** Logged-in users can log out; the SRS specifies a Yes/No confirmation and ending the session.

**Review / open question:** Confirm whether the confirmation dialog is necessary and verify protected pages require login afterward.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-03 — Search for Tutors by Subject

**Title:** FR-03 — Search for Tutors by Subject

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.2  
**Related:** UC-02

**Submitted SRS:** Students enter/select a subject and the system displays matching tutors.

**Review / open question:** Define no-results behavior; the SRS lists no error handling.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-04 — View Tutor Information

**Title:** FR-04 — View Tutor Information

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.2  
**Related:** UC-02

**Submitted SRS:** Students select a tutor profile to view name, subject, and description.

**Review / open question:** Confirm exactly which tutor details are shown and how subject associations display.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-05 — View Tutor Availability

**Title:** FR-05 — View Tutor Availability

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.3  
**Related:** UC-03; UC-04

**Submitted SRS:** Students view dates and time slots available for a selected tutor.

**Review / open question:** Confirm that only valid, unbooked time slots appear.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-06 — Create Tutor Availability

**Title:** FR-06 — Create Tutor Availability

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.3  
**Related:** UC-07

**Submitted SRS:** Tutors enter date, start time, and end time; the system stores and displays availability.

**Review / open question:** Professor: “validity of times?” Define start < end, overlap handling, date rules, and user-facing errors; these are proposed checks, not already specified.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-07 — Remove Tutor Availability

**Title:** FR-07 — Remove Tutor Availability

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.3  
**Related:** UC-07

**Submitted SRS:** Tutors can remove a time slot only if it has not been booked; booked slots produce an error.

**Review / open question:** Confirm whether an already-booked slot can be edited and how the system handles it.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-08 — Book Appointment

**Title:** FR-08 — Book Appointment

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.4  
**Related:** UC-04; FR-10

**Submitted SRS:** Student selects tutor/subject/available date and time; system rechecks availability, creates appointment, and shows confirmation or conflict error.

**Review / open question:** Ensure booking and slot reservation cannot succeed twice; coordinate with FR-10.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-09 — View Student Appointments

**Title:** FR-09 — View Student Appointments

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.4  
**Related:** UC-05

**Submitted SRS:** Students view scheduled appointments with tutor, subject, date, time, and status; canceled appointments are excluded from current schedule.

**Review / open question:** Confirm whether a separate history view is needed; do not add without agreement.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-10 — Prevent Double Booking

**Title:** FR-10 — Prevent Double Booking

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.4  
**Related:** UC-04; FR-08; NFR-02; NFR-05

**Submitted SRS:** System rejects a second booking for the same tutor and time slot and displays an error.

**Review / open question:** Coordinate with FR-08; verify simultaneous attempts cannot create duplicates.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-11 — Cancel Student Appointment

**Title:** FR-11 — Cancel Student Appointment

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.4  
**Related:** UC-06; NFR-05

**Submitted SRS:** Student cancels a scheduled appointment; status becomes Canceled, slot becomes available, current list updates.

**Review / open question:** Clarify whether cancellation is allowed at any time; SRS does not specify a cutoff.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-12 — Admin Manage Users

**Title:** FR-12 — Admin Manage Users

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.5  
**Related:** UC-08

**Submitted SRS:** Administrators view and update basic user information.

**Review / open question:** Professor: “Students?” Clarify student account coverage and whether create/deactivate actions are in scope.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-13 — Admin Manage Appointments

**Title:** FR-13 — Admin Manage Appointments

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.5  
**Related:** UC-10

**Submitted SRS:** Administrators select, update, or cancel existing appointments; system saves and displays changes or errors.

**Review / open question:** Clarify which fields can be changed and how reassignment/time changes are validated.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-14 — Admin Manage Tutors

**Title:** FR-14 — Admin Manage Tutors

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.5  
**Related:** UC-09

**Submitted SRS:** Administrators add, update, or remove tutor information.

**Review / open question:** Professor: “What about a tutor’s appointments?” Decide what happens to scheduled appointments before tutor removal/deactivation.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## FR-15 — Admin Manage Subjects

**Title:** FR-15 — Admin Manage Subjects

**Body**

**Type:** Functional requirement  
**SRS reference:** §4.1.5  
**Related:** UC-09

**Submitted SRS:** Administrators add, update, or remove subjects.

**Review / open question:** Clarify behavior when a subject is linked to tutors or appointments.

**Checklist**

- [ ] Confirm required inputs, processing, outputs, and error cases.
- [ ] Resolve open questions; note any SRS revisions.
- [ ] Identify corresponding interface/data/workflow design.
- [ ] Define at least one acceptance/test scenario.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-01 — Response Time

**Title:** NFR-01 — Response Time

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.1  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Normal actions such as login, search, and viewing appointments should respond “within a few seconds” under normal conditions.

**Review / open question:** Specify a measurable target and test conditions; the SRS is vague.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-02 — Concurrent Access

**Title:** NFR-02 — Concurrent Access

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.1  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Multiple users can access the system simultaneously without incorrect appointment or availability data.

**Review / open question:** Define a basic concurrent-booking test; coordinate with FR-10.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-03 — Data Accuracy

**Title:** NFR-03 — Data Accuracy

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.2  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Maintain accurate user, tutor, subject, availability, and appointment information.

**Review / open question:** Define validation and consistency checks for stored records.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-04 — Error Handling

**Title:** NFR-04 — Error Handling

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.2  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Show an appropriate message when an operation fails due to invalid or missing information.

**Review / open question:** Identify error cases across forms; do not expose sensitive technical details.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-05 — Data Consistency

**Title:** NFR-05 — Data Consistency

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.2  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Keep appointment and availability data consistent after create, cancel, or update actions.

**Review / open question:** Specify checks for booking/cancellation and failed updates.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-06 — User Authentication

**Title:** NFR-06 — User Authentication

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.3  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Require login before access to protected functions.

**Review / open question:** Define how unauthenticated requests are handled and how sessions are ended.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-07 — Role-Based Access

**Title:** NFR-07 — Role-Based Access

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.3  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Restrict functions according to Student, Tutor, or Administrator role.

**Review / open question:** List permissions per role and verify server-side authorization.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-08 — User Data Protection

**Title:** NFR-08 — User Data Protection

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.3  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Do not display private user information to unauthorized users.

**Review / open question:** Identify protected fields and verify cross-user access is blocked.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-09 — Modifiability

**Title:** NFR-09 — Modifiability

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.4  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Organize software so functions can be changed or added without “major changes” to unrelated parts.

**Review / open question:** Professor: “What changes are major?” Replace ambiguous wording with a verifiable design criterion.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-10 — Data Management

**Title:** NFR-10 — Data Management

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.4  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Administrators can add, update, or remove subjects and tutor information without changing application structure.

**Review / open question:** Define a demonstration/test for managing records through the interface.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-11 — Web Browser Compatibility

**Title:** NFR-11 — Web Browser Compatibility

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.5  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Accessible through commonly used modern web browsers.

**Review / open question:** Name browsers/versions to test based on course expectations.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## NFR-12 — Device Compatibility

**Title:** NFR-12 — Device Compatibility

**Body**

**Type:** Non-functional requirement  
**SRS reference:** §4.3.5  
**Related:** Relevant features across TutorConnect

**Submitted SRS:** Usable on standard computers and laptops with internet and a modern browser.

**Review / open question:** Define target viewport/device sizes for testing; mobile app is out of scope.

**Checklist**

- [ ] Clarify the requirement and make it testable where needed.
- [ ] Identify the architecture/design implication.
- [ ] Write a practical verification or test method.
- [ ] Record decision in working specification / SDS.

**Done when:** The specification is reviewed, outstanding decisions are recorded, and the SDS impact is identified.

---

## Cross-cutting items not counted among the 42

The **42** above are 10 use cases + 5 data objects + 15 functional requirements + 12 non-functional requirements. Sections **3.2 relationships, 3.3 ERD, and 4.2 interfaces** are not additional items in that count. Track them using existing SDS issues **#7 Design Database Schema** and **#8 Design User Interfaces** rather than adding more requirement issues.

Interface scope from §4.2: Student dashboard (login, tutor search/profile/availability, booking, viewing/canceling appointments); Tutor dashboard (login, availability, appointments, status update); Administrator dashboard (login, users/tutors/subjects/appointments); common role-specific navigation and logout; no required third-party software integrations.

**Important inconsistency to resolve:** §4.2 says tutors can update appointment status, while §3.1.5 lists only Scheduled and Canceled. Decide whether Completed is needed. Also clarify the account creation mechanism and professor’s comments before finalizing SDS.
