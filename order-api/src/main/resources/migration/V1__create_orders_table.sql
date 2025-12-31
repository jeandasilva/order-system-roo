-- V1__create_orders_table.sql

-- Por que UUID? Evita enumeração de pedidos por concorrentes e colisão em sistemas distribuídos.
CREATE TABLE orders (
    id UUID PRIMARY KEY,
    customer_id VARCHAR(255) NOT NULL,
    total_amount DECIMAL(19, 2) NOT NULL, -- DECIMAL para dinheiro. Nunca use FLOAT/DOUBLE.
    status VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    version BIGINT -- Coluna vital para o Hibernate gerenciar concorrência (Optimistic Locking)
);

-- Índices: Consultas sem índice matam a performance do banco.
-- Índice para histórico do cliente
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
-- Índice para buscar pedidos por status (útil para relatórios)
CREATE INDEX idx_orders_status ON orders(status);