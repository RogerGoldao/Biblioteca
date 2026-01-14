-- Migration: adicionar coluna `imagem` à tabela `produto`
-- Backup recomendado antes de executar: faça dump do banco.

-- Opção A: MySQL 8+ (suporta IF NOT EXISTS)
ALTER TABLE produto
  ADD COLUMN IF NOT EXISTS imagem VARCHAR(255) DEFAULT '',
  ADD COLUMN IF NOT EXISTS arquivo_pdf VARCHAR(255) DEFAULT '';

-- Opção B: Para versões mais antigas do MySQL, descomente e execute apenas se a coluna não existir:
-- ALTER TABLE produto ADD COLUMN imagem VARCHAR(255) DEFAULT '';

-- Garanta que linhas existentes não fiquem nulas:
UPDATE produto SET imagem = '' WHERE imagem IS NULL;
UPDATE produto SET arquivo_pdf = '' WHERE arquivo_pdf IS NULL;

-- Observações:
-- - Ajuste o tamanho do VARCHAR conforme necessário.
-- - Após executar, reinicie a aplicação se necessário para refletir mudanças.
-- - Se a sua RDBMS não for MySQL, adapte a sintaxe (por exemplo, PostgreSQL permite "ADD COLUMN IF NOT EXISTS").

-- Fim da migração
