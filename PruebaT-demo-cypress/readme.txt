================================================================================
  PRUEBA E2E - FLUJO DE COMPRA SAUCEDEMO (Cypress)
================================================================================

DESCRIPCIÓN
-----------
Automatización E2E con Cypress del flujo de compra en https://www.saucedemo.com/

  • Autenticarse con usuario estándar y contraseña salsa secreta
  • Agregar dos productos al carrito
  • Visualizar el carrito
  • Completar el formulario de compra
  • Finalizar la compra hasta la confirmación: "Thank you for your order!" (Gracias por su pedido)

Credenciales: standard_user / secret_sauce

--------------------------------------------------------------------------------
REQUISITOS
--------------------------------------------------------------------------------
  • Node.js 18+ (recomendado LTS)
  • npm 9+

--------------------------------------------------------------------------------
INSTALACIÓN
--------------------------------------------------------------------------------
  1. Clonar o descomprimir el repositorio.
  2. En la raíz del proyecto ejecutar:
       npm install
  3. (Opcional) Verificar Cypress:
       npx cypress verify

--------------------------------------------------------------------------------
EJECUCIÓN
--------------------------------------------------------------------------------
  Ejecutar pruebas (abre el navegador y se ve la ejecución):
      npm test

  Modo interactivo (Cypress UI):
      npm run test:open
      Elegir E2E, navegador y el spec: cypress/e2e/flows/flujoCompraE2E.cy.js

  Ejecutar y generar reporte HTML:
      npm run test:report

--------------------------------------------------------------------------------
DÓNDE VER EL REPORTE HTML
--------------------------------------------------------------------------------
  Cada vez que ejecutas las pruebas (npm test o npm run test:report), se
  genera un reporte HTML en:

      cypress/reports/

  • El reporte más reciente es el archivo con el número más alto, por ejemplo:
    index_012.html (el 012 aumenta en cada ejecución).

  • Para abrirlo en el navegador:
    1) Ejecutar:  npm run report:open
       (abre el reporte más reciente en tu navegador)

    2) O abrir manualmente la carpeta cypress/reports/ y hacer doble clic
       en el archivo index_XXX.html que quieras ver.

  En el reporte podrás confirmar:
  • Si la prueba pasó (passing) o falló (failing)
  • El nombre del spec y del caso de prueba
  • Tiempo de ejecución y detalles de cada paso

--------------------------------------------------------------------------------
ESTRUCTURA
--------------------------------------------------------------------------------
  cypress/
    e2e/
      flows/
        flujoCompraE2E.cy.js
      pages/
        LoginPage.js
        HomePage.js
        CartPage.js
        CheckOutPage.js
    fixtures/
      testdata.json
      locators.json
    support/
      e2e.js
      commands.js
  cypress.config.js
  package.json
  readme.txt
  conclusiones.txt

--------------------------------------------------------------------------------
EMPAQUETADO PARA ENTREGA
--------------------------------------------------------------------------------
  1. Ejecutar: npm run test:report
  2. Incluir en el .zip/.rar: código fuente, readme.txt, conclusiones.txt,
     carpeta cypress/reports/
  3. Excluir node_modules/ (el revisor ejecuta npm install)

--------------------------------------------------------------------------------
GITHUB
--------------------------------------------------------------------------------
  Subir a un repositorio público y colocar la URL en los comentarios del ejercicio.

================================================================================
