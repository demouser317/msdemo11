# Customer System API

Mule 4.8.3+ system API project for retrieving customer records through a RAML-defined endpoint and an external XML backend.

## Run locally

Requires Anypoint Studio 7.20 (with Mule Runtime 4.8.3) or Maven with access to MuleSoft's Exchange repository.

```bash
mvn clean package
mvn mule:run -Dmule.env=dev
```

The API listens on `http://localhost:8081/api/v1/customers?customerId=CUST-10001` by default. Change the backend host, port, protocol and path in `src/main/resources/config-dev.yaml` or `config-prod.yaml`. Select a property file with `-Dmule.env=prod`.

## Backend XML contract

The example DataWeave mapping supports a backend response shaped like:

```xml
<customer>
  <customerId>CUST-10001</customerId>
  <firstName>Ava</firstName>
  <lastName>Patel</lastName>
  <email>ava.patel@example.com</email>
  <phone>+1-555-0100</phone>
  <status>active</status>
</customer>
```

Adjust `src/main/resources/dwl/customer-from-xml.dwl` to match the actual backend schema. The backend request forwards `customerId` as a query parameter.

## Mule configuration layout

- `src/main/mule/global.xml`: listener, backend HTTP request, APIkit configuration, environment properties.
- `src/main/mule/globalerrorhandler.xml`: API and backend error mapping.
- `src/main/mule/common.xml`: reusable request logging and standard error response flows.
- `src/main/mule/customer-api.xml`: APIkit router and customer operation implementation.
- `src/main/resources/dwl`: externalized DataWeave mappings.
- `src/main/resources/customer-sys-api`: RAML contract and its included resources, types, traits, and examples.
