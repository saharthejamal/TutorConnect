The questions Dr. Fu implied are:

1. Who registers users? (ref. comment: UC-08 and FR-01)

		no public registration, seeded accounts for intial version. future state can include school integration. 

2. How are tutors represented? (ref. comment: 3.1.2 Tutor Profile.Attributes)

		Tutor Profile is enabled from Student Profile, not inherited. 1-to-1 association on Student and Tutor relationship.

3. How are administrators represented? (ref. comment: 3.1.2 Tutor Profile.Attributes)

		User accounts with admin permissions

4. How are appointments stored? (ref. comment: 3.1.5 appointment.attributes)

		this is a db normailzation issue related to appointment data redundancy, since tutor can be identified thru availability of appointments. changing the db schema to appointments belongs to availability belongs to tutorprofile to reduce duplicated data. adding hard stop on changes to booked availability and retention on historical records for appointments. no deletion, only state=0 inactive/cancelled. 

5. What happens when a tutor is removed? (ref. comment: FR-06 and FR-14)

		disabling a tutor has a hard stop while active appointments exist. adding validity requirements. 

6. What appointment statuses exist? (ref. comment: FR-14)

		adding a 'completed' status to combat active historical sessions. also retention on historical data on a system wide scale, state = 0 or 100. 

7. Modifiability or Major Changes? (ref. comment: NFR-09)

		determine measurable verification for demo. possibly modifying logic live and confirming unchanged schema, confirming functionality unimpacted. 
