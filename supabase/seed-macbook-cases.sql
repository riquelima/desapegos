-- ========================================================
-- SEED: Capas de proteção para MacBook 13" (M1 ao M5)
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Fotos já publicadas no bucket público 'desapegos-fotos'.
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT * FROM (VALUES
  (
    'Capa MacBook 13" Astronauta To Mars'::text,
    'Lacrada · Acabamento transparente com glitter'::text,
    'Áudio & Tech'::text,
    'audio'::text,
    'Tech'::text,
    50.00::numeric,
    NULL::numeric,
    'new'::text,
    'Novo / Lacrada'::text,
    'Peça nova, ainda na embalagem plástica original.'::text,
    '5571999088651'::text,
    'available'::text,
    '[
      "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796653552891_astronauta_IMG_8754.jpg",
      "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796653555616_astronauta_IMG_8756.jpg",
      "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796653556503_astronauta_IMG_8757.jpg",
      "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796653550912_astronauta_IMG_8749.jpg",
      "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796653554184_astronauta_IMG_8755.jpg"
    ]'::jsonb,
    E'Capa rígida para MacBook de 13 polegadas, com estampa do astronauta "To Mars" sobre fundo transparente com glitter.\n\nVem lacrada, em duas peças (tampa e base), com encaixe por clique. As aberturas laterais deixam livre o acesso às portas, ao carregador e à ventilação.'::text,
    '[
      {"key": "Compatibilidade", "value": "MacBook Air/Pro 13\" (M1, M2, M3, M4, M5)"},
      {"key": "Material", "value": "Policarbonato rígido transparente com glitter"},
      {"key": "Peças", "value": "2 peças (tampa + base)"},
      {"key": "Estado", "value": "Lacrada, na embalagem"}
    ]'::jsonb
  ),
  (
    'Capa MacBook 13" Cinza Grafite'::text,
    'Acabamento fosco · Sem uso'::text,
    'Áudio & Tech'::text,
    'audio'::text,
    'Tech'::text,
    30.00::numeric,
    NULL::numeric,
    'new'::text,
    'Novo / Sem Uso'::text,
    'Aberta apenas para as fotos, sem marcas de uso.'::text,
    '5571999088651'::text,
    'available'::text,
    '[
      "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796653557328_cinza_IMG_8750.jpg",
      "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796653561176_cinza_IMG_8753.jpg",
      "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796653559805_cinza_IMG_8752.jpg",
      "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796653558765_cinza_IMG_8751.jpg"
    ]'::jsonb,
    E'Capa rígida cinza grafite para MacBook de 13 polegadas, com acabamento fosco que disfarça marcas de dedo.\n\nDuas peças (tampa e base) com encaixe por clique, recortes para portas, carregador e ventilação. As fotos mostram a capa instalada no MacBook para você ver o caimento.'::text,
    '[
      {"key": "Compatibilidade", "value": "MacBook Air/Pro 13\" (M1, M2, M3, M4, M5)"},
      {"key": "Material", "value": "Policarbonato rígido fosco"},
      {"key": "Cor", "value": "Cinza grafite"},
      {"key": "Estado", "value": "Sem uso"}
    ]'::jsonb
  )
) AS v(title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = v.title
);
