-- Phase 3: Commercial GRC Compliance & Vulnerability Audit
-- Identifies critical assets with high vulnerability scores exposing restricted data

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
