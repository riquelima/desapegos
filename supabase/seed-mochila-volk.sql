-- ========================================================
-- SEED: Mochila Volk Outlier 55
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Fotos já publicadas no bucket público 'desapegos-fotos'.
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Mochila Volk Outlier 55',
  'Cargueira 55 L · Preta com logo vermelho',
  'Acessórios & Decor',
  'acessorios',
  'Viagem',
  120.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Sem rasgos ou furos, zíperes e fivelas funcionando.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796655182763_mochila_IMG_8778.jpg",
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796655184461_mochila_IMG_8776.jpg",
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796655185467_mochila_IMG_8777.jpg"
  ]'::jsonb,
  E'Mochila cargueira Volk Outlier de 55 litros, em preta com o logo vermelho e o selo da folha de bordo.\n\nTem tampa superior, compartimento principal amplo, bolso lateral em tela elasticada, alças de compressão laterais, alça peitoral e painel de costas acolchoado com alças ajustáveis. Serve para viagem de alguns dias, trilha ou uso diário pesado.',
  '[
    {"key": "Marca", "value": "Volk"},
    {"key": "Modelo", "value": "Outlier 55"},
    {"key": "Capacidade", "value": "55 litros"},
    {"key": "Material", "value": "Náilon ripstop"},
    {"key": "Cor", "value": "Preta com logo vermelho"},
    {"key": "Estado", "value": "Seminovo, sem rasgos"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Mochila Volk Outlier 55'
);
