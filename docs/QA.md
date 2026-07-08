# QA record

Validated in Microsoft Power BI Desktop 2.155.756.0 on 2026-07-08.

- PBIP, PBIR, and TMDL parsed successfully.
- Full model refresh completed from the checked-in CSV extracts.
- DAX smoke test: sales $2,297,200.64; profit $286,396.62; margin 12.47%; orders 5,009.
- Both report pages rendered in Power BI Desktop.
- SQLite `PRAGMA integrity_check` returned `ok`.
- JSON and CSV structure checks passed.

