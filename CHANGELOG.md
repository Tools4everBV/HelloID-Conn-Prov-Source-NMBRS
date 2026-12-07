# Change Log



All notable changes to this project will be documented in this file. The format is based on [Keep a Changelog](https://keepachangelog.com), and this project adheres to [Semantic Versioning](https://semver.org).

## [3.1.0] - 2026-12-07
### Added
- Configuration toggle `IncludePrivateData` (default off). Only when toggled on, the private data `BirthDate` and `EmailPrivate` are imported.
- Mapping `Contact.Personal.Email` on `EmailPrivate`.
- Readme: step-by-step instructions to generate the initial refresh token, and a note that generating the refresh token usually only works the second time.

### Changed
- `CompanyName` is now optional. When empty, the employees of all available companies are imported.
- `ExternalId` / `EmployeeId` of a person now contains the Nmbrs employee number instead of the REST EmployeeId (GUID).
- `EmployeeNumber` now contains the Nmbrs REST EmployeeId (GUID), without the company ID prefix.
- `CurrentManager.EmployeeID` on the contract now contains the employee number of the manager, so it matches the `ExternalId` of the manager.
- Duplicate company names no longer stop the import: the first company is used and the duplicate is logged and skipped.
- Duplicate business email addresses no longer stop the import: the first employee is used for the manager lookup.
- Reading the saved refresh token file is more robust (whitespace is trimmed and a decrypt error is caught).
- Person output is now written correctly as JSON (`Write-Output ($curPerson | ConvertTo-Json)`).
- Mapping `Details.BirthDate` now uses the `BirthDate` field.
- Mapping `Contact.Business.Phone.Fixed` now uses `TelephoneWork` instead of `TelephoneMobileWork`.
- Mapping `Employer.Name` now uses `CompanyName` instead of `CompanyId`.
- `GetRefreshTokenFromAuthorisationCode.ps1` simplified: it returns the refresh token directly instead of writing it to a file.

### Removed
- Removed from the person raw data: `MaritalStatus`, `CountryOfBirthISOCode`, `BurgerlijkeStaat`, `TelephoneMobilePrivate`.
- `Birthday` is replaced by `BirthDate` (only with `IncludePrivateData`).

## [3.0.0] - 2026-10-13
### Added
- no functionality added
### Changed
- Complete conversion from the depricated SOAP API to the new NMBRS REST API
- Authentication mechanism updated to use the OAuth 2.0 protocol. This includes a different set of credentials and token handling compared to the previous SOAP API implementation.
- Modified the configuration to contain the DebtorName and CompanyName instead of the DebtorID and CompanyID. The new configuration requires the user to provide the names rather than the IDs. The Id's are looked up based on the provided names.
- Added helper GetRefreshTokenFromAuthorisationCode.ps1 script for retrieving initial refresh token
- The mapping file has been retained for as much as possible from the previous SOAP API implementation.

### Deprecated
- All SOAP API functionality has been removed

### Removed
- Removed a lot of NMBRS resources to associated HelloID contracts mappings for resource types that where not collected and used.

## [2.0.0] - 2025-11-21

This is the first official release of _HelloID-Conn-Prov-Source-NMBRS_. 

### Added

### Changed

### Deprecated

### Removed