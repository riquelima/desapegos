-- ========================================================
-- SEED: Kit 3 Caixas Organizadoras Grandes
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Fotos publicadas no bucket 'desapegos-fotos' (9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Kit 3 Caixas Organizadoras Grandes',
  'Preto · Tampa rígida com corpo em tela respirável',
  'Acessórios & Decor',
  'acessorios',
  'Organização',
  50.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Tela sem rasgos, tampas firmes e puxadores inteiros.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796656895410_caixas_grandes_IMG_8761.jpg",
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796656896708_caixas_grandes_IMG_8760.jpg"
  ]'::jsonb,
  E'Kit com 3 caixas organizadoras grandes, pretas: tampa rígida que encaixa e fecha, corpo em tela respirável (vê o conteúdo sem abrir e não abafa) e puxador frontal para tirar da prateleira.\n\nEmpilham uma sobre a outra e cabem em prateleira funda de armário. Boas para roupa de cama, calçados, brinquedos, ferramentas e materiais de escritório. As três com tampa e sem rasgos na tela.',
  '[
    {"key": "Quantidade", "value": "3 caixas grandes"},
    {"key": "Cor", "value": "Preta"},
    {"key": "Material", "value": "Tela respirável com tampa rígida"},
    {"key": "Detalhes", "value": "Empilháveis, com puxador frontal"},
    {"key": "Estado", "value": "Seminovo, bom estado"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Kit 3 Caixas Organizadoras Grandes'
);
