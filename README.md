# Cyber Shield: Cybercrime Complaint Database

Cyber Shield is a MySQL database for tracking cybercrime complaints, investigators, investigation activity, and reporter feedback. The repository contains the schema, development seed data, and 14 analytical queries.

## Requirements

- MySQL 8.0.16 or later (the schema uses enforced `CHECK` constraints).
- MySQL Workbench, the MySQL command-line client, or a compatible SQL editor.

## Quick start

Run the SQL files in this order against your MySQL server:

1. `schema.sql` creates the `cyber_shield` database and its tables.
2. `seeds.sql` inserts a small development dataset. Run it once on a fresh database.
3. `queries.sql` runs the example reports. You can also run individual queries from this file.

From a terminal with the MySQL client installed:

```bash
mysql -u root -p < schema.sql
mysql -u root -p < seeds.sql
mysql -u root -p < queries.sql
```

Alternatively, open each file in MySQL Workbench and execute it while connected to your server. The seed data uses fictional `example.test` addresses and phone numbers.

## Data model

- **users** stores complaint reporters.
- **investigators** stores investigator profiles and active status.
- **complaints** links a reporter to an optional assigned investigator and tracks category, status, and dates.
- **investigation_logs** stores timestamped case actions; log records are retained if an investigator profile is removed.
- **feedback** stores one 1–5 rating per complaint. A composite foreign key ensures feedback is attributed to the reporter who filed that complaint.

Foreign keys, uniqueness rules, check constraints, and indexes protect relationships and support common case, activity, and feedback lookups. Complaint and log records cannot be removed while they have dependent audit history.

## Example reports

`queries.sql` includes reports for complaint status and category counts, monthly volume, investigator workload, unassigned cases, resolution time, recent activity, repeat reporters, and feedback ratings.

## License

This project is licensed under the MIT License.
