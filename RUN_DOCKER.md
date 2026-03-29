# RUN_DOCKER.md

This document explains how to run the News Spring Boot application using Docker and Docker Compose.

## Prerequisites

- Docker (latest version recommended)
- Docker Compose (included with Docker Desktop)

## Quick Start

Run the application and MySQL database with a single command:

```bash
docker-compose up
```

The application will be available at: **http://localhost:8080**

### Run in Background (Detached Mode)

```bash
docker-compose up -d
```

### Stop the Application

```bash
docker-compose down
```

To also remove the database volume and all persisted data:

```bash
docker-compose down -v
```

## Services

### news-app

The Spring Boot application running on port **8080**.

**Environment Variables:**
- `DB_URL` - JDBC connection string (default: `jdbc:mysql://news-db:3306/news_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true`)
- `DB_USER` - Database username (default: `root`)
- `DB_PASSWORD` - Database password (default: `password`)
- `DDL_AUTO` - Hibernate DDL mode (default: `update`)
- `SHOW_SQL` - Whether to log SQL queries (default: `false`)

**Build:**
- The Docker image is built from the `Dockerfile` in the project root
- Image name: `news-app`

### news-db

MySQL 8.0 database running on port **3306**.

**Environment Variables:**
- `MYSQL_ROOT_PASSWORD` - Root password (default: `password`)
- `MYSQL_DATABASE` - Database name (default: `news_db`)

**Persistence:**
- Database data is stored in Docker volume `mysql-data`
- Volume survives container restarts and recreations
- Use `docker-compose down -v` to delete the volume and all data

**Healthcheck:**
- Container waits for MySQL to become healthy before starting the app
- Uses `mysqladmin ping` to check status

## Database Credentials

| Property | Default Value |
|----------|---------------|
| Host | `news-db` (Docker network) or `localhost` (if running standalone) |
| Port | `3306` |
| Database | `news_db` |
| Username | `root` |
| Password | `password` |

You can override these by modifying `docker-compose.yml` before starting.

## Viewing Logs

View logs for all services:

```bash
docker-compose logs
```

Follow logs in real-time:

```bash
docker-compose logs -f
```

View logs for a specific service:

```bash
docker-compose logs news-app
docker-compose logs news-db
```

## Rebuilding the Docker Image

After making changes to the application code:

```bash
docker-compose down
docker-compose build --no-cache
docker-compose up
```

Or simply:

```bash
docker-compose up -d --build
```

## Running Tests in Docker

Run all tests inside the Docker container:

```bash
docker-compose run --rm news-app ./mvnw test
```

Run a single test:

```bash
docker-compose run --rm news-app ./mvnw test -Dtest=NewsApplicationTests
```

## Accessing the Database

Connect to the MySQL database from your host machine:

```bash
mysql -h localhost -P 3306 -u root -p
# Password: password
```

Connect from within the Docker network (from another container or `docker-compose exec`):

```bash
docker-compose exec news-db mysql -u root -p
```

## Database Initialization

On first startup, Spring Boot automatically executes:

1. **schema.sql** - Creates the `user` table with columns: `id` (primary key), `name` (unique), `password`
2. **data.sql** - Inserts a default admin user: username=`admin`, password=`admin`

These scripts are idempotent and will not cause errors on subsequent restarts.

## Accessing the Application

Once running, access the application at:

- **http://localhost:8080** - Main application (currently returns 404 as no endpoints exist yet)

## Common Troubleshooting

### Port Already in Use

If port 8080 or 3306 is already in use, modify the port mappings in `docker-compose.yml`:

```yaml
ports:
  - "8081:8080"  # Change 8080 to any available port
```

### Database Connection Issues

- Ensure the MySQL container is healthy before the app tries to connect. Check with: `docker-compose ps`
- If the app fails to connect, wait a few seconds and check logs: `docker-compose logs -f news-db`
- Verify credentials in `docker-compose.yml` match those expected by the app

### Out of Memory

If the Docker build fails due to memory constraints, increase Docker's memory allocation in Docker Desktop settings.

## Stopping and Cleaning Up

Stop services but keep data (volume remains):

```bash
docker-compose down
```

Stop services and remove all data (volume destroyed):

```bash
docker-compose down -v
```

Remove the built Docker image:

```bash
docker-compose down
docker image rm news-app
```

## Next Steps

After the database is running, you can:

1. Create JPA entity classes in `src/main/java/com/world/news/`
2. Create repository interfaces extending `JpaRepository`
3. Create REST controllers with `@RestController`
4. Build and redeploy with `docker-compose up -d --build`
