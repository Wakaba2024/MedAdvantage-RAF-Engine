# MedAdvantage RAF Engine (dbt + PostgreSQL)

## Problem Statement
Healthcare organizations need a reliable way to transform messy clinical and pharmacy data into meaningful **risk scores** that reflect patient disease burden for financial forecasting and care management.  
This project simulates a **Medicare Advantage Risk Adjustment Factor (RAF) engine** using synthetic data to demonstrate how raw member, medical, and pharmacy data can be transformed through a modern analytics pipeline into **member-level annual risk scores** using **HCC and RxHCC mappings**.

---

## Project Objectives
- Load raw synthetic healthcare data into PostgreSQL  
- Build a modern analytics pipeline using **dbt**  
- Apply **HCC and RxHCC mappings**  
- Generate **member-level annual risk scores**  
- Demonstrate real-world healthcare analytics modeling for portfolio use  

---

## Methods & Tools

### Tools Used
- **Database:** PostgreSQL  
- **Transformation Tool:** dbt Core  
- **Client Tool:** DBeaver  
- **Language:** SQL  
- **Environment:** Python virtual environment (venv)

### Methods Applied
- ELT modeling (Extract → Load → Transform)
- Dimensional modeling (member + claim fact tables)
- Clinical code mapping (ICD → HCC, NDC → RxHCC)
- Aggregation logic for risk scoring
- Layered transformation architecture (staging → core → marts)

---

## Database Structure

### Schemas

| Schema | Purpose |
|--------|---------|
| med_project | Raw data + mapping tables |
| analytics | Staging, core, and marts models |

---

### Raw Tables (`med_project`)
- `raw_members`
- `raw_medical_claims`
- `raw_pharmacy_claims`
- `icd_to_hcc`
- `ndc_to_rxhcc`

---

### dbt Models (`analytics`)

#### Staging Layer
- `stg_members`
- `stg_medical_claims`
- `stg_pharmacy_claims`

#### Core Layer
- `core_members`
- `core_medical_claims`
- `core_pharmacy_claims`

#### Mart Layer
- `member_hccs`
- `member_risk_scores`

---

## Data Flow Diagram (Logical)

```
CSV Files
   │
   ▼
PostgreSQL (med_project schema)
   ├── raw_members
   ├── raw_medical_claims
   ├── raw_pharmacy_claims
   ├── icd_to_hcc
   └── ndc_to_rxhcc
   │
   ▼
dbt Staging (analytics schema)
   ├── stg_members
   ├── stg_medical_claims
   └── stg_pharmacy_claims
   │
   ▼
dbt Core
   ├── core_members
   ├── core_medical_claims
   └── core_pharmacy_claims
   │
   ▼
dbt Marts
   ├── member_hccs
   └── member_risk_scores
   │
   ▼
Analytics & Reporting (Power BI / Tableau / SQL)
```

---

## Risk Score Logic

```
risk_score = 1.0 + total_hcc_weight + total_rxhcc_weight
```

---

## Results & Key Takeaways

### Results
- Fully functional end-to-end healthcare analytics pipeline
- Final analytical dataset: `analytics.member_risk_scores`
- Data ready for BI visualization and reporting

### Key Takeaways
- dbt simplifies analytics engineering workflows
- Reference tables enable healthcare-grade modeling
- Layered transformations improve maintainability
- Data quality issues can be systematically handled with staging models

---

## Key Challenges & How They Were Solved

- **PostgreSQL COPY permission errors** → Solved using DBeaver client-side import  


- **Cross-database reference errors** → Fixed by aligning dbt profile database  
- **Date parsing errors** → Fixed using `to_date()`  
- **dbt semicolon syntax errors** → Removed semicolons from models  
- **Source configuration mismatches** → Corrected schema references in `src_raw.yml`  

---

