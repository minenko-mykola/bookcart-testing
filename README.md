# BookCart Testing

**Original Repository:** [BookCart](https://github.com/AnkitSharma-007/BookCart)

**Original Author**: [Ankit Sharma](https://github.com/AnkitSharma-007)

**Project Purpose**: This repository is dedicated to learning and practicing software testing based on the original BookCart application, with a focus on exploring functionality, identifying defects, and improving software quality.

# Concepts Covered

### In Progress

# Prerequisites
- Visual Studio 2022 
- Docker Desktop

# Steps to run the app
1. Clone the Repo
2. Scaffold the database using the [dump](https://github.com/minenko-mykola/bookcart-testing/blob/master/Docker/dumps/dump-bookcart_db-initial.sql) 
or uncomment [bookcart_db.yml](https://github.com/minenko-mykola/bookcart-testing/blob/master/Docker/infrastructure/bookcart_db.yml) volume to initialize the database from the SQL dump
3. Navigate to the `/Docker` directory.
4. Start the application using Docker Compose:

   ```bash
   docker compose up -f docker-compose.yml --build --watch
   ```

# Documentation

- [Software Requirements Specification (SRS)](documentation/software-requirements-specification.docx)

# License
This project retains the original [MIT](https://github.com/AnkitSharma-007/BookCart/blob/master/LICENSE) license.
