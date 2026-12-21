# Dayflow — Weeks 01–02 Project Proposal

## Project overview
**Name:** Dayflow — Student Daily Planner  
**Sector:** Education  
**Target users:** College students organizing academic and personal responsibilities.

## Problem statement
Students may track deadlines and daily responsibilities across notebooks, notes applications, and separate reminders. Scattered information makes it harder to review priorities and may cause tasks to be overlooked.

## Proposed solution
Dayflow provides one focused mobile workflow to create a task, assign a date and time, view the task in a daily list or schedule, and mark it complete.

## Core workflow
Create task → enter title/date/time → save → view in Today or Schedule → mark complete.

## Initial scope
- Add tasks with title, date, and time
- View all tasks and filter by status
- View tasks in a date-ordered schedule
- Mark tasks complete or pending
- Delete tasks
- Habit checklist and editable notes/goals as secondary prototype sections

## Out of scope
Cloud synchronization, online accounts, collaboration, AI recommendations, external calendar integration, real push notifications, and persistent storage.

## Proposed technology stack
- Dart programming language
- Flutter framework
- Material 3 interface
- In-memory sample data for this milestone
- Android Studio or VS Code; Git for version control

## Success measure
A first-time tester should be able to create a task with a title, date, and time; find it in the task list or schedule; and mark it complete without assistance. Suggested target: at least 4 of 5 consenting testers complete the workflow successfully. Record actual observations rather than assuming success.

## Tester and consent plan
Invite students who represent the target audience. Explain the purpose, tasks, and voluntary nature of testing. Obtain consent before the session. Use fictional task data and avoid collecting passwords, grades, student numbers, or sensitive personal information. No tester consent or user test is claimed by this project document.

## Known limitations
The prototype stores data in memory only. Data resets when the application process restarts. Persistent storage, actual scheduled notifications, accounts, and cloud services are future work.
