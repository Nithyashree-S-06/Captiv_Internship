# Captiv Performance Command Centre
## Data Dictionary – ERD v1

**Version:** 1.0  
**Database:** PostgreSQL  
**Total Tables:** 11

---

## 1. Regions

Stores geographical region information.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| region_id | INT | PK, AUTO INCREMENT | Unique identifier for each region. |
| region_name | VARCHAR(100) | NOT NULL, UNIQUE | Name of the geographical region. |

## 2. Countries

Stores country information and associates each country with a region.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| country_id | INT | PK, AUTO INCREMENT | Unique identifier for each country. |
| country_name | VARCHAR(100) | NOT NULL | Name of the country. |
| region_id | INT | FK, NOT NULL | References the region to which the country belongs. |

## 3. Sectors

Stores the business sectors associated with clients.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| sector_id | INT | PK, AUTO INCREMENT | Unique identifier for each sector. |
| sector_name | VARCHAR(100) | NOT NULL, UNIQUE | Name of the business sector. |

## 4. Clients

Stores client information and their geographical and sector associations.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| client_id | INT | PK, AUTO INCREMENT | Unique identifier for each client. |
| client_name | VARCHAR(150) | NOT NULL | Name of the client. |
| country_id | INT | FK | References the country associated with the client. |
| sector_id | INT | FK, NOT NULL | References the business sector of the client. |

## 5. Engines

Stores information about the performance engines used in engagements.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| engine_id | INT | PK, AUTO INCREMENT | Unique identifier for each engine. |
| engine_name | VARCHAR(100) | NOT NULL, UNIQUE | Name of the engine. |
| description | TEXT | None | Description of the engine and its purpose. |

## 6. Engagements

Stores client engagement or project information.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| engagement_id | INT | PK, AUTO INCREMENT | Unique identifier for each engagement. |
| client_id | INT | FK, NOT NULL | References the client associated with the engagement. |
| engagement_name | VARCHAR(150) | NOT NULL | Name of the engagement. |
| start_date | DATE | None | Starting date of the engagement. |
| end_date | DATE | None | Ending date of the engagement. |
| status | VARCHAR(30) | NOT NULL | Current status of the engagement. |

## 7. Engagement_Engines

Junction table that manages the many-to-many relationship between engagements and engines.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| engagement_id | INT | PK, FK, NOT NULL | References the associated engagement. |
| engine_id | INT | PK, FK, NOT NULL | References the engine used in the engagement. |

**Primary Key:** Composite key (engagement_id, engine_id).

## 8. Engineers

Stores information about engineers involved in project engagements.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| engineer_id | INT | PK, AUTO INCREMENT | Unique identifier for each engineer. |
| engineer_name | VARCHAR(150) | NOT NULL | Name of the engineer. |
| email | VARCHAR(150) | UNIQUE | Email address of the engineer. |
| designation | VARCHAR(100) | None | Professional designation of the engineer. |

## 9. Engagement_Engineers

Junction table that manages engineer assignments to engagements and tracks allocation details.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| engagement_id | INT | PK, FK, NOT NULL | References the assigned engagement. |
| engineer_id | INT | PK, FK, NOT NULL | References the assigned engineer. |
| weekly_allocation_hours | DECIMAL(5,2) | None | Number of hours allocated to the engineer per week. |
| assigned_date | DATE | None | Date on which the engineer was assigned. |
| released_date | DATE | None | Date on which the engineer was released from the engagement. |

**Primary Key:** Composite key (engagement_id, engineer_id).

## 10. Metrics

Stores performance measurements recorded for each engagement.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| metric_id | INT | PK, AUTO INCREMENT | Unique identifier for each metric record. |
| engagement_id | INT | FK, NOT NULL | References the engagement associated with the metric. |
| metric_name | VARCHAR(100) | NOT NULL | Name of the performance metric. |
| target_value | DECIMAL(12,2) | None | Expected or target performance value. |
| actual_value | DECIMAL(12,2) | None | Actual recorded performance value. |
| recorded_at | DATE | None | Date on which the metric was recorded. |

## 11. Incidents

Stores incidents associated with engagements and tracks their severity, category and resolution status.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| incident_id | INT | PK, AUTO INCREMENT | Unique identifier for each incident. |
| engagement_id | INT | FK, NOT NULL | References the engagement associated with the incident. |
| incident_title | VARCHAR(200) | NOT NULL | Short title describing the incident. |
| severity | VARCHAR(30) | None | Severity level of the incident. |
| status | VARCHAR(30) | None | Current status of the incident. |
| reported_at | TIMESTAMP | None | Date and time when the incident was reported. |
| resolved_at | TIMESTAMP | None | Date and time when the incident was resolved. |
| incident_category | VARCHAR(100) | None | Category used to classify the incident. |
| investigation_details | TEXT | None | Detailed notes about the investigation, findings and actions taken to resolve the incident. |

---

## Database Design Notes

1. Primary keys uniquely identify each record.
2. Foreign keys maintain relationships between related tables.
3. Composite primary keys are used in both junction tables to prevent duplicate engagement-engine and engagement-engineer pairs.
4. UNIQUE constraints prevent duplicate region names, sector names, engine names and engineer email addresses.
5. Nullable columns allow optional information to remain unspecified.

**End of Data Dictionary – ERD v1**