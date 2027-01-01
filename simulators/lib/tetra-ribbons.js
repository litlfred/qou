/* tetra-ribbons.js: braids and tangles as ribbons on tetrahedra, as SVG.
 *
 * One crossing = one regular tetrahedron, seen along the line joining the midpoints of two opposite
 * edges, so it looks like a square on its corner. The two ribbons lie ON its faces: each runs from
 * the middle third of one slanted edge, over the middle third of the front (or back) edge, to the
 * middle third of the opposite slanted edge. No crossing, no tetrahedron.
 *   sigma_i      : the strand from lower left to upper right is in front (it folds over the front edge)
 *   sigma_i^{-1} : the mirror tetrahedron; that strand is behind.
 * Words are read left to right and drawn bottom to top, as in computations/figures/braid_closures.
 * Dictionary (slot, orientation) -> letter: QTetFoldRibbon.lean, ruleQ_letter. Neighbours in
 * different slots share an edge in space exactly when their signs differ (touching(), tested in
 * computations/figures/tetra_ribbons/check.mjs); with equal signs the edges only coincide in the view.
 * Coordinates: x right, y up, z to the reader; strands at integer x. Floating point, drawing only.
 */
(function (root) {
  "use strict";
  const H = Math.SQRT1_2; // half the distance between the two opposite edges of the regular tetrahedron
  const W = 1 / 6;        // half a ribbon: the middle third of an edge that is 1 wide in the view
  const INK = "#26303c", FACE = "#64748b";
  // strand kinds: V blue, W red, L purple, aether A green, form ribbon O gold; X Y Z = any strands
  const COL = { V: "#2c4f86", v: "#7ba0d8", k: "#b9cbe6", W: "#b23a2e", w: "#d98a80", L: "#7a4f86", l: "#b08cba", m: "#d3bfd9",
    A: "#3b8a78", O: "#c9a227", X: "#b45309", Y: "#475569", Z: "#7c8f1f", E: "#475569" };
  // a ribbon is a list of lanes [colour, from, to]; a quark W x F has a colour half and a flavour half
  const LANES = { u: [["W", 0, .5], ["v", .5, 1]], d: [["W", 0, .5], ["V", .5, 1]], "d̄": [["w", 0, .5], ["V", .5, 1]] };
  const lanes = (c) => LANES[c] || [[c, 0, 1]];
  const col = (c) => COL[c] || c;
  const lerp = (a, b, t) => a.map((v, i) => v + (b[i] - v) * t);
  const hex = (h) => [1, 3, 5].map((i) => parseInt(h.slice(i, i + 2), 16));
  const mix = (h, k, t) => "#" + hex(h).map((v, i) => Math.round(v + (hex(k)[i] - v) * t).toString(16).padStart(2, "0")).join("");
  const f = (v) => (Math.abs(v) < 5e-3 ? "0" : String(+v.toFixed(2)));

  /** Corners of the tetrahedron of sigma_i^e (columns i, i+1) centred at height y. */
  const tetra = (i, y, e) => ({ l: [i - .5, y, e * H], r: [i + 1.5, y, e * H], b: [i + .5, y - 1, -e * H], t: [i + .5, y + 1, -e * H] });
  /** The two strips of a lane [a, b] of each ribbon: [entry edge, fold edge, exit edge]. */
  function strips(q, a = 0, b = 1) {
    const s = (1 + a) / 3, t = (1 + b) / 3, seg = (p, r) => [lerp(p, r, s), lerp(p, r, t)];
    return { rise: [seg(q.l, q.b), seg(q.l, q.r), seg(q.t, q.r)], fall: [seg(q.b, q.r), seg(q.b, q.t), seg(q.l, q.t)] };
  }

  class Tangle {
    /** cols: strand kinds at columns 0, 1, ...; null leaves a column empty. */
    constructor(cols, o = {}) {
      this.items = []; this.tets = []; this.marks = []; this.cur = []; this.width = o.width || cols.length; this.labels = [];
      cols.forEach((c, x) => { if (c) this.start(x, c, 0); });
    }
    start(x, c, y) { this.cur[x] = { c, y, s: 0, z: 0 }; return this; }
    /** straight piece of the strand in column x up to height y, ending with slope s and depth z */
    run(x, y, s = 0, z = 0) {
      const a = this.cur[x];
      if (y - a.y > 1e-6 || a.s !== s) for (const [c, p, q] of lanes(a.c)) {
        const X = (t) => (2 * t - 1) * W;
        this.items.push({ c, pts: [[x + X(p), a.y + a.s * X(p), a.z * X(p)], [x + X(q), a.y + a.s * X(q), a.z * X(q)],
          [x + X(q), y + s * X(q), z * X(q)], [x + X(p), y + s * X(p), z * X(p)]] });
      }
      this.cur[x] = { c: a.c, y, s, z }; return this;
    }
    top(...xs) { return Math.max(...xs.map((x) => this.cur[x].y)); }
    /** sigma_i^e; the lowest place where the tetrahedra at most touch */
    cross(i, e) {
      let y = Math.max(this.cur[i].y, this.cur[i + 1].y) + .5;
      for (const t of this.tets) { const d = Math.abs(t.i - i); if (d < 2) y = Math.max(y, t.y + (d ? 1 : 2)); }
      if (!this.tets.length || this.lead) y = Math.max(y, this.top(i, i + 1) + .95);
      this.run(i, y - .5, -1, -2 * e * H); this.run(i + 1, y - .5, 1, 2 * e * H);
      const A = this.cur[i].c, B = this.cur[i + 1].c;
      this.tets.push({ i, y, e, rise: A, fall: B });
      // exit edges: column i has the edge l-t (slope +1), column i+1 the edge t-r (slope -1)
      this.cur[i] = { c: B, y: y + .5, s: 1, z: -2 * e * H }; this.cur[i + 1] = { c: A, y: y + .5, s: -1, z: 2 * e * H };
      this.lead = false; return this;
    }
    /** letters +-1, +-2, ... */
    word(w) { for (const g of w) this.cross(Math.abs(g) - 1, Math.sign(g)); return this; }
    level(y, ...xs) { for (const x of xs) this.run(x, y); return this; }
    /** smooth band along pts (a planar path), same lanes */
    band(c, path) {
      const n = path.map((p, k) => { const a = path[Math.max(0, k - 1)], b = path[Math.min(path.length - 1, k + 1)], d = Math.hypot(b[0] - a[0], b[1] - a[1]); return [(b[1] - a[1]) / d, -(b[0] - a[0]) / d]; });
      for (const [k, p, q] of lanes(c)) {
        const side = (t) => path.map((v, j) => [v[0] + n[j][0] * (2 * t - 1) * W, v[1] + n[j][1] * (2 * t - 1) * W, 0]);
        this.items.push({ c: k, pts: [...side(p), ...side(q).reverse()] });
      }
      return this;
    }
    /** strand in column x ends in column x2, dy higher, without a crossing */
    move(x, x2, dy = 1.1) {
      const a = this.cur[x]; if (a.s) this.run(x, a.y + .35);
      const y = this.cur[x].y, c = a.c;
      this.band(c, Array.from({ length: 25 }, (_, k) => { const t = k / 24; return [x + (x2 - x) * t * t * (3 - 2 * t), y + dy * t]; }));
      delete this.cur[x]; this.cur[x2] = { c, y: y + dy, s: 0, z: 0 }; return this;
    }
    arc(c, x1, x2, y, up) { const r = (x2 - x1) / 2, m = (x1 + x2) / 2; return this.band(c, Array.from({ length: 41 }, (_, k) => { const t = Math.PI * (1 - k / 40); return [m + r * Math.cos(t), y + (up ? 1 : -1) * r * Math.sin(t)]; })); }
    /** two strands meet and end; above, when given, keeps the arch over that height */
    cap(x1, x2, y) { y = Math.max(y || 0, this.top(x1, x2) + (this.cur[x1].s || this.cur[x2].s ? .35 : .25)); this.level(y, x1, x2); this.arc(this.cur[x1].c, x1, x2, y, true); this.high = Math.max(this.high || 0, y + (x2 - x1) / 2 + W); delete this.cur[x1]; delete this.cur[x2]; return this; }
    /** two strands begin; y is the height of the two legs */
    cup(x1, x2, c, c2, y) { this.arc(c, x1, x2, y, false); this.start(x1, c, y); return this.start(x2, c2 || c, y); }
    bead(x, text, o = {}) { const y = this.top(x) + (o.gap ?? .5); this.run(x, y); this.marks.push({ k: "bead", x, y, text, c: o.c || this.cur[x].c }); this.cur[x] = { ...this.cur[x], c: o.to || this.cur[x].c }; return this.run(x, y + .3); }
    box(x1, x2, text) { const xs = []; for (let x = x1; x <= x2; x++) xs.push(x); const y = this.top(...xs) + .55; this.level(y, ...xs); this.marks.push({ k: "box", x1, x2, y, text }); return this.level(y + .35, ...xs); }
    dot(x, y, c) { this.marks.push({ k: "dot", x, y, c: c || "A" }); return this; }
    /** strands xs (one kind) join into one strand in column x2 */
    join(xs, x2, c, dy = 1.1) { const y = this.top(...xs); this.level(y, ...xs); xs.forEach((x) => { const a = this.cur[x].c; this.band(a, Array.from({ length: 25 }, (_, k) => { const t = k / 24; return [x + (x2 - x) * t * t * (3 - 2 * t), y + dy * t]; })); delete this.cur[x]; }); this.start(x2, c, y + dy); return this.dot(x2, y + dy, c); }
    end(x, dy = .6) { const y = this.top(x) + dy; this.run(x, y); this.dot(x, y, this.cur[x].c); this.high = Math.max(this.high || 0, y + .1); delete this.cur[x]; return this; }
    /** n full turns of one ribbon; n > 0 winds like sigma^2 */
    turn(x, n = 1, len = 1.9) {
      const y = this.top(x) + .3; this.run(x, y); const c = this.cur[x].c, N = 32 * Math.abs(n), P = [];
      for (let k = 0; k <= N; k++) { const t = k / N, e = t * t * (3 - 2 * t), a = 2 * Math.PI * n * e, u = [Math.cos(a) * W, 0, -Math.sin(a) * W]; P.push([[x - u[0], y + len * t, -u[2]], [x + u[0], y + len * t, u[2]]]); }
      for (let k = 0; k < N; k++) this.items.push({ c, turn: 1, pts: [P[k][0], P[k][1], P[k + 1][1], P[k + 1][0]] });
      for (const j of [0, 1]) for (let k = 0; k < N; k++) this.items.push({ c, edge: 1, pts: [P[k][j], P[k + 1][j]] });
      this.cur[x] = { c, y: y + len, s: 0, z: 0 }; return this.run(x, y + len + .3);
    }
    shade(y1, y2, text) { this.marks.unshift({ k: "shade", y1, y2, text }); return this; }
    side(x, y, text, c) { this.labels.push({ x, y, text, c }); return this; }
    /** bring every open strand to one height and label the ends */
    close(bot = [], top = [], min = 0) {
      const xs = Object.keys(this.cur).map(Number).filter((x) => this.cur[x]);
      const h = Math.max(min, this.high || 0, ...xs.map((x) => this.cur[x].y + (this.cur[x].s ? .45 : 0)));
      xs.forEach((x) => this.run(x, h)); this.h = h;
      bot.forEach((t, x) => t && this.labels.push({ x, y: -.34, text: t })); top.forEach((t, x) => t && this.labels.push({ x, y: h + .36, text: t }));
      return this;
    }
    /** close the braid on n strands round the right-hand side */
    closure(n) {
      this.close(); const h = this.h, s = .62;
      for (let x = 0; x < n; x++) {
        const c = this.cur[x].c, X = 2 * n - 1 - x, r = (X - x) / 2, m = (X + x) / 2, p = [];
        for (let k = 0; k <= 30; k++) { const t = Math.PI * (1 - k / 30); p.push([m + r * Math.cos(t), h + s * r * Math.sin(t)]); }
        for (let k = 0; k <= 30; k++) { const t = Math.PI * k / 30; p.push([m + r * Math.cos(t), -s * r * Math.sin(t)]); }
        this.band(c, p);
      }
      this.width = 2 * n; this.pad = s * (n - .5) + W; return this;
    }
  }

  // ---------- text: V^{*}, T_{X}, letters in their strand colour ----------
  const esc = (s) => s.replace(/&/g, "&amp;").replace(/</g, "&lt;");
  function rich(s, o = {}) {
    const run = (t) => [...t.matchAll(/([A-Za-z]{2,}(?: [A-Za-z]{2,})*)|(⊗)|([A-ZΩ])|([a-zα-ωϖ∂]\u0304?)|([^A-Za-zΩα-ωϖ∂⊗]+)/gu)].map((m) => {
      if (m[1] && m[1] !== "ab") return m[1];
      if (m[2]) return `<tspan font-size="66%" dx="1.5" dy="-1.5">⊗</tspan><tspan dx="1.5" dy="1.5">\u200b</tspan>`;
      const key = m[3] ? { Ω: "O" }[m[3]] || m[3] : null;
      if (key && COL[key] && !o.plain) return `<tspan font-style="italic" font-weight="600" fill="${COL[key]}">${m[0]}</tspan>`;
      return m[1] || m[3] || m[4] ? `<tspan font-style="italic">${m[0]}</tspan>` : esc(m[0]);
    }).join("");
    return s.split(/([_^]\{[^}]*\})/).map((p) => { const m = p.match(/^([_^])\{(.*)\}$/); if (!m) return run(p); const d = m[1] === "_" ? 4 : -7; return `<tspan dy="${d}" font-size="72%">${run(m[2])}</tspan><tspan dy="${-d}">\u200b</tspan>`; }).join("");
  }
  const width = (s) => [...s.replace(/[_^]\{([^}]*)\}/g, (m, a) => a.slice(0, Math.ceil(a.length * .7))).replace(/\u0304/g, "")].length;
  const text = (x, y, s, z, o = {}) => `<text x="${f(x)}" y="${f(y)}" font-size="${z}" text-anchor="${o.a || "middle"}" fill="${o.c || INK}"${o.i ? ' font-style="italic"' : ""}>${o.raw ? esc(s) : rich(s, o)}</text>`;

  // ---------- drawing a tangle ----------
  function drawTangle(T, U, rx = 0, ry = 0) {
    const pad = T.pad || 0, side = .75, w = (T.width - 1 + 2 * side) * U, lab = T.pad ? 0 : .62, h = (T.h + 2 * (pad || lab)) * U, cx = (T.width - 1) / 2, cy = T.h / 2;
    const [ca, sa, cb, sb] = [Math.cos(ry), Math.sin(ry), Math.cos(rx), Math.sin(rx)];
    const V = ([x, y, z]) => { x -= cx; y -= cy; const X = ca * x + sa * z, Z = -sa * x + ca * z; return [X, cb * y - sb * Z, sb * y + cb * Z]; };
    const S = (p) => { const v = V(p); return [w / 2 + v[0] * U, h / 2 - v[1] * U]; };
    const P = (pts) => pts.map((p) => S(p).map(f).join(",")).join(" ");
    const poly = (pts, fill, op, extra = "") => `<polygon points="${P(pts)}" fill="${fill}"${op < 1 ? ` fill-opacity="${op}"` : ""}${extra}/>`;
    const nz = (a, b, c) => { const [A, B, C] = [a, b, c].map(V); return (B[0] - A[0]) * (C[1] - A[1]) - (B[1] - A[1]) * (C[0] - A[0]); };
    let o = "";
    for (const m of T.marks) if (m.k === "shade") { const a = S([-.62, m.y2, 0]), b = S([T.width - .38, m.y1, 0]); if (!rx && !ry) o += `<rect x="${f(a[0])}" y="${f(a[1])}" width="${f(b[0] - a[0])}" height="${f(b[1] - a[1])}" rx="5" fill="#c9a227" fill-opacity=".17"/>`; }
    const depth = (it) => it.pts.reduce((s, p) => s + V(p)[2], 0) / it.pts.length;
    for (const it of [...T.items].sort((a, b) => depth(a) - depth(b))) {
      const c = col(it.c);
      if (it.edge) { const near = depth(it) > .01; if (near) o += `<polyline points="${P(it.pts)}" fill="none" stroke="${mix(c, "#000000", .5)}" stroke-width="1.8" stroke-linecap="round"/>`; }
      else if (it.turn) { const fr = nz(it.pts[0], it.pts[1], it.pts[2]) > 0, k = fr ? c : mix(c, "#ffffff", .55); o += poly(it.pts, k, 1, ` stroke="${k}" stroke-width=".7"`); }
      else o += poly(it.pts, c, .92, ` stroke="${c}" stroke-width=".5" stroke-opacity=".9"`);
    }
    for (const t of T.tets) {
      const q = tetra(t.i, t.y, t.e), F = { b: ["l", "r", "b"], t: ["l", "r", "t"], l: ["b", "t", "l"], r: ["b", "t", "r"] };
      // the face with corner k missing its opposite: outward test against the fourth corner
      const face = (k) => { const a = F[k], d = ["l", "r", "b", "t"].find((x) => !a.includes(x)); const s = nz(q[a[0]], q[a[1]], q[a[2]]); const u = a.map((x) => q[x]), g = [0, 1, 2].map((j) => (u[0][j] + u[1][j] + u[2][j]) / 3); const e1 = u[1].map((v, j) => v - u[0][j]), e2 = u[2].map((v, j) => v - u[0][j]), n = [e1[1] * e2[2] - e1[2] * e2[1], e1[2] * e2[0] - e1[0] * e2[2], e1[0] * e2[1] - e1[1] * e2[0]], out = n.reduce((z, v, j) => z + v * (g[j] - q[d][j]), 0) > 0; return out ? s > 1e-9 : s < -1e-9; };
      const near = Object.fromEntries(Object.keys(F).map((k) => [k, face(k)]));
      const layer = (front) => {
        let s = "";
        for (const k in F) if (near[k] === front) s += poly(F[k].map((x) => q[x]), FACE, front ? .07 : .09);
        for (const [kind, c, f1, f2] of [["rise", t.rise, "b", "t"], ["fall", t.fall, "r", "l"]]) for (const [name, a, b] of lanes(c)) {
          const [p0, p1, p2] = strips(q, a, b)[kind], cc = col(name);
          for (const [fc, u, v, dark] of [[f1, p0, p1, 0], [f2, p1, p2, .2]]) if (near[fc] === front) {
            const k = mix(front ? cc : mix(cc, "#ffffff", .42), "#000000", front ? dark : dark / 2);
            s += poly([u[0], u[1], v[1], v[0]], k, front ? .95 : .9);
          }
        }
        return s;
      };
      const edges = [["l", "r", "b", "t"], ["b", "t", "l", "r"], ["l", "b", "b", "l"], ["b", "r", "b", "r"], ["l", "t", "t", "l"], ["t", "r", "t", "r"]];
      const line = (a, b, d) => { const [p, r] = [S(q[a]), S(q[b])]; return `<line x1="${f(p[0])}" y1="${f(p[1])}" x2="${f(r[0])}" y2="${f(r[1])}" stroke="${INK}" stroke-width="${d ? 1 : 1.4}"${d ? ' stroke-dasharray="4 3.5" stroke-opacity=".8"' : ""} stroke-linecap="round"/>`; };
      const vis = ([, , f1, f2]) => near[f1] || near[f2];
      o += layer(false) + edges.filter((e) => !vis(e)).map(([a, b]) => line(a, b, 1)).join("") + layer(true) + edges.filter(vis).map(([a, b]) => line(a, b, 0)).join("");
    }
    for (const m of T.marks) {
      if (m.k === "dot") { const p = S([m.x, m.y, .02]); o += `<circle cx="${f(p[0])}" cy="${f(p[1])}" r="${f(.1 * U)}" fill="#fff" stroke="${col(m.c)}" stroke-width="2"/>`; }
      if (m.k === "bead") { const p = S([m.x, m.y, .02]), r = Math.max(.27, .13 + .11 * width(m.text)); o += `<ellipse cx="${f(p[0])}" cy="${f(p[1])}" rx="${f(r * U)}" ry="${f(.27 * U)}" fill="#fff" stroke="${mix(col(lanes(m.c)[0][0]), "#000000", .15)}" stroke-width="1.8"/>` + text(p[0], p[1] + 5, m.text, 15, { plain: 1 }); }
      if (m.k === "box") { const a = S([m.x1 - .35, m.y + .27, .02]), b = S([m.x2 + .35, m.y - .27, .02]); o += `<rect x="${f(Math.min(a[0], b[0]))}" y="${f(a[1])}" width="${f(Math.abs(b[0] - a[0]))}" height="${f(b[1] - a[1])}" rx="4" fill="#fff" stroke="${INK}" stroke-width="1.5"/>` + text((a[0] + b[0]) / 2, (a[1] + b[1]) / 2 + 5, m.text, 15, { plain: 1 }); }
    }
    for (const l of T.labels) { const p = S([l.x, l.y, 0]); o += text(p[0], p[1] + 5, l.text, 16, l.c ? { c: col(l.c) } : {}); }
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

  /** a card {cd, eq, U}: diagram on the left, then the equation in ribbons */
  function drawCard(card, o = {}) {
    const parts = [], gap = 16;
    if (card.cd) parts.push({ ...drawDiagram(...card.cd()), after: 26 });
    const rows = [[]]; for (const e of card.eq()) { if (e === "\n") rows.push([]); else rows.at(-1).push(e); }
    const sets = rows.map((r) => r.map((e) => (typeof e === "string" ? { svg: null, t: e, w: width(e) * 9.6 + 8, h: 24 } : drawTangle(e, e.U || card.U || 42, o.rx, o.ry))));
    const rw = (r) => r.reduce((s, p) => s + p.w + gap, -gap), rh = (r) => Math.max(...r.map((p) => p.h));
    const ew = Math.max(...sets.map(rw)), eh = sets.reduce((s, r) => s + rh(r) + 10, -10), cw = parts.length ? parts[0].w + 26 : 0;
    const under = cw + ew > 900 && parts.length ? 1 : 0;
    const Wd = Math.ceil((under ? Math.max(cw, ew) : cw + ew) + 16), Ht = Math.ceil((under ? parts[0].h + 14 + eh : Math.max(eh, parts.length ? parts[0].h : 0)) + 16);
    let s = "", y0 = 8 + (under ? parts[0].h + 14 : (Ht - 16 - eh) / 2);
    if (parts.length) s += `<g transform="translate(${f(8)},${f(under ? 8 : 8 + (Ht - 16 - parts[0].h) / 2)})">${parts[0].svg}</g>`;
    for (const r of sets) { let x = 8 + (under ? 0 : cw); const h = rh(r); for (const p of r) { s += p.svg === null ? text(x + p.w / 2, y0 + h / 2 + 7, p.t, 20, { plain: 1 }) : `<g transform="translate(${f(x)},${f(y0 + (h - p.h) / 2)})">${p.svg}</g>`; x += p.w + gap; } y0 += h + 10; }
    return { svg: s, w: Wd, h: Ht };
  }
  /** do two tetrahedra in neighbouring slots, one step apart, share an edge in space? */
  const touching = (e1, e2, up = 1) => { const a = tetra(0, 1, e1), b = tetra(1, 1 + up, e2), same = (p, q) => p.every((v, i) => Math.abs(v - q[i]) < 1e-12); return up > 0 ? same(a.t, b.l) && same(a.r, b.b) : same(a.r, b.t) && same(a.b, b.l); };

  root.TetraRibbons = { Tangle, tetra, strips, touching, drawCard, drawTangle, drawDiagram, COL, H, rich };
})(typeof window === "undefined" ? globalThis : window);
