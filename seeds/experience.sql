-- Seed: experience
-- Run: psql $NEON_DATABASE_URL -f seeds/experience.sql
-- ON CONFLICT (company, role, start_date) DO UPDATE: upsert — safe to re-run.
-- bullets is JSONB array of strings — each bullet is one self-contained achievement.
-- display_order = 1 is most recent.

INSERT INTO experience (company, role, location, start_date, end_date, is_current, description, bullets, display_order) VALUES
(
    'University of Wisconsin-Madison',
    'Teaching Assistant',
    'Madison, Wisconsin',
    '2026-09-02',
    NULL,
    TRUE,
    'Teaching assistant for CS 574, Data Management for Data Science (150+ students).',
    '[
        "Hold office hours, answer questions on Piazza, grade assignments and proctor exams for 150+ students across SQL, MongoDB, Elasticsearch and ETL design",
        "Designed and shipped an Elasticsearch course project that seeds each student''s dataset from their user ID, so every student gets unique data and answers",
        "Added per-request logging to the project, used to debug student issues and detect cheating"
    ]'::jsonb,
    3
),
(
    'Uber',
    'Software Engineer Intern',
    'Sunnyvale, California',
    '2026-05-11',
    '2026-07-31',
    FALSE,
    'Summer 2026 internship on Uber''s Customer Obsession org.',
    '[
        "Architected a self-service configuration approval platform in Go and MySQL. It is used in production by 19 Uber services across 37 config types, and teams can onboard a new config type without a code deploy.",
        "Replaced a 1–2 day email approval loop with one-click review, adding an append-only audit trail of every promoted change and per-config-type role-based access control, where the old process had neither.",
        "Built 14 gRPC RPCs covering the full draft, review, approve and go-live lifecycle. Promotion runs in a single MySQL transaction with row locking (SELECT … FOR UPDATE), so concurrent approvals can''t race, and a config change that used to need a ~4-hour deploy is now one API call.",
        "Designed the APIs to be called by AI agents safely: an agent can propose a change, but a human must approve it, self-approval is blocked, and typed errors tell the caller exactly why a request failed.",
        "Made approvals and review comments race-free with conditional SQL writes (JSON_SET and JSON_ARRAY_APPEND guarded by a status check) instead of read-modify-write, and froze immutable fields when a draft is edited.",
        "Built a Claude Code skill that automates the change-testing routine: spin up a fresh environment, then send requests to the APIs to verify the change. 5 teammates adopted it.",
        "Designed the 7-table MySQL schema and shipped 60+ diffs, stacked repository → mapper → controller → handler for easier review, with unit tests at every layer (sqlmock, generated mocks)."
    ]'::jsonb,
    1
),
(
    'Uber',
    'Software Engineer Intern',
    'Hyderabad, India',
    '2024-07-01',
    '2025-06-30',
    FALSE,
    'Backend engineering on Uber''s AI Solutions org — knowledge work marketplace and developer tooling.',
    '[
        "Worked on the development team for Uber AI Solutions'' knowledge-work marketplace, which connects experts to data annotation and AI training tasks. Built to diversify Uber''s revenue, it launched in 30 countries in June 2025.",
        "Implemented a rate-card system in Java Spring Boot (MVC) and built gRPC APIs to integrate it with other marketplace services.",
        "Built a Kafka-based notification engine with rule-based cadence scheduling, improving the customer retention funnel by 3x.",
        "Built a debug tool with 7 automated checks for recurring issues, reducing developer dependency on those issues by 80%."
    ]'::jsonb,
    2
),
(
    'University of Saskatchewan',
    'Mitacs Research Intern',
    'Saskatoon, SK, Canada',
    '2023-05-01',
    '2023-08-31',
    FALSE,
    'Biomedical data analysis and database engineering under Prof. Jaswant Singh.',
    '[
        "Collaborated with Prof. Jaswant Singh (biomedical sciences) on cattle health and reproduction data analysis",
        "Automated daily cattle weighing via RFID-based (Radio Frequency Identification) data collection and analysis system — saved 3,000+ hours/year of manual work",
        "Revamped cattle management database with 6,600+ entries — achieved 90% faster queries via optimized genealogy links and indexing"
    ]'::jsonb,
    4
),
(
    'Indian Institute of Technology, Ropar',
    'Research Intern',
    'Ropar, Punjab, India',
    '2022-07-01',
    '2022-09-30',
    FALSE,
    'ML for IoT-based cattle health monitoring under faculty supervision.',
    '[
        "Trained and evaluated ML models (machine learning classification algorithms) for cattle health monitoring using farm-based IoT sensor data",
        "Analyzed 4,000+ data points for cattle behavior prediction including movement patterns and estrus detection"
    ]'::jsonb,
    5
),
(
    'MapmyIndia',
    'Software Intern',
    'New Delhi, India',
    '2022-05-01',
    '2022-07-31',
    FALSE,
    'Web application development using mapping APIs and routing algorithms.',
    '[
        "Built a web app for delivery executives using the Traveling Salesman Problem (TSP) algorithm for optimal multi-stop trip routing",
        "Integrated an interactive map API (HTML, CSS, JavaScript) with dynamic resizing and custom marker placement features"
    ]'::jsonb,
    6
)
ON CONFLICT (company, role, start_date) DO UPDATE
    SET location      = EXCLUDED.location,
        description   = EXCLUDED.description,
        bullets       = EXCLUDED.bullets,
        end_date      = EXCLUDED.end_date,
        is_current    = EXCLUDED.is_current,
        display_order = EXCLUDED.display_order,
        updated_at    = NOW();
