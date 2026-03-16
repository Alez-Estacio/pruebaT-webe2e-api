import locators from '../../fixtures/locators.json';

class CartPage {
  cartItemsVerification(items) {
    cy.get(locators.cartPage.inventoryItemName)
      .should('have.length', items.length)
      .then(($cartItems) => {
        const names = [...$cartItems].map((el) => el.textContent.trim());
        expect(names.sort()).to.deep.eq(items.sort());
      });
  }

  continueCheckout() {
    cy.get(locators.cartPage.checkoutBtn).click();
  }
}

export default CartPage;