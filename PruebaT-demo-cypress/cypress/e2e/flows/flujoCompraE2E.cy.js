/**
 * Prueba E2E - Flujo de compra completo SauceDemo
 * 1. Autenticarse (usuario estándar / salsa secreta)
 * 2. Agregar dos productos al carrito
 * 3. Visualizar el carrito
 * 4. Completar el formulario de compra
 * 5. Finalizar la compra hasta la confirmación "Thank you for your order!"
 */
import LoginPage from '../pages/LoginPage';
import HomePage from '../pages/HomePage';
import CartPage from '../pages/CartPage';
import CheckOutPage from '../pages/CheckOutPage';

describe('Flujo de compra E2E - SauceDemo', () => {
  const loginPage = new LoginPage();
  const homePage = new HomePage();
  const cartPage = new CartPage();
  const checkoutPage = new CheckOutPage();

  beforeEach(() => {
    cy.fixture('testdata').as('data');
  });

  it('Flujo completo: login, 2 productos, carrito, formulario de compra y confirmación', function () {
    const data = this.data;

    // 1. Autenticarse con usuario estándar y contraseña salsa secreta
    loginPage.visit();
    cy.wait(5000); // Pausa para ver la ejecución (5 s más lenta)
    loginPage.userLogin(
      data.standarduser.username,   // standard_user (usuario_estándar)
      data.standarduser.password    // secret_sauce (salsa_secreta)
    );

    // 2. Agregar dos productos al carrito
    homePage.selectItems(2).then((items) => {
      expect(items).to.have.length(2);

      // 3. Visualizar el carrito
      homePage.clickCart();
      cartPage.cartItemsVerification(items);
      cy.get('[data-test="title"]').should('contain', 'Your Cart');

      // 4. Completar el formulario de compra
      cartPage.continueCheckout();
      checkoutPage.fillInfo(
        data.checkout.firstName,
        data.checkout.lastName,
        data.checkout.postalCode
      );

      // 5. Finalizar la compra hasta la confirmación: "Thank you for your order!" (GRACIAS POR SU PEDIDO)
      checkoutPage.finishCheckout();
      checkoutPage.verifyOrderSuccess('Thank you for your order!');
    });
  });
});
