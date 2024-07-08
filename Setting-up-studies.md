<p align="center">
	<img src="https://raw.githubusercontent.com/KL-Psychological-Methodology/ESMira/main/about/screenshots/admin_study.png" alt="ESMira" height="300"/>
</p>
In this screen ou can view and change all settings for your study.

## Main features

* [Study description](Study-description)
* [Edit Questionnaire](Edit-Questionnaire)
* [Availability and runtime](Availability-and-runtime)
* [Edit triggers](Edit-triggers)
* [Create charts](Create-charts)
* [Calculate sum scores](Calculate-sum-scores)
* [Scripting in ESMira](Scripting-in-ESMira)
* [Languages and random groups](Languages-and-random-groups)
* [Publication, Links & QR code](Publication-Links--QR-code)
* [Reward system](Reward-system)
* [Study settings](Study-settings)

### Edit study source code

Usually, you will not need this option. Here, you can view and manually change the source code (JSON) of the study.

## Top buttons
At the top right there are two buttons that appear when you make changes to the study:
The save button (which appears when a study has unsaved changes) and a button to increase the version of the study (which appears after changes to a study have been saved):

### Saving the study
[[/images/web_part_save-en.png]]

This will save all current changes to the server and will increase the later part (after the dot) of the study version number.
> **Important:** Participants that are already part of the study **will not** receive these changes unless you increase the study version (see below).
However, participants that join the study after you saved your changes, will participate **with** the updated study.

> **Note**: This button only appears when a study has unsaved changes

### Increase the study version
[[/images/web_part_increase_version-en.png]]

This will increase the former part (before the dot) of the version number.
All participants that are already part of the study will receive an update with the newest version of the study.

> **Note**: This button only appears after changes to a study have been saved.