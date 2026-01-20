-- STORYTELLING
-- KPI: Taxa de Ocupação de Leitos(%)
SELECT 
    CONCAT(ROUND((SUM(patients_admitted) / SUM(available_beds)) * 100,
                    2),
            '%') AS TAXA_OCUPACAO
FROM
    health.services_weekly;


SELECT 
	month AS Mês,
    CONCAT(ROUND((SUM(patients_admitted) / SUM(available_beds)) * 100,
                    2),
            '%') AS TAXA_OCUPACAO
FROM
    health.services_weekly
GROUP BY 1;
    
-- Taxa de Ocupação de Leito por Setor

SELECT 
    UPPER(service) AS Setor,
    CONCAT(ROUND((SUM(patients_admitted) / SUM(available_beds)) * 100,
                    2),
            '%') AS taxa_ocupacao_percentual
FROM
    health.services_weekly
GROUP BY 1
ORDER BY taxa_ocupacao_percentual DESC; 

-- Avaliação Média do Serviços NPS (Net Promoter Score)

SELECT 
    ROUND(AVG(satisfaction), 2) AS Avaliação_media
FROM
    health.patients;

SELECT 
    service AS Setor,
    ROUND(AVG(satisfaction), 2) AS Avaliação_media
FROM
    health.patients
GROUP BY 1
ORDER BY 2 DESC;


-- KPI: TEMPO MÉDIO DE INTERNAÇÃO (LOS 

	SELECT 
		ROUND(AVG(DATEDIFF(departure_date, arrival_date)),
				2) AS TEMPO_MEDIO_INTERNACAO
	FROM
		health.patients;

-- LOS por Setor

SELECT 
    service,
    ROUND(AVG(DATEDIFF(departure_date, arrival_date)),
            2) AS TEMPO_MEDIO_INTERNACAO
FROM
    health.patients
GROUP BY 1
ORDER BY 1 DESC;
 

-- LOS por Faixa Etaria 
SELECT 
    CASE
        WHEN age BETWEEN 0 AND 12 THEN '0-12 (Criança)'
        WHEN age BETWEEN 13 AND 17 THEN '13-17 (Adolescente)'
        WHEN age BETWEEN 18 AND 29 THEN '18-29 (Jovem Adulto)'
        WHEN age BETWEEN 30 AND 44 THEN '30-44 (Adulto)'
        WHEN age BETWEEN 45 AND 59 THEN '45-59 (Meia-idade)'
        WHEN age BETWEEN 60 AND 89 THEN '60-89 (Idoso)'
        ELSE 'Idade Inválida'
    END AS faixa_etaria,
    COUNT(DATEDIFF(departure_date, arrival_date)) AS dias_internacao
FROM
    health.patients
GROUP BY 1
ORDER BY 2 DESC;

/*
	Entendo o diagnostico dos pacientes internados
*/
-- Pacientes internados por diagnostico
SELECT
    event AS diagnostico,
    SUM(patients_admitted) AS qte_internacoes,
    ROUND(
        SUM(patients_admitted) 
        / (SELECT SUM(patients_admitted) FROM health.services_weekly) * 100,
        2
    ) AS proporcao_pct
FROM health.services_weekly
GROUP BY event
ORDER BY qte_internacoes DESC;

-- Quantidade de pacientes internados por setor sem diagnostico

SELECT 
    service AS Setor,
    SUM(patients_admitted) AS qte_internacoes,
    ROUND(SUM(patients_admitted) / (SELECT 
                    SUM(patients_admitted)
                FROM
                    health.services_weekly) * 100,
            2) AS proporcao_pct
FROM
    health.services_weekly
WHERE
    event = 'none'
GROUP BY 1
ORDER BY qte_internacoes DESC;

/*
	Distribuição de profissionais em cada setor
*/

SELECT 
    role AS Cargo, COUNT(DISTINCT staff_id) AS Qte_prof
FROM
    health.staff
GROUP BY 1
ORDER BY 2 DESC;

-- Quantidade de profissional por cargo alocado na Emergência

SELECT 
    role AS Cargo, COUNT(DISTINCT staff_id) AS Qte_prof
FROM
    health.staff
WHERE
    service = 'emergency'
GROUP BY 1
ORDER BY 2 DESC;

-- Quantidade de profissionais por setor

SELECT 
    service AS Setor, COUNT(distinct staff_id) AS Qte_prof
FROM
    health.staff
GROUP BY 1
ORDER BY 2 DESC;
