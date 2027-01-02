/* braid-ribbons.js: braids and tangles as woven ribbons, as SVG.
 *
 * Words are read left to right and drawn bottom to top, as in computations/figures/braid_closures.
 *   sigma_i      : the strand from lower left to upper right passes in front
 *   sigma_i^{-1} : that strand passes behind.
 * The thin light lines along a ribbon count the degree of its strand (DEGREE): V has two, W three,
 * L one; a quark strand W x F has a W half with three lines and a V half with two, five in all.
 * Dual strands are pale. Strands X, Y, Z (any object) and the aether A carry no lines.
 * Coordinates: x right, y up; strands at integer x. Floating point, drawing only.
 */
(function (root) {
  "use strict";
  const W = .28;             // half a ribbon
  const RISE = .45;          // half the height of a crossing
  const INK = "#26303c";
  // strand kinds: V blue, W red, L purple, aether A green, form ribbon O gold; X Y Z = any strands
  const COL = { V: "#2c4f86", v: "#7ba0d8", p: "#a9bddb", P: "#cbdaf0", W: "#b23a2e", w: "#dc9c94", L: "#7a4f86", l: "#c3a9cc", U: "#d9a02f", D: "#3b8a78", "D*": "#a5cfc4",
    A: "#3b8a78", O: "#c9a227", X: "#b45309", Y: "#475569", Z: "#7c8f1f", E: "#475569" };
  // lanes of a ribbon from left to right, read upwards: [colour, share of the width, degree]
  const LANES = { V: [["V", 1, 2]], v: [["v", 1, 2]], p: [["p", 1, 2]], P: [["P", 1, 2]], W: [["W", 1, 3]], L: [["L", 1, 1]], l: [["l", 1, 1]], V1: [["V", 1, 1]], W1: [["W", 1, 1]],
    u: [["W", .5, 3], ["U", .5, 2]], d: [["W", .5, 3], ["D", .5, 2]], "d̄": [["w", .5, 3], ["D*", .5, 2]] };
  const lanes = (c) => LANES[c] || [[c, 1, 0]];
  const degree = (c) => lanes(c).reduce((s, l) => s + l[2], 0);
  const col = (c) => COL[c] || c;
  const hex = (h) => [1, 3, 5].map((i) => parseInt(h.slice(i, i + 2), 16));
  const mix = (h, k, t) => "#" + hex(h).map((v, i) => Math.round(v + (hex(k)[i] - v) * t).toString(16).padStart(2, "0")).join("");
  const f = (v) => (Math.abs(v) < 5e-3 ? "0" : String(+v.toFixed(2)));
  const ease = (x, x2, y, dy) => Array.from({ length: 25 }, (_, k) => { const t = k / 24; return [x + (x2 - x) * t * t * (3 - 2 * t), y + dy * t]; }).concat([[x2, y + dy + .04]]);

  class Tangle {
    /** cols: strand kinds at columns 0, 1, ...; null leaves a column empty. */
    constructor(cols, o = {}) {
      this.paths = []; this.turns = []; this.tets = []; this.marks = []; this.cur = []; this.width = o.width || cols.length; this.labels = [];
      cols.forEach((c, x) => { if (c) this.start(x, c, 0); });
    }
    start(x, c, y) { const p = { c, v: [[x, y]] }; this.paths.push(p); this.cur[x] = { c, y, p }; return this; }
    run(x, y) { const a = this.cur[x]; if (y - a.y > 1e-6) { const v = a.p.v, n = v.length; if (n > 1 && v[n - 1][0] === x && v[n - 2][0] === x) v[n - 1] = [x, y]; else v.push([x, y]); a.y = y; } return this; }
    top(...xs) { return Math.max(...xs.map((x) => this.cur[x].y)); }
    /** sigma_i^e, as low as it fits */
    cross(i, e) {
      const a = this.cur[i], b = this.cur[i + 1], y = this.top(i, i + 1) + RISE + (!this.tets.some((t) => Math.abs(t.i - i) < 2) ? .35 : a.last === i && b.last === i ? .32 : 0);
      for (const [x, s, to] of [[i, a, i + 1], [i + 1, b, i]]) { this.run(x, y - RISE); s.p.v.push([to, y + RISE]); s.y = y + RISE; s.last = i; }
      this.cur[i] = b; this.cur[i + 1] = a;
      this.tets.push({ i, y, e, rise: a.c, fall: b.c, over: e > 0 ? a.p : b.p }); return this;
    }
    /** letters +-1, +-2, ... */
    word(w) { for (const g of w) this.cross(Math.abs(g) - 1, Math.sign(g)); return this; }
    level(y, ...xs) { for (const x of xs) this.run(x, y); return this; }
    /** a ribbon of its own along the points v */
    band(c, v) { this.paths.push({ c, v }); return this; }
    /** half circle from column x1 to x2; the colour changes at the top when the legs differ */
    arc(c, x1, x2, y, up, c2 = c) {
      const r = (x2 - x1) / 2, m = (x1 + x2) / 2, e = up ? 1 : -1, v = Array.from({ length: 41 }, (_, k) => { const t = Math.PI * (1 - k / 40); return [m + r * Math.cos(t), y + e * r * Math.sin(t)]; });
      const a = [[x1, y - .04 * e], ...v], b = [...v, [x2, y - .04 * e]];
      return c === c2 ? this.band(c, [...a, b.at(-1)]) : this.band(c, a.slice(0, 22)).band(c2, b.slice(20));
    }
    /** two strands meet and end; y keeps the arch at that height or above */
    cap(x1, x2, y) { y = Math.max(y || 0, this.top(x1, x2) + .25); this.level(y, x1, x2); this.arc(this.cur[x1].c, x1, x2, y, true, this.cur[x2].c); this.high = Math.max(this.high || 0, y + (x2 - x1) / 2 + W); delete this.cur[x1]; delete this.cur[x2]; return this; }
    /** two strands begin; y is the height of the two legs */
    cup(x1, x2, c, c2, y) { this.arc(c, x1, x2, y, false, c2); this.start(x1, c, y); return this.start(x2, c2 || c, y); }
    bead(x, text, o = {}) { const y = this.top(x) + (o.gap ?? .5); this.run(x, y); this.marks.push({ k: "bead", x, y, text, c: o.c || this.cur[x].c }); if (o.to && o.to !== this.cur[x].c) this.start(x, o.to, y); return this.run(x, y + .35); }
    box(x1, x2, text) { const xs = []; for (let x = x1; x <= x2; x++) xs.push(x); const y = this.top(...xs) + .55; this.level(y, ...xs); this.marks.push({ k: "box", x1, x2, y, text }); return this.level(y + .35, ...xs); }
    dot(x, y, c) { this.marks.push({ k: "dot", x, y, c: c || "A" }); return this; }
    /** strands xs (one kind) join into one strand in column x2 */
    join(xs, x2, c, dy = 1.1) { const y = this.top(...xs); this.level(y, ...xs); xs.forEach((x) => { this.cur[x].p.v.push(...ease(x, x2, y, dy).slice(1)); delete this.cur[x]; }); this.start(x2, c, y + dy); return this.dot(x2, y + dy, lanes(c)[0][0]); }
    end(x, dy = .6) { const y = this.top(x) + dy; this.run(x, y); this.dot(x, y, this.cur[x].c); this.high = Math.max(this.high || 0, y + .1); delete this.cur[x]; return this; }
    /** n full turns of one ribbon; n > 0 winds like sigma^2: the left edge comes forward as it moves right */
    turn(x, n = 1, len = 1.7) {
      const y = this.top(x) + .3, c = this.cur[x].c, N = 40 * Math.abs(n); this.run(x, y);
      const at = (k, o) => { const t = k / N, a = 2 * Math.PI * n * t * t * (3 - 2 * t); return [x + o * W * Math.cos(a), y + len * t, -o * W * Math.sin(a)]; };
      this.turns.push({ c, N, at }); this.start(x, c, y + len); return this.run(x, y + len + .3);
    }
    shade(y1, y2) { this.marks.unshift({ k: "shade", y1, y2 }); return this; }
    side(x, y, text, c) { this.labels.push({ x, y, text, c }); return this; }
    /** bring every open strand to one height and label the ends */
    close(bot = [], top = [], min = 0) {
      const xs = Object.keys(this.cur).map(Number).filter((x) => this.cur[x]);
      const h = Math.max(min, this.high || 0, ...xs.map((x) => this.cur[x].y + (this.tets.length ? .35 : 0)));
      xs.forEach((x) => this.run(x, h)); this.h = h;
      bot.forEach((t, x) => t && this.labels.push({ x, y: -.34, text: t })); top.forEach((t, x) => t && this.labels.push({ x, y: h + .36, text: t }));
      return this;
    }
    /** close the braid on n strands round the right-hand side */
    closure(n) {
      this.close(); const h = this.h, step = 2 * W + .12;
      for (let x = 0; x < n; x++) { const t = .54 + step * (n - 1 - x), X = n + step * (n - 1 - x); this.band(this.cur[x].c, [[x, h - .03], [x, h + t], [X, h + t], [X, -t], [x, -t], [x, .03]]); }
      this.width = n + 1 + step * (n - 1); this.pad = .54 + step * (n - 1) + W; return this;
    }
  }

  // ---------- text: V^{*}, T_{X}, letters in their strand colour ----------
  const esc = (s) => s.replace(/&/g, "&amp;").replace(/</g, "&lt;");
  function rich(s, o = {}) {
    const run = (t) => [...t.matchAll(/([A-Za-z]{2,}(?: [A-Za-z]{2,})*)|(⊗)|([A-ZΩ])|([a-zα-ωϖ∂]\u0304?)|([^A-Za-zΩα-ωϖ∂⊗]+)/gu)].map((m) => {
      if (m[1] && m[1] !== "ab") return m[1];
      if (m[2]) return `<tspan font-size="66%" dx="1.5" dy="-1.5">⊗</tspan><tspan dx="1.5" dy="1.5">\u200b</tspan>`;
      const key = m[3] === "Ω" ? "O" : "VWLAXYZE".includes(m[3] || "-") ? m[3] : null;
      if (key && COL[key] && !o.plain) return `<tspan font-style="italic" font-weight="600" fill="${COL[key]}">${m[0]}</tspan>`;
      return m[1] || m[3] || m[4] ? `<tspan font-style="italic">${m[0]}</tspan>` : esc(m[0]);
    }).join("");
    return s.split(/([_^]\{[^}]*\})/).map((p) => { const m = p.match(/^([_^])\{(.*)\}$/); if (!m) return run(p); const d = m[1] === "_" ? 4 : -7; return `<tspan dy="${d}" font-size="72%">${run(m[2])}</tspan><tspan dy="${-d}">\u200b</tspan>`; }).join("");
  }
  const width = (s) => [...s.replace(/[_^]\{([^}]*)\}/g, (m, a) => a.slice(0, Math.ceil(a.length * .7))).replace(/\u0304/g, "")].length;
  const text = (x, y, s, z, o = {}) => `<text x="${f(x)}" y="${f(y)}" font-size="${z}" text-anchor="${o.a || "middle"}" fill="${o.c || INK}"${o.i ? ' font-style="italic"' : ""}>${o.raw ? esc(s) : rich(s, o)}</text>`;

  // ---------- drawing a tangle ----------
  /** round the corners of a path; an end piece may be used up to its end, an inner one up to its middle */
  function smooth(v) {
    const L = (a, b) => Math.hypot(b[0] - a[0], b[1] - a[1]), n = v.length, o = [v[0]];
    for (let i = 1; i < n - 1; i++) {
      const a = v[i - 1], b = v[i], c = v[i + 1], p = L(a, b), q = L(b, c); if (p < 1e-9 || q < 1e-9) continue;
      const turn = Math.abs(Math.atan2((b[0] - a[0]) * (c[1] - b[1]) - (b[1] - a[1]) * (c[0] - b[0]), (b[0] - a[0]) * (c[0] - b[0]) + (b[1] - a[1]) * (c[1] - b[1])));
      if (turn < .2) { o.push(b); continue; }
      const t = Math.min(i > 1 ? p / 2 : p - .04, i < n - 2 ? q / 2 : q - .04, .6), r = t / Math.tan(turn / 2), A = b.map((z, k) => z + (a[k] - z) * t / p), C = b.map((z, k) => z + (c[k] - z) * t / q);
      const m = A.map((z, k) => (z + C[k]) / 2 - b[k]), lm = Math.hypot(...m), d = Math.hypot(r, t), O = b.map((z, k) => z + m[k] / lm * d), a0 = Math.atan2(A[1] - O[1], A[0] - O[0]);
      let da = Math.atan2(C[1] - O[1], C[0] - O[0]) - a0; da = Math.atan2(Math.sin(da), Math.cos(da));
      for (let k = 0; k <= 16; k++) o.push([O[0] + r * Math.cos(a0 + da * k / 16), O[1] + r * Math.sin(a0 + da * k / 16)]);
    }
    o.push(v[n - 1]); return o.filter((p, i) => !i || L(p, o[i - 1]) > 1e-6);
  }
  /** the piece of a fine path within arc length r of its point nearest to q */
  function piece(v, q, r) {
    const s = [0]; for (let i = 1; i < v.length; i++) s.push(s[i - 1] + Math.hypot(v[i][0] - v[i - 1][0], v[i][1] - v[i - 1][1]));
    let best = [1e9, 0]; for (let i = 1; i < v.length; i++) { const a = v[i - 1], b = v[i], l = s[i] - s[i - 1], t = Math.max(0, Math.min(1, ((q[0] - a[0]) * (b[0] - a[0]) + (q[1] - a[1]) * (b[1] - a[1])) / l / l)), d = Math.hypot(a[0] + t * (b[0] - a[0]) - q[0], a[1] + t * (b[1] - a[1]) - q[1]); if (d < best[0]) best = [d, s[i - 1] + t * l]; }
    const at = (z) => { let i = 1; while (i < v.length - 1 && s[i] < z) i++; const t = (z - s[i - 1]) / (s[i] - s[i - 1]); return v[i - 1].map((p, k) => p + t * (v[i][k] - p)); };
    const lo = Math.max(0, best[1] - r), hi = Math.min(s.at(-1), best[1] + r); return [at(lo), ...v.filter((_, i) => s[i] > lo + 1e-6 && s[i] < hi - 1e-6), at(hi)];
  }
  /** positions of the light lines across the ribbon, -1 left to 1 right */
  const lines = (c) => { let a = -1; return lanes(c).flatMap(([, w, n]) => { const b = a + 2 * w, r = Array.from({ length: n }, (_, k) => a + (b - a) * (k + .5 + (n === 2 && w === 1 ? (k ? .18 : -.18) : 0)) / n); a = b; return r; }); };
  function drawTangle(T, U) {
    const pad = T.pad || 0, side = .5, w = (T.width - 1 + 2 * side) * U, lab = T.pad ? .1 : .62, h = (T.h + 2 * (pad + lab)) * U;
    const S = ([x, y]) => [(x + side) * U, h - (y + pad + lab) * U], P = (pts) => pts.map((p) => S(p).map(f).join(",")).join(" ");
    const shift = (v, d) => v.map((p, j) => { const a = v[Math.max(0, j - 1)], b = v[Math.min(v.length - 1, j + 1)], l = Math.hypot(b[0] - a[0], b[1] - a[1]); return [p[0] + d * (b[1] - a[1]) / l, p[1] - d * (b[0] - a[0]) / l]; });
    const stroke = (v, c, k, extra = "") => `<polyline points="${P(v)}" fill="none" stroke="${c}" stroke-width="${f(k)}" stroke-linejoin="round"${extra}/>`;
    const ribbon = (v, c) => {
      let s = "", a = -1; const ls = lanes(c), rim = .035;
      for (const [k, share] of ls) { const b = a + 2 * share; s += stroke(shift(v, (a + b) / 2 * W), col(k), (b - a) * W * U); a = b; }
      for (const [e, k] of [[-1, ls[0][0]], [1, ls.at(-1)[0]]]) s += stroke(shift(v, e * (W - rim / 2)), mix(col(k), "#000000", .28), rim * U);
      for (const d of lines(c)) s += stroke(shift(v, d * W), "#ffffff", 1, ' stroke-opacity=".9"');
      return s;
    };
    let o = "";
    for (const m of T.marks) if (m.k === "shade") { const a = S([-.45, m.y2]), b = S([T.width - .55, m.y1]); o += `<rect x="${f(a[0])}" y="${f(a[1])}" width="${f(b[0] - a[0])}" height="${f(b[1] - a[1])}" rx="5" fill="#c9a227" fill-opacity=".2"/>`; }
    for (const p of T.paths) if (p.v.length > 1) o += ribbon(p.fine = smooth(p.v), p.c);
    for (const t of T.tets) { const q = t.q || [t.i + .5, t.y], v = t.over.fine; o += stroke(piece(v, q, .47), "#ffffff", (2 * W + .13) * U) + ribbon(piece(v, q, .52), t.over.c); }
    for (const { c, N, at } of T.turns) {
      let s = "";
      for (const front of [false, true]) for (let k = 0; k < N; k++) { const q = [at(k, -1), at(k, 1), at(k + 1, 1), at(k + 1, -1)], fr = q[1][0] + q[2][0] > q[0][0] + q[3][0]; if (fr === front) { const g = front ? col(lanes(c)[0][0]) : mix(col(lanes(c)[0][0]), "#ffffff", .5); s += `<polygon points="${P(q)}" fill="${g}" stroke="${g}" stroke-width=".7"/>`; } }
      for (const e of [-1, 1]) { let run = []; const put = () => { if (run.length > 1) s += stroke(run, mix(col(lanes(c)[0][0]), "#000000", .5), 1.8); run = []; }; for (let k = 0; k <= N; k++) { const p = at(k, e); if (p[2] > .02) run.push(p); else put(); } put(); }
      for (const d of lines(c)) s += stroke(Array.from({ length: N + 1 }, (_, k) => at(k, d)), "#ffffff", 1, ' stroke-opacity=".9"');
      o += s;
    }
    for (const m of T.marks) {
      const dark = m.c && mix(col(lanes(m.c)[0][0]), "#000000", .15);
      if (m.k === "dot") { const p = S([m.x, m.y]); o += `<circle cx="${f(p[0])}" cy="${f(p[1])}" r="${f(.12 * U)}" fill="#fff" stroke="${dark}" stroke-width="2"/>`; }
      if (m.k === "bead") { const p = S([m.x, m.y]), r = Math.max(.33, .17 + .11 * width(m.text)); o += `<ellipse cx="${f(p[0])}" cy="${f(p[1])}" rx="${f(r * U)}" ry="${f(.31 * U)}" fill="#fff" stroke="${dark}" stroke-width="1.8"/>` + text(p[0], p[1] + 5, m.text, 15, { plain: 1 }); }
      if (m.k === "box") { const a = S([m.x1 - .4, m.y + .27]), b = S([m.x2 + .4, m.y - .27]); o += `<rect x="${f(a[0])}" y="${f(a[1])}" width="${f(b[0] - a[0])}" height="${f(b[1] - a[1])}" rx="4" fill="#fff" stroke="${INK}" stroke-width="1.5"/>` + text((a[0] + b[0]) / 2, (a[1] + b[1]) / 2 + 5, m.text, 15, { plain: 1 }); }
    }
    for (const l of T.labels) { const p = S([l.x, l.y]); o += text(p[0], p[1] + 5, l.text, 16, l.c ? { c: col(l.c) } : {}); }
    return { svg: o, w, h };
  }

  // ---------- commutative diagrams: read upwards, arrows leave vertically ----------
  /** left / right: [node, {l: label, g: marks}, node, ...], common first and last node */
  function drawDiagram(L, R) {
    const nl = (L.length - 1) / 2, nr = R ? (R.length - 1) / 2 : 0, need = (Q) => Q.filter((_, i) => i % 2).map((a) => 54 + (a.g ? 9 * a.g.split(" ").length + 4 : 0)), sum = (v) => v.reduce((p, q) => p + q, 0), top = 26, hh = Math.max(sum(need(L)), R ? sum(need(R)) : 0, R ? (nl + nr > 2 ? 150 : 96) : 0), NW = (s) => width(s) * 4.6 + 12;
    const wide = (Q) => Math.max(0, ...Q.filter((_, i) => i % 2 === 0 && i && i < Q.length - 1).map(NW)), lw = (Q) => Math.max(0, ...Q.filter((_, i) => i % 2).map((a) => width(a.l) * 7.4 + 18));
    const mid = Math.max(NW(L[0]), NW(L.at(-1)));
    const gl = R ? (nl > 1 || nr > 1 ? Math.max(mid + 4, wide(L) + 14) : 26) : 0, gr = R ? (nl > 1 || nr > 1 ? Math.max(mid + 4, wide(R) + 14) : 26) : 0;
    const xl = lw(L) + Math.max(wide(L), 10), cx = R ? Math.max(xl + gl, mid + 6) : Math.max(lw(L) + 14, mid + 6), w = R ? cx + gr + Math.max(wide(R), 10) + lw(R) : cx + mid + 10, h = hh + top + 30;
    let o = "", marks = "";
    const at = (Q) => { const v = need(Q), x = (hh - sum(v)) / v.length; let t = top + hh; return [t, ...v.map((a) => (t -= a + x))]; };
    const mark = (x, yy, g) => { let s = "";
      g.split(" ").forEach((m, j) => { const [a, op] = m.split("|"), N = +a, Y = yy - j * 9, X = (k) => x + (k - (N + 1) / 2) * 11; for (let k = 1; k <= N; k++) s += `<circle cx="${f(X(k))}" cy="${f(Y)}" r="2" fill="${INK}"/>`; const q = op && op.match(/^(\d)>(\d)$/); if (q) { const [p, r] = [X(+q[1]), X(+q[2])], d = Math.sign(r - p); s += `<path d="M${f(p)},${f(Y)}H${f(r - d * 2)}M${f(r - d * 6)},${f(Y - 3)}L${f(r - d * 2)},${f(Y)}L${f(r - d * 6)},${f(Y + 3)}" stroke="#c2410c" stroke-width="1.6" fill="none"/>`; } });
      return s; };
    const draw = (Q, m, s) => {
      const Y = at(Q), y = (k) => Y[k];
      const X = (k) => (k === 0 || k === m ? cx + (R ? s * Math.min(8, mid) : 0) : cx + s * (s < 0 ? gl : gr));
      for (let k = 0; k < m; k++) {
        const a = Q[2 * k + 1], rows = a.g ? a.g.split(" ").length : 0, x1 = X(k), x2 = X(k + 1), y1 = y(k, m) - 15 - (rows ? 9 * rows + 3 : 0), y2 = y(k + 1, m) + 13;
        const bow = m === 1 && R ? s * 30 : 0, d = (y1 - y2) * .5;
        if (rows) marks += mark(x1 + (k === 0 && R ? s * Math.max(6, 5.5 * +a.g[0]) : 0), y(k, m) - 20, a.g);
        const xs = x1 + (rows && k === 0 && R ? s * Math.max(6, 5.5 * +a.g[0]) : 0);
        o += `<path d="M${f(xs)},${f(y1)}C${f(xs + bow)},${f(y1 - d)} ${f(x2 + bow)},${f(y2 + d)} ${f(x2)},${f(y2)}" fill="none" stroke="${INK}" stroke-width="1.4"/><path d="M${f(x2 - 4.5)},${f(y2 + 7)}L${f(x2)},${f(y2)}L${f(x2 + 4.5)},${f(y2 + 7)}" fill="none" stroke="${INK}" stroke-width="1.4"/>`;
        const right = R ? s > 0 : true, lx = (xs + x2) / 2 + bow * .75 + (right ? 1 : -1) * (Math.abs(x2 - xs) > 20 ? Math.abs(x2 - xs) * .18 + 12 : 9);
        o += text(lx, (y1 + y2) / 2 + 5, a.l, 14, { a: right ? "start" : "end" });
      }
      for (let k = 1; k < m; k++) o += text(X(k), y(k, m) + 5, Q[2 * k], 16);
    };
    if (R) { draw(L, nl, -1); draw(R, nr, 1); } else draw(L, nl, 1);
    o += text(cx, top + hh + 5, L[0], 16) + text(cx, top + 5, L.at(-1), 16);
    return { svg: o + marks, w, h };
  }

  /** a card {cd, eq, U}: diagram on the left, then the equation in ribbons. With cd2 the two halves of eq,
      split at "and", are two rows, each with its own diagram */
  function drawCard(card) {
    if (card.cd2) {
      const e = card.eq(), i = e.indexOf("and"), a = drawCard({ ...card, cd2: null, eq: () => e.slice(0, i) }), b = drawCard({ ...card, cd: card.cd2, cd2: null, eq: () => e.slice(i + 1) });
      return { svg: `${a.svg}<g transform="translate(0,${a.h + 14})">${b.svg}</g>`, w: Math.max(a.w, b.w), h: a.h + 14 + b.h };
    }
    const parts = [], gap = 16;
    if (card.cd) parts.push({ ...drawDiagram(...card.cd()), after: 26 });
    const rows = [[]]; for (const e of card.eq()) { if (e === "\n") rows.push([]); else rows.at(-1).push(e); }
    const sets = rows.map((r) => r.map((e) => (typeof e === "string" ? { svg: null, t: e, w: width(e) * 9.6 + 8, h: 24 } : drawTangle(e, e.U || card.U || 46))));
    const rw = (r) => r.reduce((s, p) => s + p.w + gap, -gap), rh = (r) => Math.max(...r.map((p) => p.h));
    const ew = Math.max(...sets.map(rw)), eh = sets.reduce((s, r) => s + rh(r) + 10, -10), cw = parts.length ? parts[0].w + 26 : 0;
    const under = cw + ew > 900 && parts.length ? 1 : 0;
    const Wd = Math.ceil((under ? Math.max(cw, ew) : cw + ew) + 16), Ht = Math.ceil((under ? parts[0].h + 14 + eh : Math.max(eh, parts.length ? parts[0].h : 0)) + 16);
    let s = "", y0 = 8 + (under ? parts[0].h + 14 : (Ht - 16 - eh) / 2);
    if (parts.length) s += `<g transform="translate(${f(8)},${f(under ? 8 : 8 + (Ht - 16 - parts[0].h) / 2)})">${parts[0].svg}</g>`;
    for (const r of sets) { let x = 8 + (under ? 0 : cw); const h = rh(r); for (const p of r) { s += p.svg === null ? text(x + p.w / 2, y0 + h / 2 + 7, p.t, 20, { plain: 1 }) : `<g transform="translate(${f(x)},${f(y0 + (h - p.h) / 2)})">${p.svg}</g>`; x += p.w + gap; } y0 += h + 10; }
    return { svg: s, w: Wd, h: Ht };
  }
  root.BraidRibbons = { Tangle, LANES, degree, lines, drawCard, drawTangle, drawDiagram, ease, COL, rich };
})(typeof window === "undefined" ? globalThis : window);
