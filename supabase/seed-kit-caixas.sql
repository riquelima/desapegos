-- ========================================================
-- SEED: Kit 4 Caixas Organizadoras (P e M)
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Fotos publicadas no bucket 'desapegos-fotos' (9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Kit 4 Caixas Organizadoras (P e M)',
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
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796656063200_caixas_organizadoras_IMG_8762.jpg",
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796656064864_caixas_organizadoras_IMG_8761.jpg",
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796656066518_caixas_organizadoras_IMG_8763.jpg",
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796656068911_caixas_organizadoras_IMG_8760.jpg"
  ]'::jsonb,
  E'Kit com 4 caixas organizadoras pretas: 2 no tamanho P e 2 no tamanho M.\n\nTampa rígida que encaixa e fecha, corpo em tela respirável — dá para ver o que está dentro sem abrir e o conteúdo não fica abafado — e puxador frontal para tirar da prateleira. Empilham uma sobre a outra e protegem do pó bem melhor que cesto aberto.\n\nServem para closet, armário de cozinha, escritório, materiais de costura e miudezas em geral. Todas com tampa, sem rasgos na tela.',
  '[
    {"key": "Quantidade", "value": "4 caixas (2 P + 2 M)"},
    {"key": "Cor", "value": "Preta"},
    {"key": "Material", "value": "Tela respirável com tampa rígida"},
    {"key": "Detalhes", "value": "Empilháveis, com puxador frontal"},
    {"key": "Estado", "value": "Seminovo, bom estado"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Kit 4 Caixas Organizadoras (P e M)'
);
