# Karate Petstore API Tests

Suite de pruebas automatizadas con Karate DSL para la API publica [Petstore](https://petstore.swagger.io).
Cubre los 4 escenarios requeridos por el ejercicio: agregar, consultar por ID, actualizar y consultar por estatus.

---

## Stack Tecnologico

| Tecnologia  | Version | Uso                        |
|-------------|---------|----------------------------|
| Java        | 22      | Lenguaje base              |
| Karate DSL  | 1.5.1   | Framework de pruebas API   |
| JUnit 5     | 5.10.2  | Motor de ejecucion         |
| Maven       | 3.x     | Gestion de dependencias    |

---

## Requisitos

- Java 22 o superior
- Apache Maven 3.x
- Conexion a internet (la API es publica, no requiere autenticacion)

Verificar instalacion:

```bash
java -version
mvn -version
```

---

## Estructura del Proyecto

```
karate-petstore/
├── pom.xml
└── src/
    └── test/
        ├── java/
        │   └── PetstoreRunner.java        Runner JUnit 5
        └── resources/
            ├── karate-config.js           Configuracion global (baseUrl)
            ├── data/
            │   └── pets.json              Datos de prueba
            └── pet/
                ├── add_pet.feature        Escenarios POST
                ├── get_pet.feature        Escenarios GET
                ├── update_pet.feature     Escenarios PUT
                ├── delete_pet.feature     Escenarios DELETE
                └── pet_flow.feature       Flujo E2E completo (4 pasos del ejercicio)
```

---

## Configuracion

La URL base esta centralizada en `karate-config.js`:

```javascript
function fn() {
  var config = {
    baseUrl: 'https://petstore.swagger.io/v2'
  };
  return config;
}
```

No se requiere configuracion adicional.

---

## Ejecutar Pruebas

```bash
mvn clean test
```

El reporte HTML se genera automaticamente en:

```
target/karate-reports/karate-summary.html
```

---

## Escenarios Cubiertos

### Flujo E2E — pet_flow.feature

Cubre los 4 pasos requeridos por el ejercicio en un unico escenario encadenado:

| Paso | Operacion                    | Endpoint                          | Validacion                          |
|------|------------------------------|-----------------------------------|-------------------------------------|
| 1    | Agregar mascota              | POST /pet                         | status 200, match id, name, status  |
| 2    | Consultar por ID             | GET /pet/{id}                     | status 200, match id y name         |
| 3    | Actualizar nombre y estatus  | PUT /pet                          | status 200, match name = nueva, status = sold |
| 4    | Consultar por estatus        | GET /pet/findByStatus?status=sold | status 200, response es array, cada elemento con status sold |

### Por Operacion

**POST — add_pet.feature**

| Escenario                             | Validacion                          |
|---------------------------------------|-------------------------------------|
| Agregar mascota exitosamente          | status 200, match nombre y estatus  |
| Verificar ID generado                 | response.id == numerico             |
| Agregar mascota con status pending    | match status y nombre               |
| Agregar mascota con status sold       | match id exacto                     |

**GET — get_pet.feature**

| Escenario                             | Validacion                          |
|---------------------------------------|-------------------------------------|
| Consultar por ID dinamico             | match id exacto                     |
| Buscar por status available           | match each con status available     |
| Buscar por status pending             | response es array                   |
| Buscar por status sold                | response es array                   |
| ID inexistente                        | status 404, message es string       |

**PUT — update_pet.feature**

| Escenario                             | Validacion                          |
|---------------------------------------|-------------------------------------|
| Actualizar nombre y estatus           | match nombre y status               |
| Cambiar status a pending              | match status y id                   |
| Verificar campos requeridos           | match response contains campos      |

**DELETE — delete_pet.feature**

| Escenario                             | Validacion                          |
|---------------------------------------|-------------------------------------|
| Crear y eliminar mascota              | status 200 en ambas llamadas        |
| Eliminar ID inexistente               | status 404                          |

---

## Resultados

```
Tests run: 15, Failures: 0, Errors: 0, Skipped: 0
BUILD SUCCESS
```

---
