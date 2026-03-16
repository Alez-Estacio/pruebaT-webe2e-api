Cypress.Commands.add('verifyTitle', (expectedTitle) => {
  cy.title().should('eq', expectedTitle);
});

// Mejor práctica: selector por data-test (estable, recomendado por Cypress)
Cypress.Commands.add('getByTestId', (testId) => {
  return cy.get(`[data-test="${testId}"]`);
});
