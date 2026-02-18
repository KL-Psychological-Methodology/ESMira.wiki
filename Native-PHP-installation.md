# Native PHP installation

The minimal requirements are:
- PHP 7.4 or greater ([How to install PHP](https://www.php.net/manual/en/install.php)).
- An enabled [php-zip extension](https://www.php.net/manual/en/intro.zip.php) (not enabled by default on PHP 8.2 and above).
- PHP needs write access in the file system (which it usually has).
- For an easy setup: Support for .htaccess files (You can read [this](Complete-the-setup#optional-steps-for-specific-server-setups) for a setup without .htaccess).

### Prerequisites: A domain with a TLS certificate
Your server will need a TLS certificate to be reachable through _https://_ (in contrast to _http://_), which requires a domain name. Otherwise, the smartphone apps will not be able to connect to your server.

> If ESMira is installed on a server that has been set up professionally (with a domain name), then you don't have to worry about TLS and can skip this step since it should be part of a web server setup by default.

If you are setting up the server by yourself, the easiest and widely recommended way is using a [LetsEncrypt](https://letsencrypt.org/getting-started/) certificate via [Certbot](https://certbot.eff.org/).


> [!NOTE]
> These instructions assume that you want to install ESMira in the root folder of your domain (e.g. `https://example.com/`). ESMira can also be installed in a sub folder (e.g. `https://example.com/thisIsAFolder/subSubFolder`) without any additional steps required. Just copy the files to the desired location.

### Step 1: Download ESMira

Download the zipped release of ESMira: [Direct link](https://github.com/KL-Psychological-Methodology/ESMira-web/releases/latest/download/ESMira-web.zip)


### Step 2: Unzip and transfer to your server

Unzip the ESMira-web.zip you just downloaded, and copy all its contents to the web folder of your server. (On most apache web servers this folder would be `/var/www/`).

If you copied the correct files, the web folder should have at least four folders (named _api_, _backend_, _frontend_ and _locales_) and a bunch of other files.

### Step 3: Set the correct file permissions

> [!NOTE]
> Setting the permissions is needed, so ESMira is able to create its config files and is also required so updates can be installed automatically.

Make sure that PHP has write access to all files you just copied.
On most UNIX systems (e.g. Linux or macOS) it is sufficient to just change the file owner **of all the folders and files that you just copied** to `www-data`. On Windows, this step is probably not needed.

### Almost done!
Your server has been installed. Now, you need to set up your admin account. Continue at [Complete the setup](Complete-the-setup).

You should also check [Optional steps for specific server setups](Complete-the-setup#optional-steps-for-specific-server-setups) before you finish.