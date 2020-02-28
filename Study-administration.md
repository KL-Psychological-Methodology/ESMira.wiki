## General study settings
After selecting a study, when you are logged in and your account has either "admin" permissions or "change" permissions for the respective study (see [User](Web-overview#User)), several new options will appear:

[[/images/study.png]]

### [1] Show data
Data can either be downloaded (in CSV format, separated by semicolon), listed inside the browser or used to calculate different kinds of charts.
When viewing data with the browser, columns can be filtered by value by clicking on the header and choosing which values should be visible.
Read [Downloaded data](Downloaded-data) for more information about the data itself.


### [2] Send message
This option is meant to send a message to all current participants. It can take up to 12 hours until participants receive the message. When they do, a dialog will be opened on their phone. Note, that participants who join the study after the message has been saved, will also receive it. When the message is removed, it will not be shown to any participant anymore.

### [3] Version
The current version of the study. This number will be increased when the study is changed and the publish button is pressed (see [Saving-a-study](Web-overview#Saving-a-study)).

### [4] Visibility
Set where and if the study is listed for participants. When the study is not published, it will neither show up in the web interface nor in the smartphone.

### [5] Access keys
You can set one or several access keys which need to be provided first by participants to see a published study. Different studies can use the same access key.

### [6] About study
Change general information about the study.

### [7] QR code and urls
When using ESMira on the smartphone, participants need to enter the correct credentials to find your study. One way would be to enter them manually or scanning a QR code with the app (see [App Overview](App-overview#Joining a study)).
The listed urls lead directly to the web interface of the current study.
When the QR code is scanned within the ESMira smartphone app, the participation screen of respective study will automatically opened.
When scanned with a regular QR scanner, it will link to the web version of the study. You can select if it should link to the list of questionnaires or directly to a specific questionnaire. 

### [8] Change statistics
Statistics are a way of giving your participants direct feedback.
There can be public statistics (charts which consists of data from all participants of a study) and personal statistics (charts which consists of only data from the participant himself/herself).

In case you want have charts that might influence the answers of your participants while the study is still ongoing, you can configure them to be hidden as long as the participant is still participating to the study (when this option is enabled, the chart can not be viewed in the web interface as well). 


### [9] Groups
View and edit the groups of a study. Read more at [Changing a study group](#Changing-a-study-group).

### [10] Edit source code
This option mainly exists for debugging. You can view and directly change the source code of the JSON-settings of the study.

### [11] Duplicate study
Copy the current study and recreate it with another name (its data is not duplicated).

### [12] Delete study
Delete the current study. This option will irrevocably remove the study and its data!



## Changing a study group
Every study is organised into groups each representing a questionnaire with their own triggers and visibility.


[[/images/group.png]]

### [1] Edit questionnaire
With this option, you can create a questionnaire which can be filled out by participants. A questionnaire can consist of multiple items with various types and can be organized into several pages.
The following item types are available:



#### Simple text view
A predefined text in the questionnaire. No variable will be created for this item type.

#### Dynamic item
Shows a text which changes every time the questionnaire was completed. All items have to be shown before they are able to be repeated.

#### Likert scale
A basic Likert scale with a predefined number of responses.

#### Visual analogue scale
A scale representing 0 to 100 from left to right.
Normally, the scale will initially be empty and when clicked a thumb will appear at the clicked position. 
But because of technical restrictions in the Web interface, when the user has JavaScript disabled, the thumb will initially be positioned at position 50.
Also, when the user has skipped this item 50 will be saved instead of a missing when the user has JavaScript disabled. 

#### Number input
A text field where only numbers (positive or negative) can be entered. They can also be configured to allow decimal numbers. 

#### Time input
A field where the user can enter a time of day. The appearance of this item can vary on different smartphones, browsers or operating systems.

#### Date input
A field where the user can enter a date. The appearance of this item can vary on different smartphones, browsers or operating systems.

#### List - single choice
A list where the user can choose one item out of list of predefined options. The appearance of this item can vary on different smartphones, browsers or operating systems.

#### List - multiple choice
A list where the user can choose several item out of list of predefined options. The appearance of this item can vary on different smartphones, browsers or operating systems.

#### Video
Shows an embedded video. The return value will be 1 the video was loaded successfully. Otherwise it will be 0. Example for a Youtube video: "https://www.youtube.com/embed/XXXX".

## [2] Changing triggers
Triggers are a way to have the smartphone app react in a timely fashion or react to certain events. Each trigger consists of at least one action and at least one schedule or event which will trigger all actions of the trigger.

### Schedules
Schedules define a specific time when the actions of a trigger should be executed. Each schedule can have multiple times of day which will be repeated according to the settings of the schedule. When enabled, the times of day can be changed by the user from inside the smartphone app.
The points in time can either set to a static time of day, or can be random. A random point in time chooses one or more (depending on its frequency) times of day in between the provided Start Time and End Time.

When the containing group reaches its end date or its respecitve period ended (see [Visibility](#Visibility)), or the whole study is not active anymore, the schedule stops repeating itself.
On some phones the backgroundtasks responsible for timebased notifications are restricted. Read [When notifications are not working](App-overview#When notifications are not working) for more information.

### Events
There are several in app events that can initiate a trigger. Note that only events concerning the same study are checked. For each event you can provide a delay which defines the waiting time until the actions should be executed after the event has occurred. The following events are possible:

#### joined
When the study was joined.

#### rejoined
When the study was joined and there are still old statistics for this study saved in the app.

#### quit
When the study was left.

#### questionnaire
When a questionnaire was sent.

#### notification
When a notification was created.

#### reminder
When a reminder for a notification was created.

#### message
When a message on screen was created.

#### study_message
When a study message (a message that can be sent to all participants over the web interface. See [Send message](Study-administration#[2]-Send-message)) was displayed.

#### schedule_changed
When the participant changed the schedule of the study.

#### study_updated
When the study was updated.

#### statistics_viewed
When the participant viewed the statistics.

### Actions
All actions that are defined for a Trigger will executed when a defined schedule is reached and / or when a defined event occured. There is no limit on how often each action is executed and if the same action is defined multiple times, it will also be executed multiple times (if possible).
There are several actions that can be defined:

#### Notification for questionnaire
Issues a notification on the smartphone. When clicked, it will lead the user to the questionnaire of this group.
It is also possible to define reminders. When reminders are enabled, the notification will be repeated after a set interval unless the user completes the questionnaire before the time delay.

#### Notification and message on screen
The user will be interrupted with a message on the screen. Also, a notification is issued which will reopen the message when clicked.

## Visibility
The questionnaire of a group can be hidden depending on several conditions.

### [3] Lifetime of group
The lifetime of a group determines for hor long its questionnaire will be available and its triggers will be elicited.
When the lifetime of all groups of a study have expired, the ESMira app automatically leaves the study (and issues an according event).

### [3] General visibility
The settings here determine the lifespan of the whole group. When these conditions are not met anymore, the group and its questionnaire will be disabled and no actions for this group will be executed anymore.

### [4] Visibility of questionnaire
A questionnaire can be set to be temporarily hidden dependent on certain criteria. Notifications regarding this group will be skipped when the questionnaire is hidden at that moment. But other actions will still be issued.