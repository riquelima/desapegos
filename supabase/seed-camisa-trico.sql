-- ========================================================
-- SEED: Camisa Tricô Canelada AXEPEAR
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Foto publicada no bucket 'desapegos-fotos' (1440x2560, 9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Camisa Tricô Canelada AXEPEAR',
  'Preta com listras off-white e vinho · Manga curta',
  'Acessórios & Decor',
  'acessorios',
  'Moda',
  50.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Malha firme, sem furos, bolinhas ou manchas.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796655430132_camisa_IMG_8773_9x16.jpg"
  ]'::jsonb,
  E'Camisa de tricô canelado grosso, preta com listras verticais off-white e vinho, manga curta e gola alta. Etiqueta AXEPEAR no peito.\n\nO tecido é grosso e bem elástico, veste justo no corpo e não deforma. Peça de meia-estação, combina com calça reta ou bermuda.',
  '[
    {"key": "Marca", "value": "AXEPEAR"},
    {"key": "Tecido", "value": "Tricô canelado grosso, elástico"},
    {"key": "Cor", "value": "Preta com listras off-white e vinho"},
    {"key": "Modelagem", "value": "Manga curta, gola alta"},
    {"key": "Estado", "value": "Seminovo, sem manchas"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Camisa Tricô Canelada AXEPEAR'
);
