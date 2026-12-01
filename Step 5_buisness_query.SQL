--Which Policy Type Makes the Most Money?

WITH revenue AS (
    SELECT
        p.policy_type,
        SUM(pay.amount) revenue
    FROM staging.policies p
    JOIN staging.payments pay
        ON p.policy_id = pay.policy_id
    GROUP BY p.policy_type
),
claims AS (
    SELECT
        p.policy_type,
        SUM(c.claim_amount) claim_cost
    FROM staging.policies p
    JOIN staging.claims c
        ON p.policy_id = c.policy_id
    WHERE c.status='Approved'
    GROUP BY p.policy_type
)

SELECT
    r.policy_type,
    r.revenue,
    COALESCE(c.claim_cost,0) claim_cost,
    r.revenue - COALESCE(c.claim_cost,0) profit
FROM revenue r
LEFT JOIN claims c
ON r.policy_type=c.policy_type
ORDER BY profit DESC;

-- which country has the highest number of claims?

SELECT
    cu.country,
    COUNT(cl.claim_id) total_claims,
    SUM(cl.claim_amount) total_claim_amount
FROM staging.customers cu
JOIN staging.policies p
    ON cu.customer_id=p.customer_id
JOIN staging.claims cl
    ON p.policy_id=cl.policy_id
GROUP BY cu.country
ORDER BY total_claim_amount DESC;

--Top 20 customers with the highest total claim amounts

SELECT
    cu.customer_id,
    SUM(cl.claim_amount) total_claims
FROM staging.customers cu
JOIN staging.policies p
    ON cu.customer_id=p.customer_id
JOIN staging.claims cl
    ON p.policy_id=cl.policy_id
GROUP BY cu.customer_id
ORDER BY total_claims DESC
LIMIT 20;

-- claim approval rate 
SELECT
    status,
    COUNT(*) total_claims,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER(),
        2
    ) percentage
FROM staging.claims
GROUP BY status;

-- most common payment method used by customers
SELECT
    method,
    COUNT(*) total_payments,
    SUM(amount) total_amount
FROM staging.payments
GROUP BY method
ORDER BY total_amount DESC;

--Average premium by policy type
SELECT
    policy_type,
    ROUND(AVG(premium),2) avg_premium
FROM staging.policies
GROUP BY policy_type
ORDER BY avg_premium DESC;

-- which age group has the highest number of claims?
SELECT
CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 55 THEN '46-55'
    WHEN age BETWEEN 56 AND 65 THEN '56-65'
    ELSE '66+'
END age_group,
SUM(cl.claim_amount) total_claims
FROM staging.customers cu
JOIN staging.policies p
ON cu.customer_id=p.customer_id
JOIN staging.claims cl
ON p.policy_id=cl.policy_id
GROUP BY age_group
ORDER BY total_claims DESC;

--Branch perfrormance based on Rating
SELECT
    branch,
    COUNT(*) total_agents,
    ROUND(AVG(rating),2) avg_rating
FROM staging.agents
GROUP BY branch
ORDER BY avg_rating DESC;