# Art Gallery Information System

An Oracle SQL relational database application for managing artwork submissions, exhibitions, auctions, bids, payments, and ownership history, with business reporting and a proposed role-based access control plan.

## Authorship

Academic group project. All original SQL code was independently authored by the repository owner. Repository packaging and documentation were prepared with AI assistance.

## Files and execution

Requires Oracle Database and a compatible SQL client (SQLcl, SQL*Plus, or SQL Developer). GitHub hosts the scripts but does not itself provide an Oracle database. Connect to a dedicated empty schema and run these scripts from the repository directory:

```sql
@01_create_tables.sql
@02_insert_data.sql
@03_view_tables.sql
@04_select_queries.sql
```

The schema contains 13 tables with primary and foreign keys, check constraints, defaults and unique constraints. The data script contains 130 historical records (10 per table) and one additional pending submission.

To demonstrate submission approval and auction activation:

```sql
@05_update_queries.sql
SELECT * FROM Submission WHERE SubmissionID = 10;
SELECT * FROM Auction WHERE AuctionID = 10;
```

The update script intentionally changes historical auction 10 and uses SYSDATE for its demonstration dates. Run reports before updates to see the original historical results. The updates are demonstrations, not a complete production workflow.

`06_role_based_access_control.sql` is a separate proposed security plan requiring elevated privileges. The two original column-level SELECT grants are retained as comments because Oracle does not support that syntax; restricted views would be needed. The original plan was not executed in the course environment.

To reset the project (destructive; only use in a dedicated project schema):

```sql
@00_drop_tables.sql
```

Run creation and insertion again after resetting. Dropping nonexistent tables may report errors. Do not run creation or insertion twice without resetting.

## Reporting

- Artist sales and total revenue
- Customer purchase activity
- Exhibition and artwork display activity by location
- Auction performance by artwork

## Packaging notes

Original schema, sample values and query logic retained. Fixed SQL comment markers and missing SELECT terminator, separated inspection queries, moved the additional pending submission into the insertion script, added explicit commits, and commented out unsupported column-level SELECT grants. The scripts have been inspected but not executed against Oracle Database.
