# Changelog

All notable changes to this project are recorded in this file.

The format follows Keep a Changelog, and the project uses semantic versioning.

## [Unreleased]

### Added

- JWT authentication with access and refresh tokens.
- Role-based access for admin, staff and viewer accounts.
- Billing with the automatic GST split for CGST, SGST and IGST.
- Inventory tracking with low-stock alerts.
- Customer records with GSTIN validation.

### Added (after the 1.0 scope)

- `POST /v1/auth/password/forgot` accepts an e-mail address and records the
  request in the audit log. The response message is `email_sent_successfully`
  or `user_does_not_exist`.
