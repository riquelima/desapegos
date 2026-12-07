-- ========================================================
-- SEED: Kit Ferramentas (chave de fenda, alicate, combinada)
-- Aplicado no projeto pyezsemdvyynwzyhpexx em 2026-12-07
-- Foto publicada no bucket 'desapegos-fotos' (1440x2560, 9:16).
-- Idempotente: não duplica se o título já existir.
-- ========================================================

INSERT INTO public.desapegos_produtos
  (title, subtitle, category, category_slug, tag, price, original_price, condition, condition_label, condition_desc, whatsapp, status, images, description, specs)
SELECT
  'Kit Ferramentas: Chave de Fenda, Alicate e Combinada',
  'Maleta de bits + alicate universal + Tramontina Master',
  'Acessórios & Decor',
  'acessorios',
  'Ferramentas',
  70.00,
  NULL,
  'semi-new',
  'Seminovo / Bom estado',
  'Bits encaixam firme, alicate sem folga, bocas sem desgaste.',
  '5571999088651',
  'available',
  '[
    "https://pyezsemdvyynwzyhpexx.supabase.co/storage/v1/object/public/desapegos-fotos/produtos/1796656789840_kit_ferramentas_IMG_8764_9x16.jpg"
  ]'::jsonb,
  E'Conjunto de ferramentas para o dia a dia da casa: maleta com cerca de 40 pontas de bits (fenda, Phillips, torx e hex) com chave pequena, chave de fenda grande com cabo emborrachado, alicate universal de cabo azul, chave combinada Tramontina Master (boca e estrela, medida gravada na haste) e chave em L com soquete.\n\nTudo funcionando: os bits encaixam firme no suporte, o alicate abre e fecha sem folga e as bocas não estão espanadas. Vai exatamente como está nas fotos.',
  '[
    {"key": "Conteúdo", "value": "Maleta de bits, 2 chaves de fenda, alicate, combinada e chave em L com soquete"},
    {"key": "Bits", "value": "Cerca de 40 pontas (fenda, Phillips, torx, hex)"},
    {"key": "Alicate", "value": "Universal, cabo azul"},
    {"key": "Chave combinada", "value": "Tramontina Master, boca + estrela"},
    {"key": "Estado", "value": "Bom estado, tudo funcionando"}
  ]'::jsonb
WHERE NOT EXISTS (
  SELECT 1 FROM public.desapegos_produtos p WHERE p.title = 'Kit Ferramentas: Chave de Fenda, Alicate e Combinada'
);
