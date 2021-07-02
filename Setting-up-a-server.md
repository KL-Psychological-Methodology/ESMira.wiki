ESMira is meant to be set up very easily and without much technical knowledge required.

In order to run the ESMira server, your server needs at least PHP 5.4 (with write access), and you need to be able to copy files onto its filesystem (for example over FTP).

> These instructions assume that you want to install ESMira in the root folder of your domain (e.g. `https://example.com/`). ESMira can also be installed in a sub folder (e.g. `https://example.com/thisIsAFolder`) without any additional steps required.

### Step 1: Download ESMira
Download the zipped release of ESMira [Direct link](https://github.com/KL-Psychological-Methodology/ESMira-web/releases/download/latest/ESMira-web.zip)

### Step 2: Unzip and transfer to your server

Unzip the ESMira-web.zip you just downloaded, and copy all its contents to the web folder of your server. (On most apache web servers this folder would be `/var/www/vhosts/EXAMPLE.COM/`).
If you copied the correct files, the web folder should have two folders (named _parts_ and _php_) and a bunch of other files.


> Make sure that there is no folder named **data** in the web folder yet. The initialization process is only started when this folder does not exist, and it will be created automatically when the initialization is completed.

### Step 3: Complete the setup

Then, start your web browser and call the address of your server (e.g. `https://example.com`).
The page should look like this:

[[/images/web_init-en.png]]


> **Note**: Make sure that your browser is up to date and has JavaScript enabled. You should also have Cookies enabled or auto log in will not work.

Follow the instructions and provide a server name, username and password. Make sure that the password is secure because this account will be able to view, change and delete all studies and data on your ESMira server!

> **Important**: Make sure to remember your admin password. There is no (easy) way to retrieve it afterwards!


Your own ESMira server should now be set up successfully!

Next, you should read [Conditions for using ESMira](Conditions-for-using-ESMira) and [The admin interface](The-admin-interface).