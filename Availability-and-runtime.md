## Availability and runtime
When setting the "_Study availability_" you limit on which platforms (Android, iOS or web interface) participants can join the study.

If you only want to hide a specific questionnaire on a certain platform (but participants should still be able to join the study on that platform), you can select the questionnaire and uncheck the platform in "_Availability of questionnaire_".

By setting an _end date_ or _runtime expiration_, you can control for how long a questionnaire is visible. With the _start date_ or _runtime activation_ you can hide a questionnaire at the beginning of a study and show it after a certain amount of time.

### Some other questionnaire specific settings:

**Questionnaire can only be filled out once**: The questionnaire will be hidden for good as soon as it was filled out by the participant.

**Questionnaire can only be filled out once per notification**: Normally, the questionnaire is hidden. After a notification was issued (from this questionnaire, see [Actions](Edit-triggers#Actions)) the questionnaire is visible until it was filled out or after a set amount of time (if an amount other than "0" was entered).

**Time distance between completion of questionnaire**: After the questionnaire was filled out, it will be hidden for a set amount of time.

**Questionnaire can only be filled out at a specific time of day**: The questionnaire will be hidden during the day before and after the given time window.

> **Note**: When all questionnaires are disabled for good (either because their _end date_ or the _expiration runtime_ was reached, or the option "_Questionnaire can only be filled out once_" is checked, and the questionnaire has been filled out), the app automatically leaves the study.

> **Note**: All triggers (e.g. notifications. See [Edit triggers](Edit-triggers)) that would happen while a questionnaire is hidden (e.g. because their _expiration runtime_ was reached) will be skipped.