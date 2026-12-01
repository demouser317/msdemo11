%dw 2.0
output application/json
---
{
  code: vars.errorCode default "INTERNAL_SERVER_ERROR",
  message: vars.errorMessage default "An unexpected error occurred while processing the request.",
  (correlationId: correlationId as String) if (correlationId? and correlationId != null)
}
