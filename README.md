# Student Relational Database Schema & Query Optimization

A high-performance relational database backend solution designed to manage student registration states, academic metrics tracking, and relational data constraints cleanly.

## Key Relational Structures
- Explicit Primary and Foreign Key relational mapping constraints.
- Integrated `CHECK` boundaries validating CGPA thresholds dynamically (0.00 to 10.00 scaling limits).
- Automated referential integrity checks via `ON DELETE SET NULL` policies.

## Analytical Capabilities Built-In
- Enterprise relational structural formatting utilizing `INNER JOIN` operations.
- Dynamic cross-sectional groupings using `GROUP BY` and aggregate filtering patterns via `HAVING`.
- Core atomic query workflows managing CRUD lookups, runtime metadata patches, and transactional row deletions.
