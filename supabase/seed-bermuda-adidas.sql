-- ========================================================
-- SEED: Bermuda Adidas Moletom Tam 38
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Foto girada para 9:16 (1440x2560) e publicada no bucket 'desapegos-fotos'.
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Bermuda Adidas Moletom Tam 38',
  'Bege claro · Listras brancas · Cós com cordão',
  'Acessórios & Decor',
  'acessorios',
  'Moda',
  50.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Sem manchas ou furos; cós e cordão em bom estado.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796655331805_bermuda_IMG_8775_9x16.jpg"
  ]'::jsonb,
  E'Bermuda Adidas de moletom, tamanho 38, em bege claro com as três listras brancas nas laterais e o logo bordado na barra.\n\nCós elástico com cordão de ajuste e bolsos laterais. Peça de treino e dia a dia, confortável e em bom estado.',
  '[
    {"key": "Marca", "value": "Adidas"},
    {"key": "Tamanho", "value": "38"},
    {"key": "Tecido", "value": "Moletom"},
    {"key": "Cor", "value": "Bege claro"},
    {"key": "Detalhes", "value": "Três listras brancas e logo bordado"},
    {"key": "Estado", "value": "Seminovo, sem manchas"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Bermuda Adidas Moletom Tam 38'
);
