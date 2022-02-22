[[/images/web_adminStudy-en.png]]

In this screen ou can view and change all settings for your study.
At the top right there are two buttons that appear when you make changes to the study:
The save button (which appears when a study has unsaved changes) and a button to increase the version of the study (which appears after changes to a study have been saved):

## Saving the study
[[/images/web_part_save-en.png]]

This will save all current changes to the server and will increase the later part (after the dot) of the version number.
Participants that are already part of the study **will not** receive these changes **unless** you increase the study version (see below).
**However**, participants that join the study after you saved your changes, will participate **with** the updated study.

> **Note**: This button only appears when a study has unsaved changes

## Increase the study version
[[/images/web_part_increase_version-en.png]]

This will increase the former part (before the dot) of the version number.
All participants that are already part of the study will receive an update with the newest version of the study.

> **Note**: This button only appears after changes to a study have been saved.

## Study description
Change various descriptive settings of the study. These include:


**Title**: The title of the study

**Contact email**: An email address participants can use to contact the researcher. It will be shown in the web version (at the top right of the study page) and in the app.

**Description**: A description of the study that will be shown in the web version and in the app before participants are able to join the study.

**Informed Consent (can be left empty)**: If the informed consent is not empty, participants need to accept it before being able to join a study. If empty, no informed consent will be shown.

**Instructions after joining (can be left empty)**: In the app, these instructions will be shown right after joining the study (if not empty). They will not be shown in the web version.

