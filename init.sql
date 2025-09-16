CREATE TABLE actions (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO actions (action_type, description) VALUES 
('CREATE', 'Initial action created'),
('UPDATE', 'Action was updated'),
('DELETE', 'Action was deleted');
