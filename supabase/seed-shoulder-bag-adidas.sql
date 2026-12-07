-- ========================================================
-- SEED: Shoulder Bag Adidas Originals Marinho
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Foto publicada no bucket 'desapegos-fotos' (1440x2560, 9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Shoulder Bag Adidas Originals Marinho',
  'Tecido com debrum azul-claro · Alça ajustável',
  'Acessórios & Decor',
  'acessorios',
  'Moda',
  60.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Zíperes correndo bem, sem rasgos ou manchas no tecido.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796656221565_shoulder_bag_adidas_IMG_8765_9x16.jpg"
  ]'::jsonb,
  E'Bolsa transversal Adidas Originals em tecido azul-marinho, com debrum azul-claro nas bordas e o trefoil estampado no bolso da frente.\n\nAlça de fita ajustável no comprimento (vai do ombro ao transversal), zíper no compartimento principal e bolso frontal com zíper. Cabe celular, carteira, chaves e fone — o tamanho certo para sair sem mochila.',
  '[
    {"key": "Marca", "value": "Adidas Originals"},
    {"key": "Material", "value": "Tecido tipo nylon com forro"},
    {"key": "Cor", "value": "Azul-marinho com detalhes azul-claro"},
    {"key": "Alça", "value": "Fita ajustável no comprimento"},
    {"key": "Compartimentos", "value": "Principal com zíper + bolso frontal"},
    {"key": "Estado", "value": "Seminovo, bom estado"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Shoulder Bag Adidas Originals Marinho'
);
