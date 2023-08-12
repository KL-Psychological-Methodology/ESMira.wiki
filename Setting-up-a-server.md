ESMira is meant to be set up very easily and without much technical knowledge required.
Additionally, there are very little requirements and ESMira should work on most servers out of the box.

Its minimal requirements are:
- PHP 7.4 or greater.
- PHP needs write access in the file system (which it usually has).
- For an easy setup: Support for .htaccess files (See [below](#Optional-steps-for-specific-server-setups) for a setup without .htaccess).


> **Note**: These instructions assume that you want to install ESMira in the root folder of your domain (e.g. `https://example.com/`). ESMira can also be installed in a sub folder (e.g. `https://example.com/thisIsAFolder/subSubFolder`) without any additional steps required. Just copy the files to the desired location.

### Step 1: Download ESMira
Download the zipped release of ESMira: [Direct link](https://github.com/KL-Psychological-Methodology/ESMira-web/releases/latest/download/ESMira-web.zip)


### Step 2: Unzip and transfer to your server

Unzip the ESMira-web.zip you just downloaded, and copy all its contents to the web folder of your server. (On most apache web servers this folder would be `/var/www/`).
Make sure that PHP has write access to all files you just copied (if not, ESMira will not be able to automatically install updates). On most systems it is sufficient to just change the file owner to `www-data`.
If you copied the correct files, the web folder should have at least four folders (named _api_, _backend_, _frontend_ and _locales_) and a bunch of other files.


### Step 3: Complete the setup

Then, start your web browser and open the admin interface (e.g. `https://example.com?admin`).
The page should look like this:

<p align="center">
	<img src="https://raw.githubusercontent.com/KL-Psychological-Methodology/ESMira/main/about/screenshots/setup.png" alt="ESMira" height="300"/>
</p>


> **Note**: In order to use the admin interface, make sure that your browser is up-to-date and has JavaScript enabled. You should also have Cookies enabled or auto log in will not work.

Follow the instructions and provide a data path, username and password. Make sure that the password is secure because this account will be able to view, change and delete all studies and data on your ESMira server!

> **Important**: Make sure to remember your admin password. There is no (easy) way to retrieve it afterwards!


Your own ESMira server should now be set up successfully!

If you run into any problems, have a look at [Common problems](#common-problems). If that does not help, the [discussion forum](https://github.com/KL-Psychological-Methodology/ESMira/discussions) can help you.
Next, you should read [Conditions for using ESMira](Conditions-for-using-ESMira) and [The admin interface](The-admin-interface).

## Optional steps for specific server setups
The following instructions are only necessary if you get warned on the initialization page that your server does not support URL rewrite (notably _.htaccess_ files and / or the mod_replace feature of apache server).

### Why do I need this?
Most features of ESMira will work without URL rewrite except for two things:
* Making sure that the data folder is not accessible from the internet
> **Important**: Without .htaccess support (or alternatives) you need to make sure that the "esmira_data" directory is at a location that can **not** be accessed from the internet or all your study data will be easily accessible to everybody!
* Short study urls as listed in [Urls to web version](Publication-Links--QR-code#urls-to-web-version)

Enabling URL rewrite is different on different server architectures. Please follow the instructions according to your server:

### Apache server
#### Enable htaccess support
In order to enable .htaccess support, you need to change `/etc/apache2/sites-available/default` (depending on your setup, you might have to change the vhost file that is responsible for ESMira).

Locate the section labeled `<Directory /var/www>` (`/var/www` might be different depending on your server setup). Add a new line somewhere between the `<Directory>` tags with the content:
```
AllowOverride All
```

Then restart apache2 by running in the console (you need to run this command with root privileges):
```
service apache2 restart
```

#### Enable mod_rewrite
(needed to make [short links to studies](Publication-Links--QR-code#urls-to-web-version) work)

Run the following command in your console (you need to run this command with root privileges):
```
a2enmod rewrite
```

Then restart apache2 by running (with root privileges):
```
service apache2 restart
```

### nginx server
> (this section has only partly been tested and probably can be improved - we would be happy to receive feedback :) ).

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


location /api {
	# Needed for uploading big files (i.e. photo or voice_input item):
	client_max_body_size 0;
    
	# Fallback in case we ever want to replace the php backend:
	rewrite ^/api/([^.]+)$ /api/$1.php break;
}

# Deny access to backend files and esmira_data
location ~ /(backend|esmira_data) {
	deny all;
	return 404;
}
```

### Any other server
Please open an [issue](https://github.com/KL-Psychological-Methodology/ESMira/issues), and we will try to figure it out together. If you were able to set up ESMira without or help please provide us with your settings, so we can add them to the wiki! :)


## Common problems

### Using a Self signed certificate
Unfortunately Android apps are not able to connect to servers using a self signed certificate. If you want participants using Android smartphones be able to participate in your study, we recommend using <https://letsencrypt.org/> instead.