-- ========================================================
-- SEED: Estantinha Organizadora para Itens
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Foto publicada no bucket 'desapegos-fotos' (1440x2560, 9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Estantinha Organizadora para Itens',
  'Compacta · Aproveita espaço vertical',
  'Casa & Utilidades',
  'casa',
  'Organização',
  50.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Estrutura firme, prateleiras inteiras e sem peças faltando.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796657869817_estantinha_IMG_8782_9x16.jpg"
  ]'::jsonb,
  E'Estantinha compacta para guardar itens do dia a dia: cabe em cima da bancada, no canto do quarto, no banheiro ou dentro do armário, aproveitando o espaço vertical sem ocupar chão.\n\nBoa para organizar potes, livros, produtos de skincare, temperos, material de escritório ou o que mais estiver acumulado. Estrutura firme e leve, fácil de mover de um lugar para outro.\n\nVai exatamente como está nas fotos.',
  '[
    {"key": "Tipo", "value": "Estantinha organizadora compacta"},
    {"key": "Uso", "value": "Cozinha, banheiro, escritório, closet"},
    {"key": "Estado", "value": "Seminovo, bom estado"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Estantinha Organizadora para Itens'
);
