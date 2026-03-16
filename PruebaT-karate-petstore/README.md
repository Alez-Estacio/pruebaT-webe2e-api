# Karate Petstore API Tests

Automated API test suite using Karate DSL for the public [Petstore API](https://petstore.swagger.io).
Covers the 4 required exercise scenarios: add, retrieve by ID, update, and search by status.

---

## Tech Stack

| Technology  | Version | Purpose                    |
|-------------|---------|----------------------------|
| Java        | 22      | Base language              |
| Karate DSL  | 1.5.1   | API testing framework      |
| JUnit 5     | 5.10.2  | Test execution engine      |
| Maven       | 3.x     | Dependency management      |

---

## Requirements

- Java 22 or higher
- Apache Maven 3.x
- Internet connection (public API, no authentication required)

Verify your installation:

```bash
java -version
mvn -version
```

---

## Project Structure

```
karate-petstore/
├── pom.xml
└── src/
    └── test/
        ├── java/
        │   └── PetstoreRunner.java        JUnit 5 runner
        └── resources/
            ├── karate-config.js           Global configuration (baseUrl)
            ├── data/
            │   └── pets.json              Test data
            └── pet/
                ├── add_pet.feature        POST scenarios
                ├── get_pet.feature        GET scenarios
                ├── update_pet.feature     PUT scenarios
                ├── delete_pet.feature     DELETE scenarios
                └── pet_flow.feature       Full E2E flow (4 exercise steps)
```

---

## Configuration

The base URL is defined in `karate-config.js`:

```javascript
function fn() {
  var config = {
    baseUrl: 'https://petstore.swagger.io/v2'
  };
  return config;
}
```

No additional configuration is required.

---

## Running Tests

```bash
mvn clean test
```

The HTML report is automatically generated at:

```
target/karate-reports/karate-summary.html
```

---

## Scenarios Covered

### E2E Flow — pet_flow.feature

Covers the 4 required exercise steps in a single chained scenario:

| Step | Operation | Endpoint | Validation |
|------|-----------|----------|------------|
| 1 | Add a pet to the store | POST /pet | status 200, match id, name, status |
| 2 | Retrieve the pet by ID | GET /pet/{id} | status 200, match id and name |
| 3 | Update name and status to "sold" | PUT /pet | status 200, match updated name and sold status |
| 4 | Search pets by status | GET /pet/findByStatus?status=sold | status 200, array of pets with sold status |

### By Operation

**POST — add_pet.feature**

| Scenario | Validation |
|----------|------------|
| Add a pet successfully | status 200, match name and status |
| Verify generated ID | response.id is a number |
| Add pet with status pending | match status and name |
| Add pet with status sold | match exact id |

**GET — get_pet.feature**

| Scenario | Validation |
|----------|------------|
| Retrieve pet by dynamic ID | exact id match |
| Search by status available | match each with available status |
| Search by status pending | response is array |
| Search by status sold | response is array |
| Non-existing ID | status 404, message is string |

**PUT — update_pet.feature**

| Scenario | Validation |
|----------|------------|
| Update name and status | match name and status |
| Change status to pending | match status and id |
| Verify required response fields | match response contains fields |

**DELETE — delete_pet.feature**

| Scenario | Validation |
|----------|------------|
| Create and delete a pet | status 200 on both calls |
| Delete non-existing pet | status 404 |

---

## Results

```
Tests run: 15, Failures: 0, Errors: 0, Skipped: 0
BUILD SUCCESS
```

---

## Author

**Alezander Estacio** — [github.com/Alez-Estacio](https://github.com/Alez-Estacio)
