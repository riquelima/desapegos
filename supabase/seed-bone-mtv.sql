-- ========================================================
-- SEED: Boné MTV Music Television
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Foto publicada no bucket 'desapegos-fotos' (1440x2560, 9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Boné MTV Music Television',
  'Azul lavado · Bordado anos 90',
  'Acessórios & Decor',
  'acessorios',
  'Moda',
  20.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Sem furos ou manchas; lavagem desbotada é original da peça.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796655714033_bone_mtv_IMG_8769_9x16.jpg"
  ]'::jsonb,
  E'Boné MTV em algodão azul com lavagem desbotada, no tom de jeans usado, e o logo "MTV Music Television" bordado em preto, rosa e amarelo.\n\nAba curva, seis gomos e ilhoses metálicos de ventilação. Peça com cara de anos 90, cai bem com camiseta lisa, bermuda e tênis.',
  '[
    {"key": "Marca", "value": "MTV"},
    {"key": "Material", "value": "Algodão twill com lavagem desbotada"},
    {"key": "Cor", "value": "Azul médio"},
    {"key": "Modelo", "value": "Aba curva, seis gomos, ilhoses metálicos"},
    {"key": "Estado", "value": "Bom estado, sem manchas"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Boné MTV Music Television'
);
