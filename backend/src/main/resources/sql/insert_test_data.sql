-- Insert test APIProject entry
INSERT INTO api_project (id, app_id, project_name, description, created_by)
VALUES ('550e8400-e29b-41d4-a716-446655440000', 'APP_001', '卡片交易系统', '卡片交易历史管理系统', 'admin');

-- Insert test APIRequest entry for card trade history API
INSERT INTO api_request (id, app_id, project_id, api_name, api_url, http_method, request_headers, request_body, description, created_by)
VALUES ('550e8400-e29b-41d4-a716-446655440001', 'APP_001', '550e8400-e29b-41d4-a716-446655440000', '获取卡片交易历史', 'http://localhost:8080/api/card/trade-history/all', 'GET', '{"Content-Type": "application/json"}', '', '查询所有卡片交易历史', 'admin');

-- Insert test ApiTestCase entry for the API
INSERT INTO api_test_case (id, api_id, test_case_name, test_data, expected_result, is_enabled, created_by)
VALUES ('550e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', '测试获取所有交易历史', '', '{"success": true}', true, 'admin');