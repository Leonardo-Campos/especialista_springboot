-- Indexes for oauth2_authorization_consent
-- Supports: WHERE principal_name = ? (custom query in JdbcOAuth2AuthorizationQueryService.LIST_AUTHORIZED_CLIENTS)
-- The composite PK (registered_client_id, principal_name) cannot be used for principal_name-only lookups
CREATE INDEX idx_oauth2_auth_consent_principal_name ON oauth2_authorization_consent (principal_name);

-- Indexes for oauth2_authorization
-- Supports: WHERE state = ? (JdbcOAuth2AuthorizationService.STATE_FILTER and UNKNOWN_TOKEN_TYPE_FILTER)
CREATE INDEX idx_oauth2_authorization_state ON oauth2_authorization (state);

-- Supports: WHERE principal_name = ? AND registered_client_id = ? (JdbcOAuth2AuthorizationQueryService.LIST_AUTHORIZATIONS_QUERY)
-- Also benefits JOIN on registered_client_id
CREATE INDEX idx_oauth2_authorization_principal_client ON oauth2_authorization (principal_name, registered_client_id);

-- Indexes for oauth2_registered_client
-- Supports: WHERE client_id = ? (JdbcRegisteredClientRepository.findByClientId and assertUniqueIdentifiers)
CREATE INDEX idx_oauth2_registered_client_client_id ON oauth2_registered_client (client_id);

-- Supports: WHERE client_secret = ? (JdbcRegisteredClientRepository.assertUniqueIdentifiers)
CREATE INDEX idx_oauth2_registered_client_client_secret ON oauth2_registered_client (client_secret);
