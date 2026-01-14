-- Migration: adicionar campos de livro a tabela `produto`
-- Campos adicionados: `autor` VARCHAR(150), `quantidade` INT
-- Recomenda-se fazer backup antes de executar.

ALTER TABLE produto
  ADD COLUMN autor VARCHAR(150),
  ADD COLUMN quantidade INT DEFAULT 0;

-- Copia valor atual de `estoque` para `quantidade` para preservar informação
UPDATE produto SET quantidade = estoque;

-- Após validação, pode-se remover a coluna `estoque` se desejado.
-- ALTER TABLE produto DROP COLUMN estoque;

-- Fim da migração
