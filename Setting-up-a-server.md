ESMira is meant to be set up very quickly and without much technical knowledge required.

In order to run the ESMira server, you need a server with at least PHP 5.4 and need to be able to copy files onto its filesystem (for example over FTP ).

First, copy all files and folders from XXX to the location you want to run your ESMira server.
You should have the following file structure:

**include**\
**parts**\
.htaccess\
admin.php\
datasets.php\
favicon.ico\
index.php\
index_nojs.php\
save_errors.php\
statistics.php\
studies.php\
update.php




**Important**: Make sure that there is no folder named _"data"_. The initialization process is only started when this folder does not exist and it will be created automatically when the initialization is completed.

Then, start your web browser and call the address of your server. Make sure that your browser has JavaScript enabled.
The page should look like this:

[[/images/init_esmira.png]]

Then provide your username and password. Make sure that the password is secure because this account will be able to change or delete all studies and data on your ESMira server.

**Important**: Please make sure to remember your admin password. There is no (easy) way to retrieve it afterwards.


Your own ESMira server should be set up successfully!

Next you should read [Web Overview](Web-Overview.md) and [Study administration](Study-administration.md).