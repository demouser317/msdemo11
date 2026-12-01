%dw 2.0
output application/json
var document = read(payload, "application/xml")
var record = document.customer default document.Customer default document.customerResponse.customer default document.CustomerResponse.Customer default document
var phoneValue = record.phone default record.phoneNumber default null
---
{
  customerId: (record.customerId default record.id default vars.customerId) as String,
  firstName: (record.firstName default record.first_name default "") as String,
  lastName: (record.lastName default record.last_name default "") as String,
  email: (record.email default "") as String,
  (phone: phoneValue as String) if (phoneValue != null),
  status: (record.status default "active") as String
}
