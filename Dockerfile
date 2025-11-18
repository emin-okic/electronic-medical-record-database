# Use the official MySQL image as a base
FROM mysql:8.0

# Set default environment variables (dev-only values, change as needed)
ENV MYSQL_ROOT_PASSWORD=rootpassword
ENV MYSQL_DATABASE=emr_db
ENV MYSQL_USER=emr_user
ENV MYSQL_PASSWORD=emr_password

# Expose MySQL port
EXPOSE 3306

# (Optional) copy any SQL files into the init directory
# Uncomment these lines if you create an