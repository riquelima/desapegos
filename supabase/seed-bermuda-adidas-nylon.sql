-- ========================================================
-- SEED: Bermuda Adidas Originals Nylon Tam 38/40
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Fotos publicadas no bucket 'desapegos-fotos' (9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Bermuda Adidas Originals Nylon Tam 38/40',
  'Azul-acinzentada · Tecido tipo taslan · Usada uma vez',
  'Acessórios & Decor',
  'acessorios',
  'Moda',
  70.00,
  NULL,
  'semi-new',
  'Seminovo / Estado de novo',
  'Usada uma única vez. Sem marcas, furos ou desbotamento.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796655532967_bermuda_adidas_nylon_IMG_8770.jpg",
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796655535030_bermuda_adidas_nylon_IMG_8772.jpg",
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796655535703_bermuda_adidas_nylon_IMG_8771.jpg"
  ]'::jsonb,
  E'Bermuda Adidas Originals no tecido tipo nylon (taslan), aquele material liso de agasalho de corrida: leve, com leve brilho, toque seco e que seca rápido. Não é moletom — é fresca, não amassa e não gruda na pele no calor.\n\nCós elástico com cordão de ajuste, três listras brancas nas laterais, logo trefoil bordado, bolsos laterais e forro interno em tela. Modelagem curta, na altura do meio da coxa.\n\nUsada uma única vez, em estado de nova: sem manchas, furos, bolinhas ou desbotamento.',
  '[
    {"key": "Marca", "value": "Adidas Originals"},
    {"key": "Tamanho", "value": "38/40"},
    {"key": "Tecido", "value": "Nylon/taslan com leve brilho, forro em tela"},
    {"key": "Cor", "value": "Azul-acinzentada com listras brancas"},
    {"key": "Modelagem", "value": "Curta, cós elástico com cordão"},
    {"key": "Uso", "value": "Uma única vez"},
    {"key": "Estado", "value": "Como novo"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Bermuda Adidas Originals Nylon Tam 38/40'
);
