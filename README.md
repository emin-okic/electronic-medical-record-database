# MySQL Docker Database Setup

This project provides a simple MySQL 8 database environment using Docker, Dockerfile, and docker-compose. It is designed for local development and testing, such as building an EMR or healthcare data model using MySQL Workbench.

# Requirements

You need Docker and Docker Compose installed. MySQL Workbench is optional but recommended for connecting to the database visually.

# Project Structure

The Dockerfile defines the base MySQL image and environment variables. The docker-compose.yml file manages container setup, ports, and mounted volumes. An init-db folder may be included to store SQL scripts that automatically run when the database is first created.

# Building the Image

From the project directory, run the following command to build the MySQL image.

docker compose build

This will create the MySQL image using the included Dockerfile.

# Starting the Database

After the image is built, start the container in detached mode.

docker compose up -d

Once running, you can confirm that the database container is active.

docker ps

The MySQL service will now be available on localhost port 3306.

# Connecting with MySQL Workbench

To connect using MySQL Workbench, use the following settings:

Hostname: 127.0.0.1
Port: 3306
Username: emr_user
Password: emr_pass
Default schema: emr

You can also log in as root using the password defined in the Dockerfile or docker-compose.yml.

# Initialization Scripts

Any .sql files placed inside the init-db directory will automatically run the first time the database initializes. This is useful for creating tables, loading seed data, or defining an initial schema.

# Stopping the Database

To stop the running MySQL container, run:

docker compose down

If you want to remove all stored database files and start fresh, run:

docker compose down -v

# Summary

This setup provides a fully containerized MySQL development environment that can be launched with a few terminal commands. It is ideal for experimenting with database schemas, building EMR data models, or running local development without installing MySQL directly on your system.