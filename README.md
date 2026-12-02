# Relational Database Design & SQL (CMSC 320 / CMIS 320)

**Author:** Luis Daniel Reyes Arias  
**Course:** UMGC CMSC 320 — Relational Database Concepts and Applications  
**Dialect:** Oracle SQL

## Overview

A collection of relational database schemas, DDL/DML scripts, constraint definitions, and analytical queries created during UMGC database coursework.

## Contents

### 1. Video Rental Store Database (`video-rental-database/`)
- **`scripts/Reyes_Part_A.sql`**: Schema creation (`Customer`, `Movie`, `Distributor`, `MediaItem`, `Rental`) with primary/foreign-key constraints and check rules.
- **`scripts/Reyes_Part_B.sql`**: Sample data population (`INSERT`) and multi-table `SELECT` / `JOIN` / `UPDATE` queries *(sample customer addresses are anonymized)*.
- **`scripts/Reyes_Part_A_Drop.sql`**: Clean teardown script dropping tables in dependency order.
- **`screenshots/`**: Query verification outputs (`Reyes_Part_A.png`, `CLIENTES.png`, `Distribuidor.png`, `30 dias.png`, etc.).

### 2. Practice & Schema Evolution Scripts (`practice-scripts/`)
- `Luis_Properties_Assignment.sql` & `Luis_Modified_Script.sql`: Real estate table creation, `ALTER TABLE` schema evolution, and status updates.
- `Luis_Modified_Game_Script.sql`: Extending a `Game` catalog table with pricing attributes.
- `Retros_Retrofits.sql`: Additional relational query exercises.
