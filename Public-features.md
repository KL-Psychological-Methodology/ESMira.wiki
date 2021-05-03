[[/images/web_home-en.png]]


## Participate in a study
This option leads to a list of all publicly available studies on the server. Hidden studies can be displayed by an access key.

Depending on if [Web](Setting-up-studies.md#availability-and-runtime) is enabled for the study, the study link will either lead to the study overview (then leading to its questionnaires), or to the app install instructions:


### Study overview
In the study overview the [study description](Setting-up-studies.md#study-description) (if existing) is displayed and below all questionnaires that are accessible in the Web version are listed. After selecting a questionnaire, the participant is asked to accept the [informed consent](Setting-up-studies.md#study-description) (if existing) and then needs to choose a user id.
If the participant uses the same device and has cookies enabled, accepting the informed consent and entering the user id only has to be done once per study.

> **Note**: You can also directly link to the study overview. See [Urls to web version](Setting-up-studies.md#study-information).


#### Questionnaires

Questionnaires in the web version are set up the same as in the smartphone apps.
But because of technical restrictions, the visual analogue scale behaves slightly different when the participant has JavaScript disabled (which is marked as "Web-NOJS" in the [app_type](Show-data-or-statistics.md#base-columns)):
The thumb will initially be positioned at position 50. Also, without Javascript it can not be detected when the item was skipped, and it will have the value 50 instead.

> **Note**: You can also directly link to a questionnaire. See [Urls to web version](Setting-up-studies.md#direct-link-to-a-specific-questionnaire).

### App install instructions
The app install instructions consist of the [additional app installations instructions](Setting-up-studies.md#study-description), the [study description](Setting-up-studies.md#study-description) and a generated step-by-step guide on how to download the app and join the study.

> **Note**: You can also directly link to the app install instructions. See [Urls to web version](Setting-up-studies.md#app-installation-instructions).



## Show statistics from studies

This option leads to a list of all publicly available studies on the server that have [public graphs](Setting-up-studies.md#create-charts). Hidden studies can be displayed by an access key.

All graphs where [Only visible for participants who have finished the study](Setting-up-studies.md#configuring-a-chart) is **not** set to true will be displayed.



## Show server statistics

The server tracks basic information over all studies on this server and displays them on this page.