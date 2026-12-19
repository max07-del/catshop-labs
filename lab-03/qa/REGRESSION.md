# Regression

**Incident (reconstructed for this lab):** the QA stack started the app without `DATABASE_URL`, so the counter quietly fell back to a file inside the container. `/visits` still answered 200 and `test_smoke.py` stayed green, but every restart lost the visits.

**The case it produced:** `test_visits_are_stored_in_postgres` asserts that `/visits` reports `"store": "postgres"`, so this failure turns the suite red.

**Required check:** branch protection on `main` should require the `qa (partner) / qa` check, the matrix row with the full stack.
