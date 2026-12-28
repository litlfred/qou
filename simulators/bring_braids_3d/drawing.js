/* The parts of the drawing that need no screen: words, strands and the smooth solid.
   A word is {strands, letters}; the letter l > 0 is sigma_(l-1) and l < 0 its inverse, as in lib/particles.mjs.
   Checked by tests/bring-braids-3d.test.mjs. */
const BringDrawing = (() => {
  const { PI } = Math;
  // V(s)^3 with V(s) = sigma_s sigma_(s+1)^-1, the ruled bond of six crossings
  const cube = (s) => [s, -(s + 1), s, -(s + 1), s, -(s + 1)];
  // The word of a nucleus: one nucleon word on each block of three strands (protons first), then the bonds.
  // bond: "cube" (six crossings a bond), "one" (one crossing: pn and pp as sigma, nn as its inverse) or "free".
  function nucleus(nucleon, z, n, bond) {
    const A = z + n,
      letters = [];
    for (let k = 0; k < A; k++) for (const l of nucleon) letters.push(l > 0 ? l + 3 * k : l - 3 * k);
    for (let k = 0; k < A - 1; k++) {
      if (bond === "cube") letters.push(...cube(3 * k + 3));
      if (bond === "one") letters.push(k >= z ? -(3 * k + 3) : 3 * k + 3);
    }
    return { strands: 3 * A, letters };
  }
  // The torus knot T(m, n) as the closure of (sigma_0 ... sigma_(m-2))^n
  const torus = (m, n) => ({
    strands: m,
    letters: Array.from({ length: n }, () => Array.from({ length: m - 1 }, (_, i) => i + 1)).flat(),
  });
  function columns(w) {
    // letters that touch different strands share a column
    const free = Array(w.strands).fill(0);
    let n = 0;
    const at = w.letters.map((l) => {
      const i = Math.abs(l) - 1,
        c = Math.max(free[i], free[i + 1]);
      free[i] = free[i + 1] = c + 1;
      n = Math.max(n, c + 1);
      return c;
    });
    return { at, n: Math.max(n, 1) };
  }
  function components(w) {
    const at = [...Array(w.strands).keys()];
    for (const l of w.letters) {
      const g = Math.abs(l) - 1;
      [at[g], at[g + 1]] = [at[g + 1], at[g]];
    }
    const perm = [];
    at.forEach((s, p) => (perm[s] = p));
    const c = Array(w.strands).fill(-1);
    let n = 0;
    for (let s = 0; s < w.strands; s++)
      if (c[s] < 0) {
        for (let t = s; c[t] < 0; t = perm[t]) c[t] = n;
        n++;
      }
    return { c, n };
  }
  // Strands as smooth paths. A strand is a list of runs, a run is a list of [along 0..1, position].
  // At full crossing length a strand is the quadratic B-spline through its positions at the column ends; with
  // shorter crossings it moves by a cubic and rests in between. Either way a letter gives exactly one crossing.
  function strands(w) {
    const { at, n } = columns(w),
      m = w.strands,
      move = [...Array(n)].map(() => new Int8Array(m)),
      over = [...Array(n)].map(() => new Int8Array(m));
    w.letters.forEach((l, i) => {
      const c = at[i],
        k = Math.abs(l) - 1;
      move[c][k] = 1;
      move[c][k + 1] = -1;
      over[c][k] = l > 0 ? 1 : 0;
      over[c][k + 1] = l > 0 ? 0 : 1;
    });
    const before = (c, j) => {
      const q = move[(c + n - 1) % n];
      return j > 0 && q[j - 1] === 1 ? j - 1 : j + 1 < m && q[j + 1] === -1 ? j + 1 : j;
    };
    return {
      n,
      make(near, len, M) {
        // len: share of a column taken by a crossing, M: steps in it
        const whole = len > 0.985,
          runs = [],
          pos = [...Array(m).keys()];
        const path = (c, j) => {
          const d = move[c][j];
          if (!whole) return { still: !d, x: (t) => j + d * t * t * (3 - 2 * t), v: (t) => 6 * d * t * (1 - t) };
          const P = [before(c, j), j, j + d, j + d + move[(c + 1) % n][j + d]];
          const at = (t, f) => (t < 0.5 ? f(t, P[0], P[1], P[2]) : f(t - 1, P[1], P[2], P[3]));
          return {
            still: P.every((x) => x === j),
            x: (t) => at(t, (s, a, b, e) => (a * (0.5 - s) ** 2) / 2 + b * (0.75 - s * s) + (e * (0.5 + s) ** 2) / 2),
            v: (t) => at(t, (s, a, b, e) => a * (s - 0.5) - 2 * b * s + e * (s + 0.5)),
          };
        };
        const cur = pos.map((s) => ({ s, pts: [] })),
          u0 = (1 - len) / 2;
        for (let c = 0; c < n; c++) {
          const next = pos.slice();
          for (let j = 0; j < m; j++) {
            const s = pos[j],
              d = move[c][j];
            const me = path(c, j);
            next[j + d] = s;
            if (me.still) {
              cur[s].pts.push([c / n, j], [(c + 1) / n, j]);
              continue;
            }
            const it = d && !over[c][j] ? path(c, j + d) : null; // the strand that passes over this one
            if (u0 > 0) cur[s].pts.push([c / n, j]);
            for (let k = 0; k <= M; k++) {
              const t = k / M,
                x = me.x(t);
              if (it && near(Math.abs(x - it.x(t)), it.v(t))) {
                if (cur[s].pts.length) {
                  runs.push(cur[s]);
                  cur[s] = { s, pts: [] };
                }
                continue;
              }
              cur[s].pts.push([(c + u0 + len * t) / n, x]);
            }
            if (u0 > 0) cur[s].pts.push([(c + 1) / n, j + d]);
          }
          next.forEach((s, j) => (pos[j] = s));
        }
        return [...runs, ...cur]
          .map((q) => ({ s: q.s, pts: q.pts.filter((p, i) => !i || p[0] - q.pts[i - 1][0] > 1e-7) }))
          .filter((q) => q.pts.length > 1);
      },
    };
  }

  // A wedge of a pentagon (72 degrees at the centre) onto a wedge of the solid's triangular grid (60 degrees).
  // The affine map would bend every line that passes from one wedge to the next. Turning about the centre
  // and stretching, which becomes the exact edge-to-edge map at the side, keeps lines smooth near the centre.
  // r is the radius in units of the corner radius (Klein model), th the angle in the wedge; [u, v] are the
  // grid coordinates, 0 <= u + v <= 1.
  const wedgeEdge = (th) => Math.cos(PI / 5) / Math.cos(th - PI / 5);
  const gridEdge = (ph) => Math.cos(PI / 6) / Math.cos(ph - PI / 6);
  const radius = (t, th) => {
    const w = t ** 4;
    return t * ((1 - w) * 1.03 * wedgeEdge(th) + w * gridEdge((th * 5) / 6));
  };
  function toGrid(r, th) {
    const ph = (th * 5) / 6,
      R = radius(Math.min(1, r / wedgeEdge(th)), th) / Math.sin(PI / 3);
    return [R * Math.sin(PI / 3 - ph), R * Math.sin(ph)];
  }
  function fromGrid(u, v) {
    const x = u + v / 2,
      y = (v * Math.sqrt(3)) / 2,
      R = Math.hypot(x, y),
      th = (Math.atan2(y, x) * 6) / 5;
    let lo = 0,
      hi = 1;
    for (let i = 0; i < 40; i++) {
      const t = (lo + hi) / 2;
      if (radius(t, th) < R) lo = t;
      else hi = t;
    }
    return [hi * wedgeEdge(th), th];
  }

  // One round of Loop subdivision of the closed surface, stored as 24 x 5 triangular grids of side n.
  function subdivide(sh) {
    const n = sh.n,
      N2 = 2 * n,
      T = (k) => ((k + 1) * (k + 2)) / 2,
      rows = (k) => {
        const o = [];
        let c = 0;
        for (let i = 0; i <= k; i++) {
          o.push(c);
          c += k + 1 - i;
        }
        return o;
      },
      ra = rows(n),
      G = (p, k, i, j) => sh.grid[(p * 5 + k) * T(n) + ra[i] + j],
      nv = sh.pos.length / 3,
      pos = sh.pos;
    const mid = new Map(),
      nb = [...Array(nv)].map(() => new Set()),
      key = (a, b) => (a < b ? a * nv + b : b * nv + a),
      tri = (a, b, c) => {
        for (const [x, y, z] of [
          [a, b, c],
          [b, c, a],
          [c, a, b],
        ]) {
          nb[x].add(y);
          nb[y].add(x);
          const k = key(x, y);
          if (!mid.has(k)) mid.set(k, { id: nv + mid.size, a: x, b: y, o: [] });
          mid.get(k).o.push(z);
        }
      };
    for (let p = 0; p < 24; p++)
      for (let k = 0; k < 5; k++)
        for (let i = 0; i < n; i++)
          for (let j = 0; i + j < n; j++) {
            tri(G(p, k, i, j), G(p, k, i + 1, j), G(p, k, i, j + 1));
            if (i + j < n - 1) tri(G(p, k, i + 1, j), G(p, k, i + 1, j + 1), G(p, k, i, j + 1));
          }
    const out = new Array(3 * (nv + mid.size));
    for (let v = 0; v < nv; v++) {
      const d = nb[v].size,
        be = (5 / 8 - (3 / 8 + Math.cos((2 * PI) / d) / 4) ** 2) / d;
      for (let c = 0; c < 3; c++) {
        let s = 0;
        for (const u of nb[v]) s += pos[3 * u + c];
        out[3 * v + c] = (1 - d * be) * pos[3 * v + c] + be * s;
      }
    }
    for (const e of mid.values())
      for (let c = 0; c < 3; c++)
        out[3 * e.id + c] = (3 / 8) * (pos[3 * e.a + c] + pos[3 * e.b + c]) + (pos[3 * e.o[0] + c] + pos[3 * e.o[1] + c]) / 8;
    const grid = [];
    for (let p = 0; p < 24; p++)
      for (let k = 0; k < 5; k++)
        for (let i = 0; i <= N2; i++)
          for (let j = 0; i + j <= N2; j++) {
            const a = i >> 1,
              b = j >> 1,
              m = (x, y) => mid.get(key(x, y)).id;
            grid.push(
              !(i & 1) && !(j & 1)
                ? G(p, k, a, b)
                : i & 1 && !(j & 1)
                  ? m(G(p, k, a, b), G(p, k, a + 1, b))
                  : j & 1 && !(i & 1)
                    ? m(G(p, k, a, b), G(p, k, a, b + 1))
                    : m(G(p, k, a, b + 1), G(p, k, a + 1, b)),
            );
          }
    return { n: N2, scale: sh.scale, pos: out, grid };
  }
  // The same closed link with fewer strands, by Markov moves: rotate the word (a conjugation), cancel a letter
  // next to its inverse, and remove the top or bottom strand when its generator occurs exactly once.
  // A strand that no letter touches is a separate unknot and stays.
  // least: the fewest strands to keep (2 for the ring drawing; 1 lets a lone crossing go too)
  function simplest(w, least = 2) {
    let L = w.letters.slice(),
      n = w.strands,
      moved = true;
    const moves = []; // each removed strand: which side, and the sign of the letter that went with it
    const rot = (i) => L.slice(i).concat(L.slice(0, i));
    while (moved) {
      moved = false;
      for (let i = 0; i < L.length && L.length > 1; i++) {
        const j = (i + 1) % L.length;
        if (L[i] === -L[j]) {
          L = i < j ? L.filter((_, k) => k !== i && k !== j) : L.slice(1, -1);
          moved = true;
          break;
        }
      }
      if (moved) continue;
      if (n > 1) {
        const top = L.filter((l) => Math.abs(l) === n - 1).length,
          bot = L.filter((l) => Math.abs(l) === 1).length;
        if (top === 1 && n > least) {
          L = rot(L.findIndex((l) => Math.abs(l) === n - 1) + 1);
          moves.push({ side: "top", sign: Math.sign(L[L.length - 1]) });
          L = L.slice(0, -1);
          n--;
          moved = true;
        } else if (bot === 1 && n > least) {
          L = rot(L.findIndex((l) => Math.abs(l) === 1) + 1);
          moves.push({ side: "bottom", sign: Math.sign(L[L.length - 1]) });
          L = L.slice(0, -1).map((l) => (l > 0 ? l - 1 : l + 1));
          n--;
          moved = true;
        }
      }
    }
    return { ...w, strands: n, letters: L, moves };
  }
  return { cube, nucleus, torus, columns, components, strands, simplest, toGrid, fromGrid, subdivide };
})();
globalThis.BringDrawing = BringDrawing;
