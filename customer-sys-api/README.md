# customer-sys-api

Mule 4 system API for retrieving a customer by ID. The API accepts `GET /api/customers?customerId={id}`, calls a configurable upstream XML customer service, and transforms its response into the JSON customer contract in the RAML.

## Compatibility

- Anypoint Studio 7.20 / Mule Runtime 4.8.3
- Java 17
- Mule Maven Plugin 4.3.0

## Project layout

- `src/main/mule/global.xml` — listener, backend HTTP request, APIkit, and environment property configuration.
- `src/main/mule/globalerrorhandler.xml` — shared API error mapping and response logging.
- `src/main/mule/common.xml` — reusable request logging subflow.
- `src/main/mule/main.xml` — APIkit entry point and customer retrieval implementation.
- `src/main/resources/api` — RAML contract and included resources, data types, traits, errors, and examples.
- `src/main/resources/dwl` — external DataWeave transformations.
- `src/main/resources/{dev,test,prod}.yaml` — environment-specific listener and backend settings.

## Run locally

Use Java 17 and Maven, then run from this directory:

```sh
mvn clean package
mvn mule:run -Dmule.env=dev
```

The local API listens on `http://localhost:8081/api/customers`. Configure the local XML service at `localhost:8082/customers` using `customer.backend.*` in `dev.yaml`. Select `test` or `prod` with `-Dmule.env=test` or `-Dmule.env=prod`. Keep credentials and secrets out of these files; use Secure Configuration Properties or a managed secret store if credentials are introduced.

The upstream XML contract is not supplied. The external mapping expects a `<customer>` root (or customer fields at the document root) containing `customerId` or `id`, `firstName`, `lastName`, `email`, and optional `phone` or `phoneNumber`. Adjust `dwl/customer-xml-to-json.dwl` to match the provider's actual XML schema.
