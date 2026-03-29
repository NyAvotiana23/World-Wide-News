# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

### Build
```bash
./mvnw clean compile
```
or on Windows:
```bash
mvnw.cmd clean compile
```

### Run Tests
```bash
./mvnw test
```
or on Windows:
```bash
mvnw.cmd test
```

Run a single test:
```bash
./mvnw test -Dtest=NewsApplicationTests
```

### Package
```bash
./mvnw clean package
```

### Run Application
```bash
./mvnw spring-boot:run
```
or after building:
```bash
java -jar target/news-0.0.1-SNAPSHOT.jar
```

### Lint/Format
This project uses standard Java conventions. Use IDE formatting or `mvn formatter:format` if the formatter plugin is added.

### Docker
Build Docker image:
```bash
docker build -t news-app .
```

Run with Docker Compose (includes MySQL):
```bash
docker-compose up
```

Run in background:
```bash
docker-compose up -d
```

Stop services:
```bash
docker-compose down
```

View logs:
```bash
docker-compose logs -f
```

Run a single test in Docker:
```bash
docker-compose run --rm news-app ./mvnw test -Dtest=NewsApplicationTests
```

## Code Architecture

This is a Spring Boot 4.0.5 application built with:
- **Java 17**
- **Spring Web MVC** - for REST/web endpoints
- **Spring Data JPA** - for database access and ORM
- **MySQL** - database (runtime dependency)
- **Lombok** - to reduce boilerplate code
- **Maven** - build and dependency management

### Project Structure
- `src/main/java/com/world/news/` - Java source code
  - `NewsApplication.java` - Main Spring Boot application class with `main()` method
- `src/test/java/com/world/news/` - Test classes
  - `NewsApplicationTests.java` - Basic integration tests using `@SpringBootTest`
- `src/main/resources/` - Configuration files
  - `application.properties` - Spring Boot configuration with database settings using environment variables

### Key Conventions
- Package: `com.world.news`
- Tests use JUnit 5 (Jupiter) via `@SpringBootTest`
- The application uses Spring Boot's auto-configuration; minimal explicit configuration present
- Database configuration uses environment variables with defaults: `DB_URL`, `DB_USER`, `DB_PASSWORD`
- Docker Compose orchestrates the app and MySQL database; volume `mysql-data` persists database data

### Getting Started
The project is in early stages with only the core Spring Boot setup. To add features:
1. Create entity classes in `com.world.news` package (or subpackages)
2. Create repositories extending `JpaRepository`
3. Create controllers with `@RestController` or `@Controller`
4. The database is already configured via environment variables; MySQL runs in Docker with default credentials

### Using Docker
- The app runs on port 8080; database runs on port 3306
- Default MySQL credentials: user=`root`, password=`password`, database=`news_db`
- Override credentials via environment variables before `docker-compose up`
- Data persists in Docker volume `mysql-data`
- To reset the database: `docker-compose down -v` (removes volumes)

### Notes
- The project includes `lombok` as an optional dependency; IDE must have Lombok plugin installed
- Does not include explicit production/development profiles yet
- The `spring-boot-devtools` dependency is included for automatic restarts during development