**Additional app installations instructions (Web version)**: A (HTML)-Text which is shown in the [App Install instructions](ESMira-Website#app-install-instructions).

**Instructions for choosing a username**: In the web version, participants can choose their own username (in the app, a random username is generated automatically). These instructions are shown in the web version when creating a username.

**Instructions after completing a questionnaire (Web version)**: This message is shown after a questionnaire was saved. The message is only shown in the web version and not in the app.

## Edit Questionnaire
You can edit existing questionnaires or create new ones (using the "_Create_" button).
A questionnaire consists of one or several pages. For each page, you can set a header (a text that will be shown at the beginning of the page) and / or a footer (shown after the last item of the questionnaire). Ticking "Randomize item order" will shuffle the page each time it is opened.
A page can hold as many items as you need. You can change the item order by moving them via the [[images/icon_move.png]] icon.

### Configuring questionnaire items

By clicking the "Change" button at the right of an item, you can change its type and settings.

> **Note**: The variable name will be used as a column name in the data file.

> **Note**: Be aware that each item must have a unique variable name within the whole study.

Most items can be set to forced choice (by ticking "Must be filled out") and can have a "pre-filled value" that is shown (and saved) as long as the participant has not entered anything different. Most item types can also have the option of showing a text ("Shown text") above the item. There are several item types to choose from:

**Simple text view**: Shows text in the questionnaire. No column will be created in the data file for this item.

**Video**: Embeds a webpage with an embedded video from an external source inside the questionnaire. Be aware that the video will be loaded as a frame inside the app (or webpage). That means you can not embed the video directly but must provide a link to a webpage that embeds the video. If loading the video was successful, the item variable will be 1. Otherwise, it will be 0.

**Image**: Embeds an image from an external source inside the questionnaire. If loading the video was successful, the item variable will be 1. Otherwise, it will be 0.

**Text input**: An item where the participant can input text.

**Number input**: An item where the participant can input a number (positive or negative). You can set if decimal numbers are allowed by ticking "Allow decimals".

**Binary item**: Gives two answers from which one can be chosen from.

**Date input**: An item where the participant can input a date.

**Time input**: An item where the participant can input a time of day. Its value can either be saved in the data file as text (e.g. "02:30") or as accumulated minutes (e.g. "150").

**Likert scale**: A Likert scale with dots. See [Wikipedia](https://en.wikipedia.org/wiki/Likert_scale).

**Visual analogue scale**: A scale representing 0 to 100 from left to right.
If no default value is used, the scale will initially be empty and when selected, a thumb will appear at the clicked position.

> **Note**: Be aware that the visual analogue scale behaves slightly different in the fallback version (see [ESMira Website](ESMira-Website#differences-in-the-fallback-version))

**List - single choice**: A list where the user can choose **one item** out of predefined options. The appearance of this item can vary on different smartphones, browsers or operating systems. The item that was chosen will be saved as text in the data file.

**List - multiple choice**: A list where the user can choose **several items** out of predefined options. The appearance of this item can vary on different smartphones, browsers or operating systems. All items chosen will be saved as text (concatenated with ";") in the data file. 

**Dynamic item**: This item has its own pool of sub items and changes every time the questionnaire was filled out. The items can either be ordered (the first item is shown until questionnaire was filled out, then second item, ... when all items have been shown, the list restarts) or randomized (every time an item is picked at random. Each item is only shown once until all items have been shown).


## Availability and runtime
When setting the "_Study availability_" you limit on which platforms (Android, iOS or web interface) participants can join the study.

If you only want to hide a specific questionnaire on a certain platform (but participants should still be able to join the study on that platform), you can scroll to the questionnaire and uncheck the platform in "_Availability of questionnaire_".

By setting an _end date_ or _runtime expiration_, you can control for how long a questionnaire is visible. With the _start date_ or _runtime activation_ you can hide a questionnaire at the beginning of a study and show it after a certain amount of time.

Some other questionnaire specific settings:

**Questionnaire can only be filled out once**: The questionnaire will be hidden for good as soon as it was filled out by the participant.

**Questionnaire can only be filled out once per notification**: Normally, the questionnaire is hidden. After a notification was issued (from this questionnaire, see [Actions](#Actions)) the questionnaire is visible until it was filled out or after a set amount of time (if an amount other than "0" was entered).

**Time distance between completion of questionnaire**: After the questionnaire was filled out, it will be hidden for a set amount of time.

**Questionnaire can only be filled out at a specific time of day**: The questionnaire will be hidden during the day before and after the given time window.

> **Note**: When all questionnaires are disabled for good (either because their _end date_ or the _expiration runtime_ was reached, or the option "_Questionnaire can only be filled out once_" is checked, and the questionnaire has been filled out), the app automatically leaves the study.

> **Note**: All triggers (e.g. notifications. See [Edit triggers](#edit-triggers)) that would happen while a questionnaire is hidden (e.g. because their _expiration runtime_ was reached) will be skipped.



## Edit triggers

Trigger will either be executed by [events](#events) ("**Add event**") or on a [recurring basis](#schedules) ("**Add schedule**").
When executed, all actions that have been created for the trigger will be carried out.

> **Note**: Android and iOS behave slightly different when dealing with timed actions (either events with a timeout or schedules). See [Difference between Android and iOS](App-overview#timed-actions) 


### Actions

An action will always evoke a notification showing the message you provided for the action. Depending on what executed the trigger, the notification title will either be the title of the time of day (see [Schedules](#schedules)), or the title of the event (see [Events](#events)).

These types of actions are possible:

**Invitation to questionnaire using a notification**: Creates a clickable notification. When clicked, the notification will open the corresponding questionnaire.

**Message to participant**: Sends a message to the participant using the [Message system](Anonymous-messages).

**Simple notification**: Creates a simple notification that is not clickable.

> **Note**: All actions (e.g. notifications) that would happen while a questionnaire is hidden (e.g. because their _expiration runtime_ was reached) will be skipped (See [Availability and runtime](#availability-and-runtime).


### Schedules

Schedules are executed repeatedly every amount of days ("_Repeat every_"). You can also set if the schedule should only be executed at specific days of the month or specific weekdays. In this case the set amount of days ("_Repeat every_") will become the minimum of days in between executions (**example**: A schedule is set to be executed every 10 days and only on Wednesdays and Fridays. The first time it is executed on Fridays 2nd. 10 days later would be Monday 12th, but it can not be executed on Mondays, so the next execution will be on Wednesday 14th).

In order to be executed, a schedule needs to have at least one _Time of day_. The times of day determine when exactly the schedule will be executed. Times of day can either be fixed to the same time every day or randomly chosen.
When set to **random**, you have to provide a start and end time (which span the time window in which the times of day are chosen), and a frequency (which determines how many times the schedule will be randomly executed between start and end time).
If you set a frequency greater than 1, you can also make sure, that the randomly chosen times can not be closer together than a minimal interval by changing "_Shortest interval_".
Another option when set to **random** is to set "_Fixed_" to "On". This will "fix" the points in time for the rest of the study after they have been randomly chosen for the first time.

> **Note**: On some (Android-) phones the background tasks responsible for time based notifications are restricted. Read [When notifications are not working](App-overview#when-notifications-are-not-working) for more information.


### Events

There are several in app events that can initiate a trigger. Note that usually, event triggers are only executed when the event is triggered by the same questionnaire (events like "join" that are not bound to any questionnaire, will execute all event trigger from that type).
For each event you can provide a delay which defines that its actions should be executed after a waiting time when the event has occurred.

**Will only be triggered by events from a specific questionnaire**: This overrides the default behaviour (that events will only be triggered by events from the same questionnaire) and has the event trigger listen to events of the given questionnaire.

**Will only be triggered by events from other questionnaires (from this study)**: This reverses the default behaviour and has the event trigger listen to events from **other** questionnaires instead.


The following events are possible:

**actions_executed**: Created, when the actions of a trigger are executed (Only created in iOS. See [Time of execution](App-overview#time-of-execution)).

**invitation**: Created, when a notification, that leads to a questionnaire, was created (only created in Android. See [Time of execution](App-overview#time-of-execution)).

**invitation_missed**: Created, when an invitation to a questionnaire was missed.

**joined**: Created, when the study was joined.

**message**: Created, when a message was sent as an action for a trigger (only created in Android. See [Time of execution](App-overview#time-of-execution)).

**quit**: Created, when the study was left.

**questionnaire**: Created, when a questionnaire was filled out.

**rejoined**: Created, when the study was joined and there are still old statistics for this study saved in the app.

**reminder**: Created, when a reminder for an invitation was issued (only created in Android. See [Time of execution](App-overview#time-of-execution)).

**schedule_changed**: Created, when the participant changed the schedule of the study.

**statistics_viewed**: Created, when the participant opened the statistics for a study.

**study_message**: Created, when a study message (a message that can be sent to participants over the web interface. See [Sending message](Anonymous-messages#sending-messages)) was received.

**study_updated**: Created, when the study was updated.



## Create charts

Charts are useful for giving your participants feedback and are also a way for you to have live statistics in the web interface (See [Show data or statistics](Show-data-or-statistics)).
Charts can either be calculated **using all participants' data** or individually by only **using data from one participant**.

Charts that use all participants' data are publicly visible (in the app and also in the Web Interface. See [Show statistics from studies](ESMira-Website#show-statistics-from-studies)). Data for these charts are collected on the server.

Individual charts are only available for participants using the Android or iOS app and are visible for them only (the researcher can also calculate individual charts in the [Data section](Data-and-statistics#participant)). Only data from the individual participant is used for these charts.


### Configuring a chart

If you want to show a chart to participants only after they have completed the study, check the option "_Only visible for participants who have finished the study_". Be aware that participants who have left the study prematurely will also be able to see this chart.

Charts have a **chart type**, and a **data type**. The chart type determines how (/in which kind of chart) the data is presented.

There are four **data types** to choose from:

#### Per day
Responses for a variable are cumulated per day, and each entry on the x-axis represents one day. The "_Value_" setting determines if the y-axis should either display the calculated mean over a day ("Mean"), all responses from a day added together ("Sum"), or a count of the number of saved responses for a day ("Count").

#### Frequency distribution
The number of different responses **over all variables in the graph** are counted. Each entry on the x-axis represents a different response value. The y-axis shows the number of responses with this value. Checking "_Count in percent_" will display the values on the y-axis as percentages. When "_Treat values on x-axis as number range_" is checked, the values represent a series of numbers starting with the lowest number from the responses and ending with the highest number from the responses.

#### Total sum
With this setting only one value **per variable** on the x-axis is created: A cumulated value over all responses. The "_Value_" setting determines if the y-axis should either display the calculated mean over a day ("Mean"), all responses from a day added together ("Sum"), or a count of the number of saved responses for a day ("Count"). This data type is probably only useful if more than one variable is used on the y-axis.

#### Comparison on x- and y-axis
The responses of the x-axis variable are shown together with the respective y-axis variable. It makes only sense to compare variables that are saved together (or in quick succession. See Note below). The scatter plot is probably the best chart type choice to display this datatype properly.    
> **Note**: When the data type "Comparing on x- and y-axis" is chosen, chart data is actually cumulated into small timeslots (default 675 seconds) to save space and performance. All responses that are saved within that timeslot are treated as one entry on the x-axis or y-axis respectively.
> 
> When the number of saved timeslots becomes too great, the server will automatically increase the size of the timeslots for that value to reduce the number of entries and also issue an error report as information.


### Conditions

A chart can display several variables (or variable sets for the data type "Comparison on x- and y-axis"). For each variable you can also add one or multiple conditions.
When saving a response, the conditions of each variable (in the response) are checked. If the outcome of the conditions is false, the data for this response will be ignored for this variable.
> **Note**: The outcome of conditions must be fulfilled **at the time, the response is recorded**. Therefore, you can only check variables for the conditions that are saved at the same time as the axis variable

## Calculate sum scores

ESMira can automatically calculate additional variables by adding (or subtracting) several other variables together. Each sum score will create a new variable in the questionnaire data file.

## Edit study source code

Usually, you will not need this option. Here, you can view and manually change the source code (JSON) of the study.

## Study settings

"**Allow participants to write messages**": Enables the message-tab for participants. If this option is disabled, ths message tab in the app is hidden, unless they received a message from the researcher. Participants will not be able to write messages to the researcher (also, they will not be able to respond to received messages).

"**Freeze study**": When this option is checked, no new data can be saved for this study (including messages). The server will respond with an error to any attempt of sending data for this study to the server. This means, that apps which try to send data to the server, will automatically try again after a couple of hours.

### Save event in events.csv

Most events that happen in the app will not be sent to the server. Events, that are enabled in these settings, will create an entry in the events.csv.
The events "joined", "questionnaire", "quit" are always be sent to the server.

## Publication, Links & QR code

After you are done setting up the study, this is the place where you make sure participants can find and join your study.

### Access keys

You can add one or more access keys that will be needed to find and join your study. If you do not add an access key, then the study will be publicly visible.

> **Note**: You can add several access keys that link to your study. The access key, a participant used to join the study, will be saved in the event.csv.

> **Note**: Different studies can share the same access keys. 

### Qr codes

You can create a QR code that can be quickly scanned by participants to join the study.
For the ESMira app, it does not matter which QR code is scanned. They all lead to the study. But you can control where the QR code leads when it is scanned by third party QR scanner apps.

### Urls to web version
These urls that are also incorporated into the QR code.
If you want to give participants the option to use the web version of ESMira, you can give them direct links to either the overview of the study or directly to a specific questionnaire.
Three different types of urls are generated:

#### Study information
> **Examples:**\
> www.example.com/1234 \
> www.example.com/accessKey \
> www.example.com/1234-accessKey

A page that shows the [study information](#study-description) and a list of all available questionnaires.
This url has three possible formats:
* `https://example.com/[STUDY ID]`: When the study does not use any access key.
* `https://example.com/[ACCESS KEY]` or `https://example.com/[STUDY ID]-[ACCESS KEY]`: The only difference between the two is that the latter will always lead to the specific study. The first will as well except when another study with the same access key exists. Then it will lead to a list of all studies with that access key.

#### App installation instructions
> **Examples:**\
> www.example.com/app-1234 \
> www.example.com/app-accessKey \
> www.example.com/app-1234-accessKey

A page with automatically generated instructions on how to install the ESMira app on Android or iOS. The [additional app installation instructions](#study-description) are shown at the beginning of the page.
This url has three possible formats:
* `https://example.com/app-[STUDY ID]`: When the study does not use any access key.
* `https://example.com/app-[ACCESS KEY]` or \
 `https://example.com/app-[STUDY ID]-[ACCESS KEY]`: The only difference between the two is that the latter will always lead to the specific study. The first will as well except when another study with the same access key exists. Then it will lead to a list of all studies with that access key.

#### Direct link to a specific questionnaire
> **Examples:**\
> www.example.com/survey-12345 \
> www.example.com/survey-12345-accessKey

A direct link to a specific questionnaire of the study. If the participant opens the questionnaire for the first time, the participant is asked to accept the informed consent (if one is given in [study information](#study-description)) and provide a user id.
This url has two possible formats:
* `https://example.com/survey-[STUDY ID]`: When the study does not use any access key.
* `https://example.com/survey-[STUDY ID]-[ACCESS KEY]`: When the study needs an access key.

> **Note**: If the web version is disabled in [Availability and runtime](#availability-and-runtime), all links will automatically lead to the "App installation instructions".

## Duplicate study & Delete study

Use these buttons if you want to copy this study (to create a second study with the same settings) or delete the study. Be aware that when you delete a study, all its data (**and backups**) will be deleted and cannot be restored!