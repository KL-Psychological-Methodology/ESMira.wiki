ESMira is meant to be set up very easily and without much technical knowledge required.
Additionally, there are very little requirements and ESMira should work on most servers out of the box.

Its minimal requirements are:
- PHP 7.0 or greater.
- PHP needs write access in the file system (which it usually has).
- For an easy setup: Support for .htaccess files (See below for a setup without .htaccess).


> **Note**: These instructions assume that you want to install ESMira in the root folder of your domain (e.g. `https://example.com/`). ESMira can also be installed in a sub folder (e.g. `https://example.com/thisIsAFolder/subSubFolder`) without any additional steps required. Just copy the files to the desired location.

### Step 1: Download ESMira
Download the zipped release of ESMira: [Direct link](https://github.com/KL-Psychological-Methodology/ESMira-web/releases/download/latest/ESMira-web.zip)

### Step 2: Unzip and transfer to your server

Unzip the ESMira-web.zip you just downloaded, and copy all its contents to the web folder of your server. (On most apache web servers this folder would be `/var/www/`).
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

## Additional steps for servers without htaccess or mod_replace (apache)
When setting up ESMira you will be warned if .htaccess (and mod_replace) are disabled. If you do not get a warning on the initialization page, you can ignore this step.

> **Important**: Without .htaccess support (or alternatives) you need to make sure that the "esmira_data" directory is at a location that can **not** be accessed from the internet or all your study data will be easily accessible to everybody!

In general, ESMira does not need .htaccess support to function (you just need to make sure the folder "esmira_data" is not accessible from the internet), but [short links to studies](Setting-up-studies#urls-to-web-version) will not work without it or require additional steps depending on your server:

### Apache
#### Enable htaccess support
In order to enable .htaccess support, you need to change `/etc/apache2/sites-available/default` (depending on your setup, you might have to change the vhost file that is responsible for ESMira).

Locate the section labeled `<Directory /var/www>` (`/var/www` might be different depending on your server setup). Add a new line somewhere between the `<Directory>` tags with the content:
```
AllowOverride All
```

Then restart your server by running in the console (you need to run this command with root privileges):
```
systemctl apache2 restart
```

#### Enable mod_rewrite
(needed to make [short links to studies](Setting-up-studies#urls-to-web-version) work)

Run the following command in your console (you need to run this command with root privileges):
```
a2enmod rewrite
```

Then restart apache2 by running (with root privileges):
```
service apache2 restart
```

### nginx
> (this section has not been tested and probably can be improved - we would be happy to receive feedback :) ).

In your vhost configuration in `/etc/nginx/sites-available/000-default` (depending on your setup, you might have to change the vhost file that is responsible for ESMira) add the following lines in the `server {` section:


```
# to a study
location / {
	# www.example.com/1234
	if ($request_uri ~ "\d$"){
		rewrite ^/(\d+)$ /index.php?id=$1 break;
	}
	
	# www.example.com/KEY
	rewrite ^/([a-zA-Z][a-zA-Z0-9]+)$ /index.php?key=$1 break;
	
	# www.example.com/1234-KEY
	rewrite ^/(\d+)-([a-zA-Z][a-zA-Z0-9]+)$ /index.php?id=$1&key=$2 break;
}

#to app instructions
location /app {
	# www.example.com/app-1234
	rewrite ^/app-(\d+)$ /index.php?id=$1&app_install break;
	
	# www.example.com/app-KEY
	rewrite ^/app-([a-zA-Z][a-zA-Z0-9]+)$ /index.php?key=$1&app_install break;
	
	# www.example.com/app-1234-KEY
	rewrite ^/app-(\d+)-([a-zA-Z][a-zA-Z0-9]+)$ /index.php?id=$1&key=$2&app_install break;
}

# to questionnaire
location /survey {
	# www.example.com/survey-12345
	rewrite ^/survey-(\d+)$ /index.php?qid=$1 break;
	
	# www.example.com/survey-12345-KEY
	rewrite ^/survey-(\d+)-([a-zA-Z][a-zA-Z0-9]+)$ /index.php?qid=$1&key=$2 break;
}

# Fallback in case we ever want to replace the php backend:
location /api {
	rewrite ^/api/([^.]+)$ /api/$1.php break;
}

# Deny access to backend files and esmira_data
location ~ /(backend|esmira_data) {
	deny all;
	return 404;
}
```

### lighthttp
(this section has not been added yet since we do not have any experience with lighthttp - we would be happy to receive help :) ).