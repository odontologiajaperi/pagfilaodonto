BEGIN;

-- O formulário público foi encerrado. A vinculação de documentos a pedidos antigos
-- continua sendo tratada pela equipe; a RPC não deve mais estar disponível ao público.
REVOKE EXECUTE ON FUNCTION public.vincular_documento_remarcacao(uuid, text, text, text, integer)
  FROM PUBLIC, anon, authenticated;

COMMIT;
