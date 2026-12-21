# Dayflow — Usability and Acceptance Test Plan

## Test setup
- App: Dayflow
- Platform: Android emulator or Android device; iOS simulator/device where available
- Data: Fictional sample tasks only
- Tester: Voluntary student participant who has provided consent

## Test cases

| ID | Test | Steps | Expected result |
|---|---|---|---|
| T01 | Create task | Open Add, enter title/date/time, save | Task appears in Today or Tasks |
| T02 | Complete task | Open task and select Mark Complete | Status changes to Completed and progress updates |
| T03 | Delete task | Open task and select Delete | Task is removed from lists |
| T04 | Filter tasks | Select Pending or Completed filter | Only matching tasks appear |
| T05 | Schedule view | Open Schedule | Tasks appear ordered by date |
| T06 | Empty state | Remove all tasks or start with no tasks | Helpful empty message and Add action are visible |
| T07 | Narrow screen | Run on narrow emulator or increase system text size | Main controls remain visible and usable |
| T08 | Cancel/back | Open Add and cancel or navigate back | Returns to expected screen without unintended save |

## Actual results record

For each test, record:
- Date and device/emulator
- Expected behavior
- Actual behavior
- Pass / fail
- Screenshot or evidence filename
- Issue and follow-up action

Do not mark tests as passed until they have been executed.

## Consent and privacy
Participation must be voluntary. Explain the test before it begins and obtain consent. Do not record sensitive personal information. Use fictional tasks. Report findings without identifying the participant.

## Fresh launch check
Close the app completely, relaunch it, and confirm it opens without crashing. Because this milestone uses in-memory data, task data resetting after a process restart is an expected limitation.
