%dw 2.0
output application/json
var xmlDocument = read(payload as String, "application/xml")
var customer = xmlDocument.customer default xmlDocument
var phoneValue = customer.phone default customer.phoneNumber
---
{
    customerId: (customer.customerId default customer.id default "") as String,
    firstName: (customer.firstName default customer.first_name default "") as String,
    lastName: (customer.lastName default customer.last_name default "") as String,
    email: (customer.email default "") as String
} ++ (if (phoneValue == null) {} else { phone: phoneValue as String })
