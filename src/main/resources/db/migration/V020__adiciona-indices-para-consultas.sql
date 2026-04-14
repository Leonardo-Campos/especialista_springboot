-- =====================================================================
-- Indexes for recently added OAuth2 tables (V016, V017, V019)
-- =====================================================================

-- oauth2_authorization: queried by registered_client_id in JOINs and lookups
CREATE INDEX idx_oauth2_authorization_reg_client_id
    ON oauth2_authorization (registered_client_id);

-- oauth2_authorization: queried by principal_name in authorization lookups
CREATE INDEX idx_oauth2_authorization_principal_name
    ON oauth2_authorization (principal_name);

-- oauth2_authorization: queried by state during authorization code flow
CREATE INDEX idx_oauth2_authorization_state
    ON oauth2_authorization (state(255));

-- oauth2_registered_client: looked up by client_id in every OAuth2 flow
CREATE INDEX idx_oauth2_registered_client_client_id
    ON oauth2_registered_client (client_id);

-- =====================================================================
-- Indexes for core application tables
-- =====================================================================

-- pedido: filtered by status in VendaQueryServiceImpl (WHERE status IN ...)
CREATE INDEX idx_pedido_status
    ON pedido (status);

-- pedido: filtered by data_criacao range in PedidoSpecs and VendaQueryServiceImpl
CREATE INDEX idx_pedido_data_criacao
    ON pedido (data_criacao);

-- usuario: looked up by email in UsuarioRepository.findByEmail
CREATE INDEX idx_usuario_email
    ON usuario (email);

-- cozinha: looked up by nome in CozinhaRepository.findByNome
CREATE INDEX idx_cozinha_nome
    ON cozinha (nome);

-- restaurante: filtered by nome in consultarPorNome, findFirstByNomeContaining
CREATE INDEX idx_restaurante_nome
    ON restaurante (nome);

-- restaurante: filtered by taxa_frete in findByTaxaFreteBetween and comFreteGratis spec
CREATE INDEX idx_restaurante_taxa_frete
    ON restaurante (taxa_frete);

-- produto: filtered by restaurante_id + ativo in ProdutoRepository.findAtivosByRestaurante
CREATE INDEX idx_produto_restaurante_ativo
    ON produto (restaurante_id, ativo);
