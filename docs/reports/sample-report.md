# Sample Test Report — Reqres API Suite

> Collection: Reqres API Test Suite | Environment: Reqres Environment | Duration: ~3s

## Summary

| Metric | Value |
|---|---|
| Total Tests | 44 |
| Passed | 44 |
| Failed | 0 |
| Skipped | 0 |
| Total Requests | 11 |
| Duration | 2.81s |

## Results by Request

| Request | Method | Status Code | Tests Passed | Response Time |
|---|---|---|---|---|
| GET List Users - Page 2 | GET | 200 | 5/5 | 312ms |
| GET Single User - ID 2 | GET | 200 | 5/5 | 287ms |
| GET User Not Found - ID 23 | GET | 404 | 3/3 | 195ms |
| POST Create User | POST | 201 | 6/6 | 334ms |
| PUT Update User - ID 2 | PUT | 200 | 5/5 | 298ms |
| PATCH Partial Update - ID 2 | PATCH | 200 | 4/4 | 267ms |
| DELETE User - ID 2 | DELETE | 204 | 3/3 | 201ms |
| POST Login - Success | POST | 200 | 4/4 | 189ms |
| POST Login - Missing Password | POST | 400 | 3/3 | 178ms |
| POST Register - Success | POST | 200 | 4/4 | 201ms |
| POST Register - Missing Password | POST | 400 | 3/3 | 186ms |

## Test Types Covered

| Type | Count |
|---|---|
| Status code assertions | 11 |
| Response time assertions | 11 |
| Schema / field existence | 8 |
| Value matching (contract) | 10 |
| Negative / error handling | 4 |
