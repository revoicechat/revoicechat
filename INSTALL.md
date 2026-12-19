# Install services manually

## Core server

[How to install the core server](./core-server/INSTALL.md)

## Web client and Media server

All the following instruction and exemple assume you cloned this repository in `/srv`

### Install Apache2 and PHP
```sh
sudo apt-get install apache2-utils apache2 php libapache2-mod-php php-json php-zip php-curl php-gd -y
```

```sh
sudo systemctl enable apache2
```

```sh
sudo a2enmod headers
```

```sh
sudo a2enmod rewrite
```

### Create new VirtualHost
```sh
sudo cp ./revoicechat.conf.exemple /etc/apache2/sites-available/revoicechat.conf
```

**Cache-Control** can be set to **max-age=86400, must-revalidate**

Make sure **/var/log/revoicechat/** exist and apache2 can write to it

Enable **VirtualHost**
```sh
sudo a2ensite revoicechat.conf
```
```sh
sudo systemctl reload apache2
```

### Copy PHP config

```sh
cp ./media-server/settings.ini.exemple ./media-server/settings.ini
```

## Troubleshooting

If you get apache2 default page, you need to disable the default config

```sh
sudo a2dissite 000-default.conf
```
```sh
sudo systemctl reload apache2
```

# Reverse proxy

## Nginx Proxy Manager

If you use [Nginx Proxy Manager](https://nginxproxymanager.com/), follow [those instructions](nginx/NPM.md)

## Nginx manually with certbot

### Install Nginx
```sh
sudo apt install nginx
```
```sh
sudo cp ./nginx/nginx.conf /etc/nginx/sites-available/default
```
```sh
sudo systemctl restart nginx
```

### Install certbot and create HTTPS certificate
```sh
sudo apt install python3 python3-dev python3-venv libaugeas-dev gcc
```
```sh
sudo python3 -m venv /opt/certbot/
```
```sh
sudo /opt/certbot/bin/pip install --upgrade pip
```
```sh
sudo /opt/certbot/bin/pip install certbot certbot-nginx
```
```sh
sudo ln -s /opt/certbot/bin/certbot /usr/local/bin/certbot
```
```sh
sudo certbot --nginx
```

# Firewall

You should use a firewall on your host.
On most Linux distribution, there is UFW.

```sh
sudo apt install ufw;
```
```sh
sudo ufw allow ssh https
```
```sh
sudo ufw enable
```
