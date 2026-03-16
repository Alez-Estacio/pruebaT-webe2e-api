# E2E Purchase Flow - SauceDemo

End-to-end test automation with Cypress for the purchase flow on [https://www.saucedemo.com](https://www.saucedemo.com).

---

## Scenarios Covered

- Login with standard user credentials (`standard_user / secret_sauce`)
- Add two products to the cart
- View the cart
- Fill in the purchase form
- Complete the order and confirm the "Thank you for your order!" message

---

## Tech Stack

| Technology | Version |
|------------|---------|
| Node.js    | 18+     |
| Cypress    | 13+     |

---

## Requirements

- Node.js 18 or higher (LTS recommended)
- npm 9 or higher

---

## Installation

```bash
cd PruebaT-demo-cypress
npm install
```

Optionally, verify Cypress installation:

```bash
npx cypress verify
```

---

## Running Tests

Run tests in headless mode:

```bash
npm test
```

Run tests in interactive mode (Cypress UI):

```bash
npm run test:open
```
Then select E2E, choose a browser, and open: `cypress/e2e/flows/flujoCompraE2E.cy.js`

Run tests and generate HTML report:

```bash
npm run test:report
```

---

## HTML Report

After running the tests, the HTML report is saved in:

```
cypress/reports/
```

To open the latest report in the browser:

```bash
npm run report:open
```

Or open the `cypress/reports/` folder manually and double-click the latest `index_XXX.html` file.

---

## Project Structure

```
cypress/
├── e2e/
│   ├── flows/
│   │   └── flujoCompraE2E.cy.js    Main E2E test
│   └── pages/
│       ├── LoginPage.js
│       ├── HomePage.js
│       ├── CartPage.js
│       └── CheckOutPage.js
├── fixtures/
│   ├── testdata.json
│   └── locators.json
└── support/
    ├── e2e.js
    └── commands.js
cypress.config.js
package.json
conclusiones.txt
```

---

## Author

**Alezander Estacio** — [github.com/Alez-Estacio](https://github.com/Alez-Estacio)
