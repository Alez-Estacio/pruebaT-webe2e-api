# Test Automation Exercise - E2E and API

This repository contains the solution to two test automation exercises:
one covering E2E testing on a web interface and another covering REST API service testing.

---

## Repository Structure

```
pruebaT-webe2e-api/
├── PruebaT-demo-cypress/       E2E Tests - SauceDemo (Cypress)
└── PruebaT-karate-petstore/    API Tests - Petstore REST (Karate DSL)
```

---

## Project 1 — E2E Testing with Cypress

**Application under test:** [https://www.saucedemo.com](https://www.saucedemo.com)

End-to-end automation of the full purchase flow on SauceDemo.

### Scenarios Covered

- Login with standard user (`standard_user / secret_sauce`)
- Add two products to the cart
- View the cart
- Complete the purchase form
- Confirm the order until "Thank you for your order!"

### Tech Stack

| Technology | Version |
|------------|---------|
| Node.js    | 18+     |
| Cypress    | 13+     |

### How to Run

```bash
cd PruebaT-demo-cypress
npm install
npm test
```

HTML report is generated in `cypress/reports/`.

---

## Project 2 — API Testing with Karate DSL

**API under test:** [https://petstore.swagger.io](https://petstore.swagger.io)

Automated tests for the PetStore REST API endpoints.

### Scenarios Covered

| Step | Operation | Endpoint |
|------|-----------|----------|
| 1 | Add a pet to the store | POST /pet |
| 2 | Retrieve the pet by ID | GET /pet/{id} |
| 3 | Update name and status to "sold" | PUT /pet |
| 4 | Search pets by status | GET /pet/findByStatus?status=sold |

### Tech Stack

| Technology | Version |
|------------|---------|
| Java       | 22+     |
| Karate DSL | 1.5.1   |
| Maven      | 3.x     |

### How to Run

```bash
cd PruebaT-karate-petstore
mvn clean test
```

HTML report is generated in `target/karate-reports/karate-summary.html`.

---

## Author

**Alezander Estacio** — [github.com/Alez-Estacio](https://github.com/Alez-Estacio)
