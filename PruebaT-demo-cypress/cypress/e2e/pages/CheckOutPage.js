import locators from '../../fixtures/locators.json';

class CheckOutPage {
  fillInfo(firstName, lastName, postalCode) {
    cy.get(locators.checkoutPage.firstName).type(firstName);
    cy.get(locators.checkoutPage.lastName).type(lastName);
    cy.get(locators.checkoutPage.postalCode).type(postalCode);
    cy.get(locators.checkoutPage.continueBtn).click();
  }

  finishCheckout() {
    cy.get(locators.checkoutPage.finishBtn).click();
  }

  verifyOrderSuccess(expectedText = 'Thank you for your order!') {
    cy.get(locators.checkoutPage.completeHeader)
      .should('be.visible')
      .and('have.text', expectedText);
  }
}

export default CheckOutPage;
