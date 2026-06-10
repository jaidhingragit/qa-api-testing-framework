# QA API Testing Framework

[![API Tests](https://img.shields.io/github/actions/workflow/status/jai-qa/qa-api-testing-framework/api-tests.yml?branch=main&style=flat-square&label=API%20Tests)](https://github.com/jai-qa/qa-api-testing-framework/actions/workflows/api-tests.yml)

REST API test suite for [reqres.in](https://reqres.in) built with Postman collections and executed via Newman in CI/CD. Covers user management and authentication endpoints with 44 assertions across positive flows, negative/error flows, schema validation, and response time checks. Tests run headlessly on every push and pull request via GitHub Actions and produce an HTML report as a build artifact.

---

## Run Locally

**Prerequisites:** Node.js installed.

```bash
npm install -g newman newman-reporter-htmlextra

newman run postman/reqres-collection.json \
  --environment postman/reqres-environment.json \
  --reporters htmlextra,cli \
  --reporter-htmlextra-export docs/reports/test-report.html
```

Or use the shell script:

```bash
chmod +x newman/run-tests.sh
./newman/run-tests.sh
```

---

## Test Coverage

| Endpoint | Method | Test Type | Status |
|---|---|---|---|
| /api/users?page=2 | GET | Functional, Schema, Response Time | Covered |
| /api/users/2 | GET | Functional, Schema | Covered |
| /api/users/23 | GET | Negative — 404 Not Found | Covered |
| /api/users | POST | Contract, Functional | Covered |
| /api/users/2 | PUT | Functional, Contract | Covered |
| /api/users/2 | PATCH | Partial Update, Functional | Covered |
| /api/users/2 | DELETE | Functional — 204 No Content | Covered |
| /api/login | POST | Auth — Positive Flow | Covered |
| /api/login | POST | Auth — Negative (missing password) | Covered |
| /api/register | POST | Auth — Positive Flow | Covered |
| /api/register | POST | Auth — Negative (missing password) | Covered |

---

## Folder Structure

```
02-qa-api-testing/
├── .github/
│   └── workflows/
│       └── api-tests.yml        # GitHub Actions CI pipeline
├── docs/
│   └── reports/
│       └── sample-report.md     # Sample Newman run summary
├── newman/
│   └── run-tests.sh             # Local run script
├── postman/
│   ├── reqres-collection.json   # Postman collection (11 requests, 44 assertions)
│   └── reqres-environment.json  # Environment — baseUrl variable
└── README.md
```
