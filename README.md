# Ejercicio de Automatizacion - E2E y API

Este repositorio contiene la resolución de dos ejercicios de automatización de pruebas:
uno de pruebas E2E sobre una interfaz web y otro de pruebas sobre servicios REST API.

---

## Estructura del Repositorio

```
pruebaT-webe2e-api/
├── PruebaT-demo-cypress/       Pruebas E2E - SauceDemo (Cypress)
└── PruebaT-karate-petstore/    Pruebas API - Petstore REST (Karate DSL)
```

---

## Proyecto 1 — Pruebas E2E con Cypress

**Sitio bajo prueba:** [https://www.saucedemo.com](https://www.saucedemo.com)

Automatización del flujo completo de compra en la tienda SauceDemo.

### Escenarios cubiertos

- Autenticacion con usuario estandar (`standard_user / secret_sauce`)
- Agregar dos productos al carrito
- Visualizar el carrito
- Completar el formulario de datos de compra
- Confirmar la orden hasta el mensaje "Thank you for your order!"

### Stack

| Tecnologia | Version |
|------------|---------|
| Node.js    | 18+     |
| Cypress    | 13+     |

### Ejecucion

```bash
cd PruebaT-demo-cypress
npm install
npm test
```

El reporte HTML se genera en `cypress/reports/`.

---

## Proyecto 2 — Pruebas API con Karate DSL

**API bajo prueba:** [https://petstore.swagger.io](https://petstore.swagger.io)

Pruebas automatizadas sobre los endpoints REST de la PetStore.

### Escenarios cubiertos

| Paso | Operacion | Endpoint |
|------|-----------|----------|
| 1 | Agregar una mascota a la tienda | POST /pet |
| 2 | Consultar la mascota por ID | GET /pet/{id} |
| 3 | Actualizar nombre y estatus a "sold" | PUT /pet |
| 4 | Consultar mascotas por estatus | GET /pet/findByStatus?status=sold |

### Stack

| Tecnologia | Version |
|------------|---------|
| Java       | 22+     |
| Karate DSL | 1.5.1   |
| Maven      | 3.x     |

### Ejecucion

```bash
cd PruebaT-karate-petstore
mvn clean test
```

El reporte HTML se genera en `target/karate-reports/karate-summary.html`.

---

## Autor

**Alezander Estacio** — [github.com/Alez-Estacio](https://github.com/Alez-Estacio)
