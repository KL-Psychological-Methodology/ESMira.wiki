ESMira is meant to be set up very easily and without much technical knowledge required.

In order to run the ESMira server, your server needs at least PHP 5.4 (with write access), and you need to be able to copy files onto its filesystem (for example over FTP).

These instructions assume that you want to install ESMira in the root folder of your domain (e.g. `https://example.com/`). ESMira can also be installed in a sub folder (e.g. `https://example.com/thisIsAFolder`) without any additional steps required.

###1.) Copy ESMira to you server

First, copy all files and folders from XXX to the web folder of your server. (On most apache web servers this folder would be `/var/www/vhosts/example.com/`).
In the web folder you should then have the following file structure:

> **include**\
> **parts**\
> .htaccess
> admin.php
> datasets.php
> favicon.ico
> index.php
> index_nojs.php
> save_errors.php
> save_message.php
> server_statistics.php
> statistics.php
> studies.php
> update.php





>**Important**: Make sure that there is no folder named **data**. The initialization process is only started when this folder does not exist, and it will be created automatically when the initialization is completed.

###2.) Complete the setup

Then, start your web browser and call the address of your server (e.q. `https://example.com`).

> **Note**: If you run into problems, make sure that your browser is up to date and does have JavaScript enabled.

The page should look like this:

[[/images/web_init.png]]

Follow the instructions and provide a username and password. Make sure that the password is secure because this account will be able to change or delete all studies and data on your ESMira server.

> **Important**: Please make sure to remember your admin password. There is no (easy) way to retrieve it afterwards!


Your own ESMira server should now be set up successfully!

Next, you should read more about [the admin panel](The-admin-panel.md).