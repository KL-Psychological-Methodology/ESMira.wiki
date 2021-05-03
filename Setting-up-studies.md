[[/images/web_adminStudy-en.png]]


## Saving the study
This will save all current changes to the server and will increase the later part (after the dot) of the version number.
Participants that are already part of the study **will not** receive these changes **unless** you increase the study version.
**However**, Participants that join the study, will participate **with** these changes study.

## Increase the study version
This will increase the former part (before the dot) of the version number.
All participants that are already part of the study will receive an update with the newest version of the study.

## Study description
Change various descriptive settings of the story. These include:
**Title**: The title of the study

**Contact email**: An email address participants can use to contact the researcher. It will be shown in the web version (at the top right of the study page) and in the app.

**Description**: A description of the study that will be shown in the Web version and in the app before participants are able to join the study.

**Informed Consent (can be left empty)**: If the informed consent is not empty, participants need to accept it before being able to join a study. If empty, no informed consent will be shown.

**Instructions after joining (can be left empty)**: In the app, these instructions will be shown right after joining the study. They will not be shown in the web version.

**Additional app installations instructions (Web version)**: A (HTML)-Text which is shown in the [App Install instructions](Public-features.md#XXX).

**Instructions for choosing a username**: In the Web version, participants can choose their own username (in the app, a random username is generated automatically). These instructions are shown in the Web version when creating a username.

**Instructions after completing a questionnaire (Web version)**: This message is shown after a questionnaire was saved. The message is only shown in the Web version and not in the App.

## Edit Questionnaire
Here, you can edit existing questionnaires or create new ones (using the "Create" button).
A questionnaire consists of one or several pages. For each page you can set a header (text that will be shown at the beginning of the page) and / or a footer (shown after the last item of the questionnaire). Ticking "Randomize item order" will shuffle the page each time it is opened.
A page can hold as many items as you need. You can change the item order by moving them via the [[images/icon_move.png]] icon.

### Configuring questionnaire items

By clicking the "Change" button at the right of an item, you can change its type and settings.

> **Note**: The variable name will be used as a column name in the data file.

> **Note**: Be aware that each item must have a unique variable name within the whole study.

Most items can be set to forced choice (by ticking "Must be filled out") and can have a "Pre-filled value" that is shown (and saved) as long as the participant has not entered anything different. Most can also have the option of showing a text ("Shown text") above the item. There are several item types to choose from:

**Simple text view**: Shows text in the questionnaire. No column will be created in the data file for this item.

**Video**: Embeds a webpage with an embedded video from an external source inside the questionnaire. Be aware that the video will be loaded as a frame inside the app (or webpage). That means you can not embed the video directly but must provide a link to an embedded webpage. If loading the video was successful, the item variable will be 1. Otherwise, it will be 0.

**Image**: Embeds an image from an external source inside the questionnaire. If loading the video was successful, the item variable will be 1. Otherwise, it will be 0.

**Text input**: An item where the participant can input text.

**Number input**: An item where the participant can input a number (positive or negative). You can set if decimal numbers are allowed by ticking "Allow decimals".

**Binary item**: Gives two answers that can be chosen from.

**Date input**: An item where the participant can input a date.

**Time input**: An item where the participant can input a time of day. Its value can either be saved in the data file as text (e.g. "02:30") or as accumulated minutes (e.g. "150").

**Likert scale**: A Likert scale with dots. See [Wikipedia](https://en.wikipedia.org/wiki/Likert_scale)

**Visual analogue scale**: A scale representing 0 to 100 from left to right.
If no default value is used, the scale will initially be empty and when clicked a thumb will appear at the clicked position.

> **Note**: Be aware that the visual analogue scale behaves slightly different in the web version when the participant has JavaScript disabled (see [Public features](Public-features.md#questionnaires))

**List - single choice**: A list where the user can choose **one item** out of predefined options. The appearance of this item can vary on different smartphones, browsers or operating systems. The item that was chosen will be saved as text in the data file.

**List - multiple choice**: A list where the user can choose **several item** out of predefined options. The appearance of this item can vary on different smartphones, browsers or operating systems. All items chosen will be saved as text (concatenated with ";") in the data file. 

**Dynamic item**: This item has its own pool of several items and changes every time the questionnaire was filled out. The items can either be ordered (first item is shown until questionnaire was filled out, second item, ... when all items have been shown, the list restarts) or randomized (every time an item is picked at random. Each item is only shown once until all items have been shown).


## Availability and runtime
Here, you can set on which platform (Android, iOS or Web interface) the study should be available ("Study availability"). Participants can not join the study on that platform if the study is not available on it.

If you want you study to be available on a platform but instead want to hide a specific questionnaire on certain platforms you can uncheck the platform in "Availability of questionnaire".

By setting an end date or runtime expiration you can control for how long a questionnaire is visible. With the start date or runtime activation you can hide a questionnaire at the beginning of a study and show it after a certain amount of time.

**Questionnaire can only be filled out once**: The questionnaire will be hidden for good as soon as it was filled out by the participant.

**Questionnaire can only be filled out once per notification**: Normally, the questionnaire is hidden. After a notification (from this questionnaire) was issued (See [Actions](#Actions)) the questionnaire is visible until it was filled out or after a set amount of time (if an amount other than "0" was entered).

**Time distance between completion of questionnaire**: After the questionnaire was filled out it will be hidden for a set amount of time.

**Questionnaire can only be filled out at a specific time of day**: The questionnaire will be hidden during the day before and after the given time window.

> **Note**: When all questionnaires are disabled for good (either because their end date or the expiration runtime was reached, or the option "Questionnaire can only be filled out once" is checked, and the questionnaire has been filled out), the app automatically leaves the study.

> **Note**: All trigger (e.g. notifications. See [Edit triggers](#edit-triggers)) that would happen while a questionnaire is hidden (e.g. because their expiration runtime was reached) will be skipped.



## Edit triggers

Trigger will either be executed by [events](#events) ("**Add event**") or on a [recurring basis](#schedules) ("**Add schedule**").
When executed, all actions that have been created for the trigger will be carried out.

> **Note**: Android and iOS behave slightly different when dealing with timed actions (either events with a timeout or schedules). See [Difference between Android and iOS](App-overview.md#timed-actions) 


### Actions

An action will always evoke a notification showing the message you provided for the action. Depending on what executed the trigger the notification title will either be the title of the time of day (see [Schedules](#schedules)), or the title of the event (see [Events](#events)).

These types of actions are possible:

**Invitation to questionnaire using a notification**: Creates a clickable notification. When clicked, the notification will open the corresponding questionnaire.

**Message to participant**: Sends a message to the participant using the [Message system](Anonymous-messages.md).

**Simple notification**: Creates a simple notification that is not clickable.

> **Note**: All actions (e.g. notifications) that would happen while a questionnaire is hidden (e.g. because their expiration runtime was reached) will be skipped (See [Availability and runtime](#availability-and-runtime).


### Schedules

Schedules are executed repeatedly every amount of days ("Repeat every"). You can also set if the schedule should only be executed at specific days of the month or specific weekdays. In this case the set amount of days ("Repeat every") will become the minimum of days in between executions (**example**: A schedule is set to be executed every 10 days and only on Wednesdays and Fridays. The first time it is executed on Fridays 2nd. 10 days later would be a Monday, so the next execution will be on Wednesday 14th).

In order to be executed, a schedule needs to have at least one time of day. The times of day determine when the schedule will actually be executed. Times of days can either be fixed to the same time every day or randomly chosen.
When set to **random**, you have to provide a start and end time (which span the time window in which the times of day are chosen), and a frequency (which determines how many times the schedule will be randomly executed in the set time window).
If you set a frequency greater than 1, you can also make sure, that the randomly chosen times can not be closer together than the minimal interval by changing "Shortest interval".
Another option when set to **random** is to set "Fixed" to "On". This will "fix" the points in time for the rest of the study after they have been randomly chosen.

> **Note**: On some (Android-) phones the backgroundtasks responsible for timebased notifications are restricted. Read [When notifications are not working](App-overview.md#when-notifications-are-not-working) for more information.


### Events

There are several in app events that can initiate a trigger. Note that only events concerning the same study are executed. And usually Event triggers are only executed by events from the same questionnaire (events like "join" that are not bound to any questionnaire will execute all Event Trigger from that type).
For each event you can provide a delay which defines the waiting time until the actions should be executed after the event has occurred.

**Will only be triggered by events from a specific questionnaire**: This overrides the default behaviour and has the Event Trigger listen to events of the given questionnaire.

**Will only be triggered by events from other questionnaires (from this study)**: This reverses the default behaviour and has the Event Trigger listen to events from **other** questionnaires instead.

The following events are possible:

**actions_executed**: When the actions of a trigger are executed (Only created in iOS. See [Differences between Android and iOS](App-overview.md#time-of-execution)).

**invitation**: When a notification, that leads to a questionnaire, was created (only created in Android. See [Differences between Android and iOS](App-overview.md#time-of-execution)).

**invitation_missed**: When an invitation to a questionnaire was missed.

**joined**: When the study was joined.

**message**: When a message was sent as an action for a trigger (only created in Android. See [Differences between Android and iOS](App-overview.md#time-of-execution)).

**quit**: When the study was left.

**questionnaire**: When a questionnaire was filled out.

**rejoined**: When the study was joined and there are still old statistics for this study saved in the app.

**reminder**: When a reminder for an invitation was issued (only created in Android. See [Differences between Android and iOS](App-overview.md#time-of-execution)).

**schedule_changed**: When the participant changed the schedule of the study.

**statistics_viewed**: When the participant viewed the statistics.

**study_message**: When a study message (a message that can be sent to participants over the web interface. See [Send message](Anonymous-messages.md#sending-messages)) was displayed.

**study_updated**: When the study was updated.



## Create charts

Charts can be used to give your participants feedback and also for you to have live statistics on the web interface (See [Show data or statistics](Show-data-or-statistics.md)).
Charts can either be calculated **using all participants' data** or individually by only **using data from one participant**.

Charts using all participants' data are publicly visible (in the app and also in the Web Interface. See [Public features](Public-features.md#show-statistics-from-studies)). Data for these charts are collected on the server using data from all participants in a study.

Individual charts are only available for participants using the Android or iOS app and are only visible for them only (as well as in the [Data section](Show-data-or-statistics.md#participant)). Only data from the individual participant is used for these charts.


### Configuring a chart

If you want to show a chart to participants only after they have completed the study, check the option "**Only visible for participants who have finished the study**". Be aware that participants who have left the study prematurely will also be able to see this chart.

Charts have a **chart type**, and a **data type**. The chart type determines how (/in which kind of chart) the data is presented.

There are several data types to choose from:

**Per day**: Responses for a variable will be cumulated per day, and each entry on the x-axis will represent one day. With the "**Value**" setting you can change if the y-axis should either display the calculated mean over a day (**Mean**), all responses from a day added together (**Sum**), or a count of the number of saved responses for a day (**Count**).

**Frequency distribution**: The number of different responses **over all variables** will be counted. Each entry on the x-axis will represent a different response value. The y-axis will show the number of responses with this value. Checking "**Count in percent**" will display the values on the y-axis as percentages. When "**Treat values on x-axis as number range**" is checked, the values will represent a series of numbers starting with the lowest number from the responses and ending with the highest number from the responses.

**Total sum**: There will be only one value **per variable** on the x-axis: A cumulated value over all responses. With the "**Value**" setting you can change if the y-axis should either display the calculated mean over a day (**Mean**), all responses from a day added together (**Sum**), or a count of the number of saved responses for a day (**Count**). This data type is probably only useful if more than one variable is used on the y-axis.

**Comparison on x- and y-axis**: The responses of the x-axis variable will be shown together with the respective y-axis variable. It makes only sense to compare variables that are saved together (or in quick succession. Soo Note below). The scatter plot is probably the best chart type choice to display this datatype properly.    
> **Note**: When the data type "Comparing on x- and y-axis" is chosen, chart data is actually cumulated into small timeslots (default 675 seconds) to save space and performance. All responses that are saved within that timeslot are treated as one entry on the x-axis or y-axis respectively.
> 
>When the number of saved timeslots becomes too great, the server will automatically increase the size of the timeslots for that value to reduce the number of entries and also issue an error report as information.


A chart can display several variables (or variable sets for the data type "Comparison on x- and y-axis"). For each variable you can also add one or multiple conditions.
When saving a response, the conditions of each variable (in the response) are checked. If the outcome of the conditions is false, the data for this response will be ignored for this variable.
> **Note**: The outcome of conditions must be fulfilled **at the time, the response is recorded**. Therefore, you can only check variables for the conditions that are saved at the same time as the axis variable

## Calculate sum scores

ESMira can automatically calculate additional variables by adding (or subtracting) several other variables together. Each sum score will create a new variable in the questionnaire data file.

## Edit study source code

Usually, you will not need this option. Here, you can view and manually change the source code (JSON) of the study.

## Study settings

"**Allow participants to write messages**": Enables the message-tabs for participants. If this option is disabled, ths message tab in the app is hidden, unless they received a message from the researcher. Participants will not be able to write messages to the researcher (also, they will not be able to respond to received messages).

"**Freeze study**": When this option is checked, no new data can be saved for this study (including messages). The server will respond with an error to any attempt of sending data for this study to the server. This means, that apps that try to send data to the server, will automatically try again after a couple of hours.

### Save event in events.csv

Most events that happen in the app will not be sent to the server. Events, that are enabled in these settings, will create an entry in the events.csv.
The events "joined", "questionnaire", "quit" will always be sent to the server.

## Publication, Links & QR code

After you are done setting up the study, this is the place where you make sure participants can find and join your study.

### Access keys

You can add one or more access keys that will be needed to find and join your study. If you do not add an access key, then the study will be publicly visible.

> **Note**: You can add several access keys that link to your study. The access key, a participant used to join the study, will be saved in the event.csv.

> **Note**: Different studies can share an access key. 

### Qr codes

You can create a QR code that can be quickly scanned by participants to join the study.
For the ESMira app, it does not matter which QR code is scanned. They all lead to the study. But you can control where the QR code leads when it is scanned by other QR scanner apps.

### Urls to web version

These are the urls that are also incorporated into the QR code.
If you want to give participants the option to use the web version of ESMira you can give them direct links to either the overview of the study or directly to specific questionnaires.
Three different types of urls are generated:

#### Study information
A page that shows the [study information](#study-description) and a list of all available questionnaires.
This url has the format `https://example.com/[ACCESS KEY]+[STUDY ID]` or, if the study has no access key: `https://example.com/[STUDY ID]`.

#### App installation instructions
A page with automatically generated instructions on how to install the ESMira app on Android or iOS. The [additional app installation instructions](#study-description) are shown at the beginning of the page.
This url has the format `https://example.com/[ACCESS KEY]+a[STUDY ID]` or, if the study has no access key: `https://example.com/a[STUDY ID]`.

#### Direct link to a specific questionnaire
A direct link to a specific questionnaire of the study. If the participant opens the questionnaire for the first time, the participant is asked to accept the informed consent (if one is given in [study information](#study-description)) and provide a user id.
This url has the format `https://example.com/[ACCESS KEY]+a[STUDY ID].[QUESTIONNAIRE INDEX NUMBER]` or, if the study has no access key: `https://example.com/a[STUDY ID].[QUESTIONNAIRE INDEX NUMBER]`.

> **Note**: If the web version is disabled in [Availability and runtime](#availability-and-runtime), all links will automatically lead to the "App installation instructions".

## Duplicate study & Delete study

Use these buttons if you want to copy this study (and create a second one) or delete the study. Be aware that when you delete a study, all its data (and backups) will be deleted and cannot be restored!