CREATE USER inv_admin WITH PASSWORD 'inv25';

CREATE DATABASE inventory_db WITH
    OWNER inv_admin
    ENCODING 'UTF8'
    LC_COLLATE 'en_US.UTF-8'
    LC_CTYPE 'en_US.UTF-8'
    TEMPLATE template0;

GRANT ALL PRIVILEGES ON DATABASE inventory_db TO inv_admin;







