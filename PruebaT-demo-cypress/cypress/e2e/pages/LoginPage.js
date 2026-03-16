class LoginPage {
  visit() {
    cy.visit('https://www.saucedemo.com');
    cy.verifyTitle('Swag Labs');
  }

  userLogin(username, password) {
    cy.getByTestId('username').type(username);
    cy.getByTestId('password').type(password);
    cy.getByTestId('login-button').click();
  }
}

export default LoginPage;