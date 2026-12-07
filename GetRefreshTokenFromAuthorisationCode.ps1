########################################################################
# HelloID-Conn-Prov-Source-NMBRS - Get initial refresh token
#
# Step 1: open the URL below in a browser (fill in your client ID) and log in with an Nmbrs account
#         that has access to the payroll environment. Give consent.
#
#   https://identityservice.nmbrs.com/connect/authorize?client_id=<CLIENT_ID>&state=<RANDOM_GUID>&scope=offline_access company.info.read employee.info.read employee.employment.read employee.payment.read debtor.info.read employee.orgstructure.read&response_type=code&redirect_uri=http://localhost:8080
#
# Step 2: the browser is redirected to http://localhost:8080 and shows a "not found" error. That is expected.
#         Copy the value of the "code" parameter from the address bar and paste it in $code below.
#         The code is valid for a short time only and can be used once.
#
# Step 3: run this script. It returns the refresh token: paste it in the "Initial RefreshToken" field
#         of the connector configuration in HelloID.
#
# Note: the first attempt usually fails with an error that the token could not be retrieved.
#       Repeat steps 1 to 3 with a new code: the second attempt returns the refresh token.
########################################################################

$clientId     = '<CLIENT_ID>'
$clientSecret = '<CLIENT_SECRET>'
$code         = '<CODE from the address bar>'
$redirectUri  = 'http://localhost:8080'

$basic = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes(
    "$([uri]::EscapeDataString($clientId)):$([uri]::EscapeDataString($clientSecret))"))

$response = Invoke-RestMethod -Uri 'https://identityservice.nmbrs.com/connect/token' -Method POST `
    -Headers @{ Authorization = "Basic $basic" } `
    -ContentType 'application/x-www-form-urlencoded' `
    -Body "grant_type=authorization_code&code=$([uri]::EscapeDataString($code))&redirect_uri=$([uri]::EscapeDataString($redirectUri))"

$response.refresh_token
