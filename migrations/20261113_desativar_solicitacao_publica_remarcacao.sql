BEGIN;

-- Encerrar novos pedidos pelo cliente público. Os pedidos já gravados permanecem intactos.
REVOKE EXECUTE ON FUNCTION public.solicitar_remarcacao(text, text, text, text, date, text)
  FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.solicitar_remarcacao(text, text, text, text)
  FROM PUBLIC, anon, authenticated;

-- Impedir que clientes públicos continuem enviando anexos ao bucket de remarcação.
DROP POLICY IF EXISTS "Permitir envio controlado de documentos de remarcacao"
  ON storage.objects;

-- Não revogar listar/processar/editar pedidos: o painel interno existente continua disponível.
COMMIT;
