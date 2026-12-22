// Draw a braid word and its closure on a 2D canvas, with the same geometry as
// computations/figures/braid_closures/draw_braids.py, so the simulators and the
// paper's figures draw a particle the same way. A word is the catalogue's
// signed-letter list (i > 0 is σ_{i-1}, i < 0 its inverse); read left to right
// it is drawn bottom to top, strands oriented upward, and in a positive crossing
// the strand moving from position i to i+1 passes over.

export const STRAND_COLOURS = ["#1f4e9e", "#f0a03a", "#2a9d55"];
export const KNOT_COLOUR = "#8e44ad";

/** Closure components as lists of starting strand positions. */
export function closureComponents(strands, letters) {
  const at = [...Array(strands).keys()];
  for (const x of letters) {
    const g = Math.abs(x) - 1;
    [at[g], at[g + 1]] = [at[g + 1], at[g]];
  }
  const perm = Array(strands);
  at.forEach((start, p) => (perm[start] = p));
  const seen = Array(strands).fill(false), out = [];
  for (let s = 0; s < strands; s++) {
    if (seen[s]) continue;
    const c = [];
    for (let t = s; !seen[t]; t = perm[t]) { seen[t] = true; c.push(t); }
    out.push(c);
  }
  return out;
}

function smooth(x0, x1, y0, m = 24) {
  const xs = [], ys = [];
  for (let k = 0; k <= m; k++) {
    const u = k / m, s = (1 - Math.cos(Math.PI * u)) / 2;
    xs.push(x0 + (x1 - x0) * s); ys.push(y0 + u);
  }
  return [xs, ys];
}

/** Segments [xs, ys, strand, layer] in braid units (layer 0 plain, 1 under, 2 over). */
export function braidSegments(strands, letters, closed) {
  const pos = [...Array(strands).keys()], segs = [];
  letters.forEach((x, k) => {
    const i = Math.abs(x) - 1, pos0 = pos.slice();
    for (let j = 0; j < strands; j++) if (j !== i && j !== i + 1) segs.push([[j, j], [k, k + 1], pos0[j], 0]);
    const [xa, ya] = smooth(i, i + 1, k), [xb, yb] = smooth(i + 1, i, k), overA = x > 0;
    segs.push([xa, ya, pos0[i], overA ? 2 : 1], [xb, yb, pos0[i + 1], overA ? 1 : 2]);
    [pos[i], pos[i + 1]] = [pos0[i + 1], pos0[i]];
  });
  if (closed) {
    const H = letters.length, xc = strands - 1 + 0.6;
    for (let j = 0; j < strands; j++) {
      const rho = xc - j, a1 = [], b1 = [], a3 = [], b3 = [];
      for (let k = 0; k <= 30; k++) {
        const t = Math.PI * (1 - k / 30);
        a1.push(xc + rho * Math.cos(t)); b1.push(H + rho * Math.sin(t));
        a3.push(xc + rho * Math.cos(-Math.PI * k / 30)); b3.push(rho * Math.sin(-Math.PI * k / 30));
      }
      segs.push([a1, b1, pos[j], 0], [[xc + rho, xc + rho], [H, 0], pos[j], 0], [a3, b3, pos[j], 0]);
    }
  }
  return segs;
}

/**
 * Draw `word` ({strands, letters}) into the box (x, y, w, h) of `ctx`, fitted and
 * centred. closed: draw the closure (default true). Components are coloured as in
 * the paper: one colour for a knot, one per component for a link.
 */
export function drawBraidGlyph(ctx, word, x, y, w, h, { closed = true, lineWidth } = {}) {
  const n = word.strands, L = word.letters, H = Math.max(L.length, 1);
  const xc = n - 1 + 0.6;
  const minX = closed ? -0.5 : -0.5, maxX = closed ? 2 * xc + 0.5 : n - 0.5;
  const minY = closed ? -xc - 0.5 : -0.3, maxY = closed ? H + xc + 0.5 : H + 0.3;
  const sc = Math.min(w / (maxX - minX), h / (maxY - minY));
  const ox = x + (w - sc * (maxX - minX)) / 2 - sc * minX;
  const oy = y + (h + sc * (maxY - minY)) / 2 + sc * minY; // canvas y grows downward
  const comps = closureComponents(n, L), cid = {};
  comps.forEach((c, ci) => c.forEach((s) => (cid[s] = ci)));
  const lw = lineWidth ?? Math.max(1.2, sc * 0.28);
  const segs = braidSegments(n, L, closed);
  ctx.save(); ctx.lineCap = "round"; ctx.lineJoin = "round";
  for (const layer of [0, 1, 2]) {
    for (const [xs, ys, st, ov] of segs) {
      if (ov !== layer) continue;
      const path = () => { ctx.beginPath(); xs.forEach((u, k) => { const px = ox + sc * u, py = oy - sc * ys[k]; k ? ctx.lineTo(px, py) : ctx.moveTo(px, py); }); };
      if (ov === 2) { path(); ctx.strokeStyle = "#ffffff"; ctx.lineWidth = lw * 2.8; ctx.lineCap = "butt"; ctx.stroke(); ctx.lineCap = "round"; }
      path(); ctx.strokeStyle = comps.length === 1 ? KNOT_COLOUR : STRAND_COLOURS[cid[st] % 3]; ctx.lineWidth = lw; ctx.stroke();
    }
  }
  ctx.restore();
}
