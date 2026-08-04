# Translations
If you want to help us fine-tune our translations, you can do that at [https://translate.jodli.dev/projects/esmira/](https://translate.jodli.dev/projects/esmira/).
If you want to translate ESMira into a new language, you are very welcome to. Please contact us via the [discussion forum](https://github.com/KL-Psychological-Methodology/ESMira/discussions), and we will unlock your language right away!

# Plugins
For specialised features, you can create your own [plugin for ESMira](ESMira-plugins#create-a-plugin).

# Developing ESMira

The ESMira project is split into two different parts:
Its smartphone apps (Android and iOS) and the server.


## Smartphone apps

The smartphone apps can be divided into three parts:
* The native Android app, written in Kotlin, which mainly comprises the UI.
* The native iOS app, written in SwiftUI, which mainly comprises the UI.
* A sharedCode library created with Kotlin Multiplatform Mobile (<https://kotlinlang.org/lp/mobile/>) that is included in both the Android and iOS app and contains the main codebase.

### Prerequisites

* _Android Studio_, for developing the Android app and compiling the sharedCode library for Android and iOS.
* _Kotlin Multiplatform Mobile Plugin_ for Android Studio (only for the iOS app).
* _Xcode_ for developing the iOS app.

> **Note**: Apple made sure that it is extremely difficult to develop iOS apps on any other operating system than a Mac. If you use Windows or Linux, you will only be able to test the Android app and sharedCode but not the iOS app.


### Getting started

1. Download and install Android Studio from <https://developer.android.com/studio>
  (you also need it if you only want to test the iOS app).
  
2. **(Only needed for iOS)** Start Android Studio. On the welcome screen select _Configure_>_Plugins_. Then select the _Marketplace_ tab, type "Kotlin Multiplatform Mobile" into the search field and install the plugin.

3. **(Only needed for iOS)** Install Xcode from the App store of your Mac.
   
4. Clone the project from <https://github.com/KL-Psychological-Methodology/ESMira-apps>
   
5. For Android: Open the project located in _ESMira-apps/androidApp_.
   
6. For iOS: Open the project located in _ESMira-apps/iosApp_.

### Structure

In the ESMira-apps folder there are three subfolders:

* **androidApp**: This is the Android app. Open this folder with Android Studio. It mainly includes code for the UI.
* **iosApp**: This is the iOS app. Open this folder with Xcode. It mainly includes code for the UI.
* **sharedCode**: This is a shared library which is used in both the Android and iOS app. Most logic and the heavy lifting are done by this library.


### Making changes to the _sharedCode_ library
If you are not doing purely decorative changes, you will most likely have to make changes to the _sharedCode_ which is used by both Android and iOS.
The sharedCode library is compiled via Gradle and included in the Android project, which means it is easiest if you open the Android app with Android Studio.

The _sharedCode_ has three submodules:
* **commonMain**: This is where most of the magic happens. You also find a file called _common.kt_. Some functions or classes are used in commonMain but need to be implemented differently on iOS and Android. These are marked with an _expect_ modifier. Their actual implementation can be found in androidMain and iosMain ([more information](https://kotlinlang.org/docs/mpp-connect-to-apis.html)).
* **androidMain**: The _actual_ implementation of expect functions / classes for Android ([more information](https://kotlinlang.org/docs/mpp-connect-to-apis.html)).
* **iosMain**: The _actual_ implementation of expect functions / classes for iOS ([more information](https://kotlinlang.org/docs/mpp-connect-to-apis.html)).

> **Note**: Android Studio has problems showing all modules of multiplatform projects correctly. The folder "androidMain" is not listed for the module "sharedCode" in the "Android" view of the left pane. Use the "Project" view instead.


## The server

The server consists of:
* A **frontend**, written in TypeScript which is generated into JavaScript by (webpack [https://webpack.js.org/]) a npm plugin.
* A **backend** written in PHP.
  
ESMira does not use an external database. All data is saved into a folder called _esmira_data_ and can be found in the _dist_ folder.


<details>
<summary>TLDR (only shell commands)</summary>

Get server files:
```shell
git clone https://github.com/KL-Psychological-Methodology/ESMira-web
cd ESMira-web
mkdir esmira
wget https://github.com/KL-Psychological-Methodology/ESMira/wiki/files/docker-compose-dev.yml esmira/docker-compose-dev.yml
wget https://github.com/KL-Psychological-Methodology/ESMira/wiki/files/docker-entrypoint-dev.sh esmira/docker-entrypoint-dev.sh
mkdir dist
```
> **Note**: If you are using Windows: `wget` has a slightly different syntax: Instead of `wget [url] [target]` you need to run `wget [url] -OutFile [target]`.

Run the server:
```shell
docker compose -f ./esmira/docker-compose-dev.yml up -d
npm install
npm run dev
```
</details>


### Prerequisites

* Node.js, which comes with npm and is used to build the project.
* A webserver with PHP:
  * (easiest) Either an Apache web server via [Docker](https://www.docker.com/products/docker-desktop/)
  * or any web server with PHP (e.g. [XAMPP](https://www.apachefriends.org/de/index.html) on Windows).

### Getting started

1. Download and install Node.js from <https://nodejs.org/en/>.
2. Clone the project from <https://github.com/KL-Psychological-Methodology/ESMira-web> to a folder called ESMira-web (or anything you want):
   `git clone https://github.com/KL-Psychological-Methodology/ESMira-web`

### Create the docker compose file for the web server:
_(Skip this step if you are using your own web server)_

1. In the git directory (ESMira-web) create a subfolder called `esmira`.
2. In the git directory (ESMira-web) create a subfolder called `dist` (the Dockerfile expects this folder to exist - which it will not until `npm run dev` is executed. So we just create it manually for now).
3. Download [`docker-compose-dev.yml`](files/docker-compose-dev.yml) and save it to `esmira/docker-compose-dev.yml`.
4. Download [`docker-entrypoint-dev.sh`](files/docker-entrypoint-dev.sh) and save it to `esmira/docker-entrypoint-dev.sh`.


> **Note**: The docker compose file is very similar to the official one, except that it builds via the local Dockerfile instead of using a prebuilt image and also uses the local dist folder for its web folder to make sure the ESMira files can be changed on the fly.

### Run the web server:
_(Skip this step if you are using your own web server)_

Open a terminal, cd to your git directory (ESMira-web) and run: `docker compose -f ./esmira/docker-compose-dev.yml up -d`
> **Note**: Make sure the Docker service has been started on your system. Otherwise, you will get an error `error during connect`

### Build and run ESMira
1. To download all necessary dependencies open a terminal, cd to your git directory (ESMira-web) and run `npm install`. This might take a while, depending on your internet connection (you will have to run this command again when project dependencies change).

2. When it is done, run `npm run dev`. This will build everything into the _dist_ folder. The process will keep running and will automatically rebuild the project as soon as something changes in the _src_ folder.

> **Note**: If you want to build for production, run `npm run prod` instead.

3. In your browser, test your ESMira instance by entering the url `http://localhost/` (the url might be different depending on your server setup).


### Structure

The ESMira-web folder has the following subfolders:

* **build_configs**: All configurations for the build process are in there.
* **dist**: This is where the web application will be built to. Do not make changes in here as they will be automatically overwritten.
* **src**: The actual source files. The files in here will be built by running `npm run dev`. Changes have to be done in this folder.



# Good to know

## Developer mode
You can enable the developer mode in the ESMira app to get access to some additional features. To enable it, tap the gear icon at the top right of the starting screen. Then select "About ESMira". On the following screen, tap the ESMira icon 10 times until a dialog shows up that asks for a password. There, you enter "Jaynestown" and press OK.

To disable developer mode, press the ESMira icon 10 times again.

This will change the transmitted [app_type](Data-and-statistics#base-columns) to XXX_dev (or, if disabled again, XXX_wasDev).