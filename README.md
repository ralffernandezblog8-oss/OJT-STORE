# MySQL Docker

Basic Docker Compose setup for running a local MySQL database.

## Requirements

- Docker
- Docker Compose

## Setup

Copy the example environment file if you want to customize credentials or ports:

```sh
cp .env.example .env
```

Start MySQL:

```sh
docker compose up -d
```

Check status:

```sh
docker compose ps
```

Connect from your host machine:

```sh
mysql -h 127.0.0.1 -P 3307 -u app_user -p app_db
```

Default password:

```text
app_password
```

Connect as root:

```sh
mysql -h 127.0.0.1 -P 3307 -u root -p
```

Default root password:

```text
rootpassword
```

## Windows MySQL Client

You do not need to install MySQL Server on Windows. The server runs inside Docker.

If you want a local Windows command-line client, install **MySQL Shell** from the official MySQL downloads page:

```text
https://dev.mysql.com/downloads/shell/
```

Download the Windows MSI installer, run it, and make sure `mysqlsh.exe` is available in PowerShell or Command Prompt.

Connect with MySQL Shell:

```powershell
mysqlsh --sql app_user@127.0.0.1:3307/app_db
```

Default password:

```text
app_password
```

If you specifically want the classic `mysql.exe` command, install it through the official MySQL Installer for Windows:

```text
https://dev.mysql.com/downloads/installer/
```

During setup, choose a client/tooling install instead of running another local MySQL server. The Docker container is already the database server for this repo.

You can also skip a Windows client install completely and connect through the running Docker container:

```powershell
docker exec -it local-mysql mysql -u app_user -p app_db
```

## Initialization

SQL files in `init/` are mounted into `/docker-entrypoint-initdb.d` and run only when the MySQL data volume is first created.

If you change files in `init/` and want them to run again, remove the volume:

```sh
docker compose down -v
docker compose up -d
```

## Stop

```sh
docker compose down
```

To remove the database data too:

```sh
docker compose down -v
```
