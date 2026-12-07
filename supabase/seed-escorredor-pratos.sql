-- ========================================================
-- SEED: Escorredor de Pratos 1 Andar com Porta Copos
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Fotos publicadas no bucket 'desapegos-fotos' (9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Escorredor de Pratos 1 Andar com Porta Copos',
  'Metal preto · Montável · Bandeja coletora',
  'Mobiliário',
  'mobiliario',
  'Cozinha',
  60.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Estrutura firme, pintura íntegra, sem ferrugem.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796657032546_escorredor_IMG_8759.jpg",
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796657034432_escorredor_IMG_8758.jpg"
  ]'::jsonb,
  E'Escorredor de pratos de um andar em metal preto, com porta-copos na parte de baixo: os copos e taças ficam de cabeça para baixo e escorrem direto na bandeja.\n\nÉ montável — as peças se encaixam e aparafusam, então dá para desmontar para limpar ou levar na mudança. Tem bandeja coletora removível, que você tira para jogar a água fora, e um suporte lateral onde fica a faca ou os talheres.\n\nCabe na bancada ao lado da pia e segura pratos, canecas e taças ao mesmo tempo.',
  '[
    {"key": "Tipo", "value": "Escorredor de pratos, 1 andar"},
    {"key": "Material", "value": "Metal pintado de preto"},
    {"key": "Estrutura", "value": "Montável, com porta-copos"},
    {"key": "Bandeja", "value": "Coletora removível"},
    {"key": "Estado", "value": "Bom estado, sem ferrugem"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Escorredor de Pratos 1 Andar com Porta Copos'
);
