-- USERS
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    middle_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ROLES
CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT
);

-- USER_ROLES
CREATE TABLE user_roles (
    user_id INT REFERENCES users(id) ON DELETE CASCADE,
    role_id INT REFERENCES roles(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, role_id)
);

-- RESOURCES
CREATE TABLE resources (
    id SERIAL PRIMARY KEY,
    code VARCHAR(100) UNIQUE NOT NULL,
    description TEXT
);

-- PERMISSIONS
CREATE TABLE permissions (
    id SERIAL PRIMARY KEY,
    action VARCHAR(50) NOT NULL,
    resource_id INT REFERENCES resources(id) ON DELETE CASCADE
);

-- ROLE_PERMISSIONS
CREATE TABLE role_permissions (
    role_id INT REFERENCES roles(id) ON DELETE CASCADE,
    permission_id INT REFERENCES permissions(id) ON DELETE CASCADE,
    PRIMARY KEY (role_id, permission_id)
);

-- TEST DATA

INSERT INTO users (email, password_hash, first_name, last_name) VALUES
('admin@test.com', 'hashed_admin_password', 'Admin', 'User'),
('manager@test.com', 'hashed_manager_password', 'Manager', 'User'),
('user@test.com', 'hashed_user_password', 'Regular', 'User');

INSERT INTO roles (name, description) VALUES
('admin', 'Полный доступ'),
('manager', 'Чтение и изменение'),
('user', 'Только чтение');

INSERT INTO user_roles VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO resources (code, description) VALUES
('orders', 'Заказы'),
('documents', 'Документы');

INSERT INTO permissions (action, resource_id) VALUES
('create', 1),
('read', 1),
('update', 1),
('delete', 1),
('read', 2);

INSERT INTO role_permissions
SELECT 1, id FROM permissions;

INSERT INTO role_permissions
SELECT 2, id FROM permissions WHERE action IN ('read', 'create', 'update');

INSERT INTO role_permissions
SELECT 3, id FROM permissions WHERE action = 'read';