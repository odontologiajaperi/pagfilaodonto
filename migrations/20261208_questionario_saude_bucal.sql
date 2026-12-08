-- Questionário de Saúde Bucal — migration aditiva
-- Não altera registros existentes, posições, vagas, status ou triggers da fila.
-- As colunas permanecem nullable para preservar cadastros anteriores ao questionário.

BEGIN;

ALTER TABLE public.pacientes
  ADD COLUMN IF NOT EXISTS q1_dor_espontanea boolean,
  ADD COLUMN IF NOT EXISTS q2_limitacao_alimentar_mastigacao boolean,
  ADD COLUMN IF NOT EXISTS q3_aumento_volume_facial boolean,
  ADD COLUMN IF NOT EXISTS q4_febre_origem_dentaria_48h boolean,
  ADD COLUMN IF NOT EXISTS q5_dente_quebrado boolean,
  ADD COLUMN IF NOT EXISTS q6_dente_aberto boolean,
  ADD COLUMN IF NOT EXISTS q9_necessidade_especial_laudo boolean,
  ADD COLUMN IF NOT EXISTS q10_tratamento_medico_adequacao_bucal boolean;

ALTER TABLE public.gestantes
  ADD COLUMN IF NOT EXISTS q1_dor_espontanea boolean,
  ADD COLUMN IF NOT EXISTS q2_limitacao_alimentar_mastigacao boolean,
  ADD COLUMN IF NOT EXISTS q3_aumento_volume_facial boolean,
  ADD COLUMN IF NOT EXISTS q4_febre_origem_dentaria_48h boolean,
  ADD COLUMN IF NOT EXISTS q5_dente_quebrado boolean,
  ADD COLUMN IF NOT EXISTS q6_dente_aberto boolean,
  ADD COLUMN IF NOT EXISTS q9_necessidade_especial_laudo boolean,
  ADD COLUMN IF NOT EXISTS q10_tratamento_medico_adequacao_bucal boolean;

COMMENT ON COLUMN public.pacientes.q1_dor_espontanea IS 'Questionário de saúde bucal: dor espontânea, recorrente ou persistente.';
COMMENT ON COLUMN public.pacientes.q2_limitacao_alimentar_mastigacao IS 'Questionário de saúde bucal: limitação para se alimentar ou mastigar.';
COMMENT ON COLUMN public.pacientes.q3_aumento_volume_facial IS 'Questionário de saúde bucal: aumento de volume facial por causa dentária.';
COMMENT ON COLUMN public.pacientes.q4_febre_origem_dentaria_48h IS 'Questionário de saúde bucal: febre de origem dentária nas últimas 48 horas.';
COMMENT ON COLUMN public.pacientes.q5_dente_quebrado IS 'Questionário de saúde bucal: existência de dente quebrado.';
COMMENT ON COLUMN public.pacientes.q6_dente_aberto IS 'Questionário de saúde bucal: existência de dente aberto.';
COMMENT ON COLUMN public.pacientes.q9_necessidade_especial_laudo IS 'Declaração de necessidade especial comprovada por laudo médico; nenhum laudo é armazenado.';
COMMENT ON COLUMN public.pacientes.q10_tratamento_medico_adequacao_bucal IS 'Questionário de saúde bucal: tratamento médico que exige adequação do meio bucal.';

COMMENT ON COLUMN public.gestantes.q1_dor_espontanea IS 'Questionário de saúde bucal: dor espontânea, recorrente ou persistente.';
COMMENT ON COLUMN public.gestantes.q2_limitacao_alimentar_mastigacao IS 'Questionário de saúde bucal: limitação para se alimentar ou mastigar.';
COMMENT ON COLUMN public.gestantes.q3_aumento_volume_facial IS 'Questionário de saúde bucal: aumento de volume facial por causa dentária.';
COMMENT ON COLUMN public.gestantes.q4_febre_origem_dentaria_48h IS 'Questionário de saúde bucal: febre de origem dentária nas últimas 48 horas.';
COMMENT ON COLUMN public.gestantes.q5_dente_quebrado IS 'Questionário de saúde bucal: existência de dente quebrado.';
COMMENT ON COLUMN public.gestantes.q6_dente_aberto IS 'Questionário de saúde bucal: existência de dente aberto.';
COMMENT ON COLUMN public.gestantes.q9_necessidade_especial_laudo IS 'Declaração de necessidade especial comprovada por laudo médico; nenhum laudo é armazenado.';
COMMENT ON COLUMN public.gestantes.q10_tratamento_medico_adequacao_bucal IS 'Questionário de saúde bucal: tratamento médico que exige adequação do meio bucal.';

COMMIT;
