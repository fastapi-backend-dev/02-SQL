-- ALTER TABLE steps

-- 1. director_account_name to VARCHAR(30)
-- 2. drop the default on last_name
-- 3. add the constraint not null to last name
-- 4. add the column email of data type VARCHAR(40)
-- 5. rename the director_account_name to account_name
-- 6. rename the table from director to directors


-- 1. director_account_name to VARCHAR(30)
ALTER TABLE director
ALTER COLUMN director_account_name TYPE VARCHAR(30);


-- 2. drop the default on last_name
ALTER TABLE director
ALTER COLUMN last_name DROP DEFAULT;


-- 3. add the constraint not null to last name
ALTER TABLE director
ALTER COLUMN last_name SET NOT NULL;


-- 4. add the column email of data type VARCHAR(40)
ALTER TABLE director
ADD email VARCHAR(50);


-- 5. rename the director_account_name to account_name
ALTER TABLE director
RENAME COLUMN director_account_name TO account_name;

-- 6. rename the table from director to directors
ALTER TABLE director
RENAME  TO directors;