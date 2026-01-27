## Installation through Docker

> [!NOTE]
> Internally, the docker container is an Apache server that runs PHP and has the already downloaded the according ESMira files.

In case Docker is not already installed on your system, follow these instructions:
https://docs.docker.com/engine/install/

Create a new directory and move there:
```shell
mkdir ./esmira
cd ./esmira
```

Download the docker compose file:
```shell
wget https://raw.githubusercontent.com/KL-Psychological-Methodology/ESMira-web/refs/heads/main/docker-compose.yml
```

If you want to use ESMira on an ARM based machine (e.g., a Raspberry Pi or other single board computer), you need to edit the compose file accordingly and change `platform: linux/amd64` to `platform: linux/arm64`.

Run the container:
```shell
docker compose up -d
```

### Almost done!
Your server has been installed. Now, you need to set up your admin account. Continue at [Complete the setup](Complete-the-setup).