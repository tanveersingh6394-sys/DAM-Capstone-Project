SELECT *
FROM candidates
LIMIT 10;

SELECT COUNT(*) AS total_candidates
FROM candidates;

SELECT hired, COUNT(*) AS candidate_count
FROM candidates
GROUP BY hired;

PRAGMA table_info(candidates);

SELECT *
FROM candidates
LIMIT 5;



CREATE TABLE candidates_clean AS
SELECT
    c1 AS candidate_id,
    c2 AS age,
    c3 AS education_level,
    c4 AS university_tier,
    c5 AS cgpa,
    c6 AS internships,
    c7 AS projects,
    c8 AS programming_languages,
    c9 AS certifications,
    c10 AS experience_years,
    c11 AS hackathons,
    c12 AS research_papers,
    c13 AS skills_score,
    c14 AS hired,
    c15 AS soft_skills_score,
    c16 AS resume_length_words,
    c17 AS company_type
FROM candidates
WHERE c1 != 'candidate_id';


SELECT *
FROM candidates_clean
LIMIT 5;


SELECT COUNT(*) AS total_candidates
FROM candidates_clean;

SELECT hired, COUNT(*) AS candidate_count
FROM candidates_clean
GROUP BY hired;


CREATE TABLE candidate_profile AS
SELECT candidate_id, age, education_level,
       university_tier, cgpa, experience_years,
       company_type, hired
FROM candidates_clean;


CREATE TABLE candidate_technical AS
SELECT candidate_id, internships, projects,
       programming_languages, certifications,
       hackathons, research_papers, skills_score,
       soft_skills_score
FROM candidates_clean;


SELECT *
FROM candidate_profile
INNER JOIN candidate_technical
ON candidate_profile.candidate_id =
   candidate_technical.candidate_id
LIMIT 10;

