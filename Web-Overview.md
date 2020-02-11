The web page serves as a configuration tool meant for the researcher to create, change and oversee studies.
Also, participants can fill out questionnaires directly on the web page by using a browser without using the ESMira smartphone app.

It is optimized for smartphone and desktop browser alike and filling out questionnaires even works in very old browsers with or without JavaScript enabled.

## For participants
Participants can use the web page for filling out questionnaires or view public statistics for studies. For filling out questionnaires even very outdated browser should work fine.
When a questionnaire was filled out over the web interface, in the data file the column _app_type_ (see [Downloaded data](Downloaded-data.md#app_type)) is set to "Web" or, when the participant had JavaScript disabled, to "Web NOJS".
Cookies are used to store the participants user id and to restore a questionnaire when it was closed prematurely. Though recommended for usability, the web page works fine without cookies.
JavaScript is mainly used for aiding the design of the web page but is not needed for filling out the questionnaire. However the Visual Analogue Scale looks and behaves slightly different when JavaScript is not enabled (see [Visual analogue scale](Study-administration.md#Visual analogue scale)).
In order to view public statistics JavaScript needs to be enabled. 




## For researchers
At the top right of the page, researchers can get access to the administration interface by pressing the "[Admin]" button.
To use the administration interface, a fairly modern browser (not older than 2009) with enabled JavaScript and Cookies is needed.
When logged in, depending on the permissions of the account, a lot of additional options for administrating and creating studies will be available.


### The navigation menu
[[/images/admin_menu.png]]

The top right "[Admin]"-Button will be changed into a "[Menu]"-button which will show additional options:


#### Studies
Shows a list of all studies on the server. Depending on the permissions of the logged in account, it is possible to change studies or create new studies.
To create a new study, an account needs to have "admin" permissions.
More information in [Study administration](Study-administration.md).

#### Reports
This option is available when an account has "admin" permissions (see [User](#User)).
Users can send error reports from inside the app. These reports can either be directed to the app developer or to the regarding server of a specific study. If error reports were directed at your study, they will be listed here.

#### User
[[/images/user.png]]

This option is only available when an account has "admin" permissions.
All user accounts that are able to login to the Website are listed here.
For each account you can set three different permissions:

##### Admin Permissions
Accounts with "admin" permissions automatically have "change" and "read" permissions for all studies on the server. They can also create new studies on the server. Additionally they are able to view, delete and add Users and change their permissions and can also view error reports.

##### Permission to change studies
These permissions can be set for individual studies. Accounts with "change" permissions are able to edit a study and delete its data. They are not able to delete the whole study or view its data.

##### Permission to read study data
These permissions can be set for individual studies. Accounts with "read" permissions can not change a study or view its settings. But they are able to view and download its data.

#### Logout
When logged in to the web interface you will not be logged out automatically. Use this option to log out.

### Saving a study

[[/images/top_navigation.png]]

#### [1] Save
This will save all current changes to the server.

#### [2] Increase version
Participants who join after changes to a study have been saved will see the newly changed study. But participants who already part of this study will not get the updated version of the study until tis version number is increased by pressing this button.