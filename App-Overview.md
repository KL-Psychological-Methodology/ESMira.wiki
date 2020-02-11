The app is set up in a ways that it is not bound to a specific server.
This makes it easier for researchers because they do not need a developer account and have to maintain a separate version of ESMira.
You can find ESMira in the App store here:
* [ESMira in Google Play](https://play.google.com/store/apps/details?id=at.jodlidev.esmira)

## Data collection
All data collected by a study is stored on the phone. ESMira tries to upload new data immediately over a secured connection (HTTPS) and, if failed, retries every three hours. No data will not be removed from the phone until the study is completed or the user deletes the ESMira app.

## Joining a study
[[/images/android_join.png]]

This screen will be automatically opened when the app is started for the first time.

Participants can either enter the server url manually or can use the app to scan a QR-code that has been created by the web interface (see [QR code and urls](Study-administration.md#[7]-QR-code-and-urls)).
In order to use the inbuilt QR-scanner, ESMira needs permission to access the phones camera.


## Main screen
[[/images/android_main.png]]

The navigation at the bottom leads to (1) a list of all currently available questionnaires from joined studies, (2) statistics for joined and past studies (this button is only visible when there actually are any statistics to display).

### Questionnaires
In this screen all joined studies and their questionnaires that can be filled out at the moment are listed (depending on the study and / or group settings, date or time of day).

### Statistics
This screen can only be accessed when at least one study has statistics enabled (see [Change statistics](Study-administration.md#[8]-Change-statistics)). For each study there can be public and personal statistics. Personal statistics are only calculated with collected data on the phone and are only available inside the ESMira app.

### Settings
If a study uses timed notifications, the schedules for its notifications can be changed (if enabled, see [Schedules](Study-administration.md#Schedules)). There is also an option to manually check for updates for joined studies (ESMira automatically checks for updates every 12 hours). Manual data synchronisation can be triggered as well (this is done immediately when new data is saved and, when automatic synchronisations fails, again after 3 hours until the upload succeeds).
There is also an option to send a bug report to either the app developer or the server address of a joined study. The bug report consists of log information which are normally stored only on the phone itself. No study data is added to a bug report.

Displayed at the bottom is the randomly created user id, which is saved with every dataset.



## When notifications are not working
In most cases this is caused by specific phone models.
Some devices (mainly cheaper ones, mostly from manufactures like Huawei, Sasmung, Oppo, Xiaomi, Meizu, ...) have their own battery saving settings which will close apps without any warning making them unable to issue notifications anymore. When joining a study, ESMira checks the phone model and asks the user to add an exception for ESMira. But it is very likely that not all phone models that need additional settings have been programed into ESMira. Also, there is no way to check if the user actually changed the settings accordingly.

In other cases the user just did not notice the notification. You can check if ESMira issued a "notification" event in the event.csv (see [Downloaded data](Downloaded-data.md#event_type)) at the appropriate times.

## Permissions

**android.permission.INTERNET**:
In order to download studies and upload data ESMira needs to access the internet

**android.permission.CAMERA**: 
The camera is used to scan QR codes when joining a study.

**android.permission.VIBRATE**: 
ESMira notifications use sound and vibrations.

**android.permission.RECEIVE_BOOT_COMPLETED**: 
Timed notifications need to be rescheduled when the phone was restarted. In order to do that ESMira need to be able to determine when the phone was booted up again.

**com.huawei.permission.external_app_settings.USE_COMPONENT**: 
Huawei has its own settings for Battery savings that will close apps without any warning making them unable to issue notifications anymore. To keep notifications working, ESMira tells the user to add an exception for ESMira. This permission is needed to automatically open the respective settings.

**oppo.permission.OPPO_COMPONENT_SAFE**: 
Oppo has its own settings for Battery savings that will close apps without any warning making them unable to issue notifications anymore. To keep notifications working, ESMira tells the user to add an exception for ESMira. This permission is needed to automatically open the respective settings.
