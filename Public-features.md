[[/images/web_home-en.png]]

This is the starting page of the ESMira server.


## Participate in a study
This option leads to a list of all publicly available studies on the server. Hidden studies can be displayed by entering an access key.

If [web](Setting-up-studies#availability-and-runtime) is enabled, a study link will either lead to the study overview (then leading to its questionnaires), or to the app install instructions:


### Study overview
This overview will show the [study description](Setting-up-studies#study-description) (if existing) at the top and listed below are all questionnaires that are accessible in the web version. After selecting a questionnaire, the participant is asked to accept the [informed consent](Setting-up-studies#study-description) (if existing) and then needs to choose a user id.

> **Note**: The participant only has to accept the informed consent and enter the user id once. But only if the same device (with cookies enabled) is used.

> **Note**: You can also directly link to the study overview. See [Urls to web version](Setting-up-studies#study-information).


#### Questionnaires

Questionnaires in the web version are set up the same way as in the smartphone apps.
But because of technical restrictions, the visual analogue scale behaves slightly different when the participant has JavaScript disabled (in the data file this is marked as "Web-NOJS" in the [app_type](Show-data-or-statistics#base-columns)):
The thumb will initially be positioned at position 50. Also, without Javascript it can not be detected when the item was skipped, and it will have the value 50 instead.

> **Note**: You can also directly link to a questionnaire. See [Urls to web version](Setting-up-studies#direct-link-to-a-specific-questionnaire).

### App install instructions
The app install instructions consist of the [additional app installations instructions](Setting-up-studies#study-description), the [study description](Setting-up-studies#study-description) and a generated step-by-step guide on how to download the app and join the study.

> **Note**: You can also directly link to the app install instructions. See [Urls to web version](Setting-up-studies#app-installation-instructions).



## Show statistics from studies

This option leads to a list of all publicly available studies on the server which have [public graphs](Setting-up-studies#create-charts) set up. Hidden studies can be displayed by entering an access key.

Graphs which have the option [Only visible for participants who have finished the study](Setting-up-studies#configuring-a-chart) set to true will not be displayed.



## Show server statistics

The server tracks basic information over all studies on this server and displays them on this page.