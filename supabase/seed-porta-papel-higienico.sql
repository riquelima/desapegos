-- ========================================================
-- SEED: Porta-Papel Higiênico de Chão
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Foto publicada no bucket 'desapegos-fotos' (1440x2560, 9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Porta-Papel Higiênico de Chão',
  'Não precisa furar parede',
  'Casa & Utilidades',
  'casa',
  'Banheiro',
  30.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Estrutura firme, sem peças faltando.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796657958557_porta_papel_chao_IMG_8781_9x16.jpg"
  ]'::jsonb,
  E'Porta-papel higiênico de chão: apoia no canto do banheiro e não precisa furar parede nem parafusar em azulejo.\n\nTem haste vertical para segurar o rolo e base de apoio no chão, que mantém tudo no lugar. Também serve para rolo reserva ou para deixar o papel sempre à mão ao lado do vaso.\n\nSeminovo, em bom estado, exatamente como mostram as fotos.',
  '[
    {"key": "Tipo", "value": "Porta-papel higiênico de chão"},
    {"key": "Instalação", "value": "Sem furar parede"},
    {"key": "Estado", "value": "Seminovo, bom estado"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Porta-Papel Higiênico de Chão'
);
