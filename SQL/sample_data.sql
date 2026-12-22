INSERT INTO students (name, email, age)
VALUES
    ('Alice Martin', 'alice.martin@example.com', 20),
    ('Youssef Benali', 'youssef.benali@example.com', 22),
    ('Sara Dubois', 'sara.dubois@example.com', 19)
ON CONFLICT (email) DO NOTHING;

