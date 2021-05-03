The app is not bound to a specific server.
This makes it easier for researchers because they do not need a developer account and have to maintain a separate version of ESMira.
You can find ESMira in the App store here:
* [ESMira in Google Play](https://play.google.com/store/apps/details?id=at.jodlidev.esmira)
* [ESMira in the Apple Store](https://apps.apple.com/gb/app/esmira/id1538774594)


## Joining a study
[[/images/android_qr-en.png]]

When opening ESMira for the first time, a welcome screen will guide the user through the process of finding their study. Later on, they can join other studies by selecting "join a study" at the bottom left in the "questionnaires" tab.

Participants can either can a QR-code that has been created over the web interface (see [Publication, Links & QR code](Setting-up-studies.md#publication-links--qr-code)) or provide the study details manually. When not using a QR code, a server can be selected from a list or typed in manually (by selecting "Enter manually").

## Main screen
[[/images/android_main-en.png]]

The bar at the bottom navigates to the main features of the app. Depending on which feature is used in the joined studies, some icons in the navigation bar may be hidden.

### Questionnaires
In this screen, all questionnaires, that can be filled out at the moment, are listed.

### Statistics
For each study public and personal statistics are available (if defined). Personal statistics are only calculated with collected data on the phone and are only available inside the ESMira app.
This screen is only visible, when at least one study has statistics enabled (see [Change statistics](Setting-up-studies.md#create-charts)).

### Messages
Here, users can send messages to the researcher (if enabled) and view messages that were sent to them. 
This screen is only visible, when participants are allows writing messages (see [Study settings](Setting-up-studies.md#study-settings)) or when a message was sent to the user.

### Settings
In the settings, users can change the schedules of timed actions (if enabled see [Schedules](Setting-up-studies.md#schedules)). If there are no schedules that can be changed, this option is grayed out.
The options "Update studies" and "Sync now" are mainly for debugging because studies are automatically synced and updated when the app is started. 
The bug report consists of log information which are normally stored only on the phone itself and will only be sent to the developer of ESMira. No study data is added to a bug report.

Displayed at the bottom is the randomly created user id, which is saved with every dataset.

## Differences between Android and iOS

Most of the crucial code is shared between the Android and iOS app but there are some notable differences:

### Timed actions
All timed actions (either [events](Setting-up-studies.md#events) with a timeout or [schedules](Setting-up-studies.md#schedules) are very limited in iOS which leads to some restrictions:

#### Time of execution
In Android, notifications and other actions can be executed at specific times.
In iOS, only notifications are scheduled at the correct time. Other actions (e.g. sending a message to the user) are executed only after the user opens the ESMira app or taps the notification. Because of this limitation, the iOS app has an additional [actions_executed](Setting-up-studies.md#events) event which marks when the user has reacted to the notification. Additionally, the [events](Setting-up-studies.md#events) "invitation", "message" or "reminder" are not created in iOS.

#### Number of scheduled actions
Only a limited amount of actions can be appointed in iOS. Because of this restriction, only schedules for the next 4 days are appointed (if the times between schedules is longer than 4 days, only the next date is appointed). Everytime the user opens ESMira, the next days are refreshed and new actions are appointed if needed. Because of that, schedules will eventually stop being appointed if the user has not used ESMira.

### Background behavior
In theory, the background behavior of ESMira is very similar in iOS and Android. In practice, iOS tends to limit background services quite quickly which means that updating and syncing studies will only happen reliably when the user starts the app.

### Notification timeout
In iOS, it is not possible to remove notifications via app after they have been created.  

## Data collection
All data collected by a study is stored on the phone. ESMira tries to upload new data immediately over a secured connection (HTTPS) and, if failed, retries every 3 hours. No data will not be removed from the phone until the study is completed, or the user deletes the ESMira app.

## Background Behaviour
ESMira checks for messages, updates and uploads unsynced datasets every time the app is started.
Additionally:
- Messages and study updates are checked in the background every 12 hours.
- After a questionnaire was filled out, its dataset is immediately uploaded to the study server. If the upload failed (e.g. because the phone has no access to the internet, or the server gives an error), ESMira will try again in the background after 3 hours (this will be repeated until the upload succeeds). Additionally, failed uploads will be synced whenever ESMira is started.
- **for iOS**: every 12 hours the app tries to update the number of appointed schedules (which are only appointed for the next 4 days, see [Number of scheduled actions](#number-of-scheduled-actions))

> **Note**: The actual times of background processes can vary greatly, depending on model, manufacturer and battery saving settings of the phone. Some vendors even disallow background processes in general, and others use a "smart decision system" (e.g. iOS) that only allows background processes when the app was "recently" used and is opened "often enough" (this is decided by internal algorithms that are not known by the public).


## When notifications are not working
In most cases this is caused by specific phone models.
Some devices (e.g. Huawei, Samsung, Oppo, Xiaomi, Meizu, ...) have their own battery saving settings which will close apps without any warning making them unable to issue notifications anymore. When joining a study, ESMira checks the phone model and asks the user to add an exception for ESMira. But it is very likely that not all phone models that need additional settings have been programed into ESMira. Also, there is no way to check if the user actually changed the settings accordingly.
You can find more information at [https://dontkillmyapp.com/](https://dontkillmyapp.com/)

## Permissions

**Internet**:
In order to download studies and upload data, ESMira needs to access the internet

**Camera**: 
The camera is used to scan QR codes when joining a study.

**Vibrate**: 
ESMira notifications use sound and vibrations.


### Android specific settings

**android.permission.RECEIVE_BOOT_COMPLETED**: 
Timed notifications need to be rescheduled when the phone was restarted. In order to do that ESMira need to be able to determine when the phone was booted up again.

**com.huawei.permission.external_app_settings.USE_COMPONENT**: 
Huawei has its own settings for Battery savings that will close apps without any warning making them unable to issue notifications anymore. To keep notifications working, ESMira tells the user to add an exception for ESMira. This permission is needed to automatically open the respective settings.

**oppo.permission.OPPO_COMPONENT_SAFE**: 
Oppo has its own settings for Battery savings that will close apps without any warning making them unable to issue notifications anymore. To keep notifications working, ESMira tells the user to add an exception for ESMira. This permission is needed to automatically open the respective settings.

### iOS specific settings

TODO: XXX