All data are saved in CSV format (separated by semicolon).
In each study there exists an events.csv and a CSV for each questionnaire used in the study.
The events.csv is a logfile which contains informations about several events.

When a variable name in a questionnaire was changed or an item was added or removed, a new CSV for this questionnaire will be created. The current one will be renamed to preserve already existing data.


Apart from the columns which will depend on the created variables in a questionnaire, the following columns can be found in data files:
 
#### user_id
The id to identify the user with. Inside the app, the user id is randomly generated. When using the web interface for filling out a questionnaire, the user can choose their own user id.

#### uploaded
The timestamp (**in seconds**) when the data was received by the server. This value is created by the server and depends on the servertime. Note, that this value can be different from responseTime when the data was not immediately uploaded to the server.

#### app_type
This value specifies on which platform the data was created. Possible values are "Android" (from inside the Android app), "Web" (by using the web interface) oder "Web (NO-JS)" (by using the fallback version of the web interface where JavaScript is disabled).

#### app_version
Depending on the platform data was created with, this value either specifies the version of the Android app or of the server.

#### study_id
The id of the current study.

#### study_version
The version of the current study.

#### studyGroup_name
The study group the data belongs to (can be empty if the data does not belong to a specific group).

#### event_type
The type of event.
See [](Study-administration.md#Events) for more information on events.

#### timezone
The timezone of the participant. Please note that this value is provided by the phone (or browser). This means that the timezone can be provided in different formats. This value will be empty when data was created by using the no-JavaScript fallback version of the web interface.

#### responseTime
The timestamp (in milliseconds) when the data was created. Depends on the local time of the smartphone or browser.

#### responseTime_formatted
responseTime in a readable format.

#### form_duration
This value is only provided when the event_type is "questionnaire". This value specifies the time it took the participant to fill out the questionnaire (in milliseconds).

#### last_notification
This value is only provided when the event_type is "questionnaire". The timestamp (in milliseconds) of the last time a notification was issued from the respective study group. 

#### last_notification_formatted
last_notification in a readable format.

#### new_schedule
This value is only provided when the event_type is "schedule_changed". It specifies the new schedule when a participant changed the schedule for notifications from a study.

#### notification_scheduled
This value is only provided when the event_type is "notification". The time for when the notification was actually scheduled. Normally, this value should coincide with the responseTime. If not, then either the phone was shut down for the time of notification or the background task of ESMira was killed.

#### notification_scheduled_formatted
notifcation_scheduled in a readable format.

#### notification_successfull
This value is only provided when the event_type is "notification". ESMira tries to test if posting of the notification was successfull. If yse, then the value "1" will be saved. Unfortunately, this test is not very reliable on most phones (especially older ones).

#### model
The Model number of the smartphone. When the web interface was used, then the User-Agent-String from the browser is saved.

#### os_version
The OS-version of the smartphone. This value will be empty when the web interface was used.

#### manufacturer
The OS version of the smartphone. This value will be empty when the web interface was used.

#### ip
The IP from which the data was received. The last digits are removed to provide anonymity.