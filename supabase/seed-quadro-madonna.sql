-- ========================================================
-- SEED: Quadro Madonna
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Foto publicada no bucket 'desapegos-fotos' (1440x2560, 9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Quadro Madonna',
  'Pronto para pendurar',
  'Decoração',
  'decor',
  'Quadro',
  40.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Sem riscos ou manchas na imagem.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796658055141_quadro_madonna_IMG_8780_9x16.jpg"
  ]'::jsonb,
  E'Quadro decorativo da Madonna para pendurar na parede: dá vida a um canto da sala, do quarto ou do corredor sem ocupar espaço.\n\nVai exatamente como está nas fotos.',
  '[
    {"key": "Tipo", "value": "Quadro decorativo"},
    {"key": "Tema", "value": "Madonna"},
    {"key": "Estado", "value": "Seminovo, bom estado"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Quadro Madonna'
);
