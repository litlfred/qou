// The particles, nuclei, atoms and molecules of the paper, for the simulators.
// The same catalogue as the Rust crate qou-particles and the Python module
// qou_substrate.particles (crates/qou-particles/catalogue.json). Measured values
// are never part of a definition; `comparison` lists data-refs, comparison only.
import { PARTICLES, FAMILIES, ELEMENT_SYMBOLS, LIGHT_NUCLEI as LIGHT_NAMES } from "./particles-data.mjs";

export { PARTICLES, FAMILIES, ELEMENT_SYMBOLS };

const byId = new Map(PARTICLES.map((p) => [p.id, p]));

/** The particle with catalogue id `id`, or undefined. */
export function particle(id) {
  return byId.get(id);
}

/** Writhe of a word given as signed letters (i > 0 is σ_{i-1}). */
export function writhe(letters) {
  return letters.reduce((s, x) => s + (x > 0 ? 1 : -1), 0);
}

/** Number of closure components of a word on `strands` strands. */
export function components(strands, letters) {
  const at = [...Array(strands).keys()];
  for (const x of letters) {
    const g = Math.abs(x) - 1;
    [at[g], at[g + 1]] = [at[g + 1], at[g]];
  }
  const perm = Array(strands);
  at.forEach((start, pos) => (perm[start] = pos));
  const seen = Array(strands).fill(false);
  let cycles = 0;
  for (let s = 0; s < strands; s++) {
    if (seen[s]) continue;
    cycles++;
    for (let t = s; !seen[t]; t = perm[t]) seen[t] = true;
  }
  return cycles;
}

/** Z of an element symbol ("He" -> 2), case-insensitive; undefined if unknown. */
export function elementZ(symbol) {
  let z = ELEMENT_SYMBOLS.indexOf(symbol, 1);
  if (z < 1) z = ELEMENT_SYMBOLS.findIndex((s, i) => i > 0 && s.toLowerCase() === String(symbol).toLowerCase());
  return z < 1 ? undefined : z;
}

const ALIASES = {
  p: [1, 0], proton: [1, 0], n: [0, 1], neutron: [0, 1], "1n": [0, 1], "n-1": [0, 1],
  d: [1, 1], D: [1, 1], deuteron: [1, 1], t: [1, 2], T: [1, 2], triton: [1, 2],
  h: [2, 1], helion: [2, 1], alpha: [2, 2], "α": [2, 2], "alpha-particle": [2, 2],
};

/** A nuclide {z, n, a, symbol, name, slug}. */
export function makeNuclide(z, n) {
  const symbol = ELEMENT_SYMBOLS[z] ?? "?";
  const a = z + n;
  return Object.freeze({ z, n, a, symbol, name: `${a}${symbol}`, slug: `${symbol.toLowerCase()}-${a}`, weight: z - n });
}

/** Read "4He", "He4", "he-4", "^4He", "p", "n", "D", "T", "deuteron", "alpha"; throws on anything else. */
export function nuclide(text) {
  const t = String(text).trim().replace(/^\^/, "");
  if (ALIASES[t]) return makeNuclide(...ALIASES[t]);
  const m = /^(\d+)([A-Za-z]{1,2})$/.exec(t) || /^([A-Za-z]{1,2})-?(\d+)$/.exec(t);
  if (!m) throw new Error(`not a nuclide name: ${text}`);
  const [aS, sym] = /^\d/.test(m[1]) ? [m[1], m[2]] : [m[2], m[1]];
  const z = elementZ(sym);
  const a = Number(aS);
  if (z === undefined || a < z) throw new Error(`not a nuclide name: ${text}`);
  return makeNuclide(z, a - z);
}

/** 2H, 3H, 3He, 4He. */
export const LIGHT_NUCLEI = Object.freeze(LIGHT_NAMES.map(nuclide));
