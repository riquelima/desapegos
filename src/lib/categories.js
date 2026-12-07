// Taxonomia de categorias do bazar.
// O `id` é o slug usado no produto (coluna category_slug) e também no filtro da vitrine.
export const CATEGORIES = [
  { id: 'todos', label: 'Todos', slug: 'todos' },
  { id: 'tech', label: 'Tech & Games', slug: 'tech' },
  { id: 'eletro', label: 'Eletrodomésticos', slug: 'eletro' },
  { id: 'casa', label: 'Casa & Utilidades', slug: 'casa' },
  { id: 'moveis', label: 'Móveis', slug: 'moveis' },
  { id: 'decor', label: 'Decoração', slug: 'decor' },
  { id: 'moda', label: 'Moda & Acessórios', slug: 'moda' },
  { id: 'lazer', label: 'Esporte & Lazer', slug: 'lazer' },
];

// Slugs antigos que ainda podem existir em cache local ou em produto recém-cadastrado
const LEGACY_SLUGS = {
  audio: 'tech',
  acessorios: 'casa',
  mobiliario: 'casa',
  luminarias: 'decor',
};

export function normalizeText(value) {
  return String(value || '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9]+/g, ' ')
    .trim();
}

export function slugifyLabel(label) {
  return normalizeText(label).replace(/\s+/g, '-');
}

export function getCategoryByLabel(label) {
  const target = normalizeText(label);
  return CATEGORIES.find(cat => cat.id !== 'todos' && normalizeText(cat.label) === target) || null;
}

export function getCategoryById(id) {
  const target = normalizeText(id);
  const direct = CATEGORIES.find(cat => normalizeText(cat.id) === target || normalizeText(cat.slug) === target);
  if (direct) return direct;
  const alias = LEGACY_SLUGS[target];
  return alias ? CATEGORIES.find(cat => cat.id === alias) || null : null;
}

/**
 * Diz se o produto pertence à categoria da pílula.
 * Compara pelo slug salvo no banco e, como reserva, pelo nome da categoria.
 */
export function matchesCategory(product, category) {
  if (!category || category.id === 'todos') return true;

  const productSlug = normalizeText(product?.categorySlug).replace(/\s+/g, '-');
  const targetSlug = normalizeText(category.id).replace(/\s+/g, '-');
  const aliasSlug = LEGACY_SLUGS[productSlug];

  if (productSlug === targetSlug || aliasSlug === targetSlug) return true;

  const productLabel = normalizeText(product?.category);
  const targetLabel = normalizeText(category.label);

  return Boolean(productLabel) && (productLabel === targetLabel || productLabel.includes(targetLabel));
}
