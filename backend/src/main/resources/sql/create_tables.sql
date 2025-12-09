-- Create api_project table
CREATE TABLE api_project (
    id VARCHAR(36) PRIMARY KEY,
    app_id VARCHAR(50) NOT NULL,
    project_name VARCHAR(100) NOT NULL,
    description CLOB,
    created_by VARCHAR(50) NOT NULL,
    created_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(50),
    updated_time TIMESTAMP
);

-- Create api_request table
CREATE TABLE api_request (
    id VARCHAR(36) PRIMARY KEY,
    app_id VARCHAR(50) NOT NULL,
    project_id VARCHAR(36) NOT NULL,
    api_name VARCHAR(100) NOT NULL,
    api_url VARCHAR(255) NOT NULL,
    http_method VARCHAR(10) NOT NULL,
    request_headers CLOB,
    request_body CLOB,
    description CLOB,
    created_by VARCHAR(50) NOT NULL,
    created_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(50),
    updated_time TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES api_project(id) ON DELETE CASCADE
);

-- Create api_test_case table
CREATE TABLE api_test_case (
    id VARCHAR(36) PRIMARY KEY,
    api_id VARCHAR(36) NOT NULL,
    test_case_name VARCHAR(100) NOT NULL,
    test_data CLOB,
    expected_result CLOB,
    is_enabled BOOLEAN DEFAULT TRUE,
    created_by VARCHAR(50) NOT NULL,
    created_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(50),
    updated_time TIMESTAMP,
    FOREIGN KEY (api_id) REFERENCES api_request(id) ON DELETE CASCADE
);

-- Create api_call_log table
CREATE TABLE api_call_log (
    id VARCHAR(36) PRIMARY KEY,
    api_id VARCHAR(36) NOT NULL,
    test_case_id VARCHAR(36),
    request_params CLOB,
    actual_result CLOB,
    status_code INTEGER,
    response_time INTEGER,
    call_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (api_id) REFERENCES api_request(id) ON DELETE CASCADE,
    FOREIGN KEY (test_case_id) REFERENCES api_test_case(id) ON DELETE CASCADE
);

-- Create api_environment table
CREATE TABLE api_environment (
    id VARCHAR(36) PRIMARY KEY,
    app_id VARCHAR(50) NOT NULL,
    env_name VARCHAR(100) NOT NULL,
    env_desc VARCHAR(255),
    base_url VARCHAR(255) NOT NULL,
    is_default INTEGER DEFAULT 0,
    priority INTEGER DEFAULT 10,
    created_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_time TIMESTAMP
);