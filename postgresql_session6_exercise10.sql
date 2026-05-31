CREATE TABLE OldCustomers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE NewCustomers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO
    OldCustomers (name, city)
VALUES
    ('Nguyen Van A', 'Ha Noi'),
    ('Tran Thi B', 'Da Nang'),
    ('Le Van C', 'Ho Chi Minh'),
    ('Pham Minh D', 'Ha Noi'),
    ('Hoang Thi E', 'Hai Phong');

INSERT INTO
    NewCustomers (name, city)
VALUES
    ('Tran Thi B', 'Da Nang'),
    ('Le Van C', 'Ho Chi Minh'),
    ('Phan Van F', 'Ha Noi'),
    ('Vu Thi G', 'Ho Chi Minh'),
    ('Do Hoang H', 'Ho Chi Minh');

SELECT
    name,
    city
FROM
    OldCustomers
UNION
SELECT
    name,
    city
FROM
    NewCustomers;

SELECT
    name,
    city
FROM
    OldCustomers
INTERSECT
SELECT
    name,
    city
FROM
    NewCustomers;

SELECT
    city,
    COUNT(name)
FROM
    (
        SELECT
            name,
            city
        FROM
            OldCustomers
        UNION
        ALL
        SELECT
            name,
            city
        FROM
            NewCustomers
    )
GROUP BY
    city;

SELECT
    city,
    COUNT(name) AS total_customers
FROM
    (
        SELECT
            name,
            city
        FROM
            OldCustomers
        UNION
        ALL
        SELECT
            name,
            city
        FROM
            NewCustomers
    ) AS AllCustomers
GROUP BY
    city
HAVING
    COUNT(name) = (
        SELECT
            MAX(customer_count)
        FROM
            (
                SELECT
                    city,
                    COUNT(name) AS customer_count
                FROM
                    (
                        SELECT
                            name,
                            city
                        FROM
                            OldCustomers
                        UNION
                        ALL
                        SELECT
                            name,
                            city
                        FROM
                            NewCustomers
                    )
                GROUP BY
                    city
            )
    );
