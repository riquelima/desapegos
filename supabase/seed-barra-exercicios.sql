-- ========================================================
-- SEED: Barra para Exercícios em Casa
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Foto publicada no bucket 'desapegos-fotos' (1440x2560, 9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Barra para Exercícios em Casa',
  'Barra fixa / treino com peso do corpo',
  'Esporte & Lazer',
  'lazer',
  'Fitness',
  50.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Estrutura firme, sem pontos de ferrugem.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796658153233_barra_exercicios_IMG_8779_9x16.jpg"
  ]'::jsonb,
  E'Barra para treinar em casa: dá para fazer barra fixa, flexão e outros exercícios usando o próprio peso do corpo, sem precisar de academia.\n\nInstala com firmeza e aguenta o peso do corpo em uso normal. Fácil de guardar quando não está em uso.\n\nSeminovo, em bom estado, exatamente como nas fotos.',
  '[
    {"key": "Tipo", "value": "Barra para exercícios"},
    {"key": "Uso", "value": "Barra fixa, flexão e treino com peso do corpo"},
    {"key": "Estado", "value": "Seminovo, bom estado"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Barra para Exercícios em Casa'
);
