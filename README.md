# Commercial IT Asset Management & Vulnerability Compliance Audit (SQL)

## 📌 Project Overview
This repository showcases an intermediate-to-advanced SQL data engineering and risk analytics workflow tailored for **Commercial GRC (Governance, Risk, and Compliance) and Management Consulting**. 

The project constructs an enterprise-grade Relational Database Management System (RDBMS) schema using **SQLite** and **DBeaver** to aggregate live technical telemetry, monitor infrastructure security postures, and perform automated compliance audits against corporate risk tolerance thresholds.

## 🛠️ Corporate Scenario & Business Challenge
Enterprise infrastructure cannot be secured effectively if asset footprints are unmapped. In this deployment scenario, a multinational firm requires a continuous monitoring solution to map technical assets to structural business departments, track explicit data classification tiers, and dynamically flag infrastructure vulnerabilities that threaten sensitive client and corporate data.

The project models three structurally conjoined relational entities:
1.  **`asset_departments`**: Establishes data classification tiers (`Public`, `Confidential`, `Restricted`).
2.  **`hardware_assets`**: Enforces strict operational data integrity boundaries (e.g., `UNIQUE` constraints on asset serial numbers to prevent physical duplicate injection).
3.  **`continuous_monitoring_logs`**: Houses streaming vulnerability patch metrics using Common Vulnerability Scoring System (CVSS) proxies.

## 📊 Phase 3: The GRC Compliance Audit Query
The core logic utilizes conditional multi-table inner joins and sorting parameters to isolate high-risk corporate assets matching two specific governance criteria:
*   Assets assigned a `Restricted` data classification tier (regardless of current vulnerability status) to ensure baseline governance visibility.
*   Any hardware asset exhibiting a CVSS vulnerability score exceeding a defined corporate tolerance threshold (`> 7.0`), signaling immediate insider threat or external border risk exposure.

### Technical Code Execution
```sql
SELECT 
    d.dept_name AS Business_Unit,
    d.data_classification AS Data_Sensitivity,
    h.asset_type AS Asset_Description,
    h.serial_number AS Asset_ID,
    m.vulnerability_score AS CVSS_Score,
    m.patch_compliance_status AS Remediation_Priority
FROM hardware_assets h
JOIN asset_departments d ON h.dept_id = d.dept_id
JOIN continuous_monitoring_logs m ON h.asset_id = m.asset_id
WHERE d.data_classification = 'Restricted' 
   OR m.vulnerability_score > 7.0
ORDER BY m.vulnerability_score DESC;
```

## 🛠️ Phase 4: Risk Remediation & Data Patching
To simulate a real-world Change Management ticket, a remediation query updates technical telemetry for a compromised perimeter firewall (Asset ID 4). Executing an `UPDATE` block reduces its high-risk CVSS score (`9.8`) to a secure baseline patch level (`0.5`) and updates its compliance flag to `Fully Patched`, demonstrating continuous service and risk mitigation visibility.

```sql
UPDATE continuous_monitoring_logs
SET vulnerability_score = 0.5,
    patch_compliance_status = 'Fully Patched',
    last_scan_date = '2026-05-17'
WHERE asset_id = 4;
```

## 📈 Commercial GRC Professional Competencies Demonstrated
*   **Relational Database Design**: Crafting schemas with automated tracking, identity keys, and structural relational integrity.
*   **Data-Driven Decision Making**: Translating low-level raw log telemetry into executive-level risk visibility matrices.
*   **Vulnerability Management Lifecycle**: Mapping technical system security findings directly to core business impact variables and financial asset risk management matrices.
