/* Bring's surface as the {5,4} tiling of the hyperbolic plane, divided by a surface group.
   Points of the plane are vectors (x, y, t) with t^2 - x^2 - y^2 = 1, isometries are 3x3 matrices (row major).
   Turning a pentagon by 2 pi/5 is r, the half-turn about the middle of a side is e. They go to the permutations
   R and A of five letters, and the group of Bring's surface is what goes to the identity. */
const Bring = (() => {
  const id5 = [0, 1, 2, 3, 4];
  const pm = (a, b) => b.map((i) => a[i]); // (a b)(i) = a(b(i))
  const pinv = (a) => {
    const o = [];
    a.forEach((v, i) => (o[v] = i));
    return o;
  };
  const swap = (i, j) => {
    const p = id5.slice();
    p[i] = j;
    p[j] = i;
    return p;
  };
  const S = pm(pm(swap(1, 2), swap(2, 3)), swap(3, 4)),
    A = swap(0, 1),
    R = pm(A, S);
  const even = (p) => {
    let c = 0;
    for (let i = 0; i < 5; i++) for (let j = i + 1; j < 5; j++) c += p[i] > p[j];
    return c % 2 === 0;
  };
  const conj = (g, x) => pm(pm(g, x), pinv(g));

  // the numbers used in the paper's picture: the corner of the icosahedron below a pentagon
  const names = ["24310", "32410", "20413", "32041", "40123", "14302", "24103", "12340", "30421", "43021", "43102", "13042"];
  const nameOf = Object.fromEntries(names.map((n, i) => [n, i + 1]));

  const mul = (a, b) => {
    const o = new Array(9);
    for (let i = 0; i < 3; i++)
      for (let j = 0; j < 3; j++) o[3 * i + j] = a[3 * i] * b[j] + a[3 * i + 1] * b[3 + j] + a[3 * i + 2] * b[6 + j];
    return o;
  };
  const ap = (m, p) => [
    m[0] * p[0] + m[1] * p[1] + m[2] * p[2],
    m[3] * p[0] + m[4] * p[1] + m[5] * p[2],
    m[6] * p[0] + m[7] * p[1] + m[8] * p[2],
  ];
  const inv = (m) => [m[0], m[3], -m[6], m[1], m[4], -m[7], -m[2], -m[5], m[8]];
  const I3 = [1, 0, 0, 0, 1, 0, 0, 0, 1];
  const rot = (a) => {
    const c = Math.cos(a),
      s = Math.sin(a);
    return [c, -s, 0, s, c, 0, 0, 0, 1];
  };
  const push = (d) => {
    const c = Math.cosh(d),
      s = Math.sinh(d);
    return [c, 0, s, 0, 1, 0, s, 0, c];
  }; // along +x
  const pushTo = (dx, dy) => {
    const d = Math.hypot(dx, dy);
    if (d < 1e-12) return I3;
    const a = Math.atan2(dy, dx);
    return mul(mul(rot(a), push(d)), rot(-a));
  };
  const lor = (a, b) => a[0] * b[0] + a[1] * b[1] - a[2] * b[2];
  const cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], -(a[0] * b[1] - a[1] * b[0])]; // Lorentz cross product
  const fix = (m) => {
    // remove rounding drift from a product of isometries
    let t = [m[2], m[5], m[8]];
    let k = 1 / Math.sqrt(-lor(t, t));
    t = t.map((v) => v * k);
    let x = [m[0], m[3], m[6]];
    k = lor(x, t);
    x = x.map((v, i) => v + k * t[i]);
    k = 1 / Math.sqrt(lor(x, x));
    x = x.map((v) => v * k);
    let y = [m[1], m[4], m[7]];
    k = lor(y, t);
    y = y.map((v, i) => v + k * t[i]);
    k = lor(y, x);
    y = y.map((v, i) => v - k * x[i]);
    k = 1 / Math.sqrt(lor(y, y));
    y = y.map((v) => v * k);
    return [x[0], y[0], t[0], x[1], y[1], t[1], x[2], y[2], t[2]];
  };

  const inR = Math.acosh(Math.cos(Math.PI / 4) / Math.sin(Math.PI / 5)); // centre to side
  const outR = Math.acosh(1 / (Math.tan(Math.PI / 5) * Math.tan(Math.PI / 4))); // centre to corner
  const polar = (d, a) => [Math.sinh(d) * Math.cos(a), Math.sinh(d) * Math.sin(a), Math.cosh(d)];
  const r = rot((2 * Math.PI) / 5),
    e = mul(mul(push(inR), rot(Math.PI)), push(-inR));
  const corner = (k) => polar(outR, ((2 * k - 1) * Math.PI) / 5); // side k joins corner k and corner k+1
  const sideNormal = [...Array(5).keys()].map((k) => {
    const a = (2 * Math.PI * k) / 5;
    return [Math.cosh(inR) * Math.cos(a), Math.cosh(inR) * Math.sin(a), Math.sinh(inR)];
  });
  const rk = [...Array(5).keys()].map((k) => rot((2 * Math.PI * k) / 5)),
    Rk = [id5];
  for (let k = 1; k < 5; k++) Rk.push(pm(Rk[k - 1], R));
  const stepM = rk.map((m) => mul(m, e)),
    stepG = Rk.map((g) => pm(g, A)),
    stepInv = stepM.map(inv);

  // one chosen permutation for each of the 24 pentagons
  const reps = [],
    repIndex = {},
    turnOf = {};
  {
    const q = [id5],
      seen = new Set();
    while (q.length) {
      const g = q.shift();
      if (seen.has(g.join(""))) continue;
      const i = reps.length;
      reps.push(g);
      for (let k = 0; k < 5; k++) {
        const h = pm(g, Rk[k]).join("");
        seen.add(h);
        repIndex[h] = i;
        turnOf[h] = k;
      }
      for (let k = 0; k < 5; k++) q.push(pm(g, stepG[k]));
    }
  }
  const pentagons = reps.map((g) => {
    const x = conj(g, R),
      ram = even(g),
      y = ram ? x : pm(x, x);
    return { g, ram, number: nameOf[y.join("")] };
  });
  // turn a tile (m, g) so that g is the chosen permutation of its pentagon
  const settle = (m, g) => {
    const h = g.join(""),
      k = turnOf[h];
    return { m: k ? mul(m, rk[5 - k]) : m, p: repIndex[h] };
  };

  // which pentagon a point lies in, and where in it
  function fold(p) {
    let g = id5;
    for (let n = 0; n < 200; n++) {
      let best = -1,
        far = 1e-12;
      for (let k = 0; k < 5; k++) {
        const d = lor(p, sideNormal[k]);
        if (d > far) {
          far = d;
          best = k;
        }
      }
      if (best < 0) break;
      p = ap(stepInv[best], p);
      g = pm(g, stepG[best]);
    }
    const h = g.join(""),
      k = turnOf[h];
    return { p: repIndex[h], q: k ? ap(rk[k], p) : p };
  }

  // all pentagons whose centre is within distance rad
  function tiles(rad) {
    const out = [],
      seen = new Set(),
      key = (m) => Math.round(m[2] * 1e4) + "," + Math.round(m[5] * 1e4);
    const q = [[I3, id5]];
    seen.add(key(I3));
    const lim = Math.cosh(rad);
    for (let i = 0; i < q.length; i++) {
      const [m, g] = q[i];
      out.push({ ...settle(m, g), raw: m, g, d: Math.acosh(Math.max(1, m[8])) });
      for (let k = 0; k < 5; k++) {
        const n = fix(mul(m, stepM[k]));
        if (n[8] > lim) continue;
        const s = key(n);
        if (seen.has(s)) continue;
        seen.add(s);
        q.push([n, pm(g, stepG[k])]);
      }
    }
    return out;
  }
  // across side k of pentagon p: which pentagon, and the isometry from its own coordinates
  const across = (p, k) => settle(stepM[k], pm(reps[p], stepG[k]));

  // corners of the surface: each is met by four pentagons. cornerId[p][k] is the corner k of pentagon p
  const cornerId = reps.map(() => []);
  let nCorners = 0;
  for (let p = 0; p < 24; p++)
    for (let k = 0; k < 5; k++)
      if (cornerId[p][k] === undefined) {
        let a = p,
          b = k;
        do {
          cornerId[a][b] = nCorners;
          const t = across(a, b),
            v = corner(b);
          let hit = -1; // cross the side that starts at the corner
          for (let j = 0; j < 5; j++) {
            const w = ap(t.m, corner(j));
            if (Math.hypot(w[0] - v[0], w[1] - v[1]) < 1e-7) hit = j;
          }
          a = t.p;
          b = hit;
        } while (a !== p || b !== k);
        nCorners++;
      }

  // frame of a geodesic: a matrix that carries the x axis to it
  function axis(m) {
    const len = Math.acosh((m[0] + m[4] + m[8] - 1) / 2);
    const mi = inv(m),
      sum = m.map((v, i) => v - mi[i]);
    // m - m^-1 = 2 sinh(len) * (generator); its kernel is the normal of the axis
    const n0 = [sum[5], -sum[2], sum[1]];
    let k = 1 / Math.sqrt(lor(n0, n0));
    let n = n0.map((v) => v * k);
    const f = 1 / Math.sqrt(1 + n[2] * n[2]);
    const o = [n[2] * n[0] * f, n[2] * n[1] * f, (1 + n[2] * n[2]) * f]; // point nearest the origin
    let d = cross(n, o).map((v) => v);
    k = 1 / Math.sqrt(lor(d, d));
    d = d.map((v) => v * k);
    let F = [d[0], n[0], o[0], d[1], n[1], o[1], d[2], n[2], o[2]];
    const det = F[0] * (F[4] * F[8] - F[5] * F[7]) - F[1] * (F[3] * F[8] - F[5] * F[6]) + F[2] * (F[3] * F[7] - F[4] * F[6]);
    if (det < 0) F = [F[0], -F[1], F[2], F[3], -F[4], F[5], F[6], -F[7], F[8]];
    const w = ap(inv(F), ap(m, o));
    if (w[0] < 0) F = mul(F, rot(Math.PI));
    return { len, F };
  }
  return {
    pm,
    pinv,
    id5,
    R,
    A,
    conj,
    even,
    mul,
    ap,
    inv,
    I3,
    rot,
    push,
    pushTo,
    lor,
    fix,
    inR,
    outR,
    polar,
    r,
    e,
    corner,
    sideNormal,
    reps,
    pentagons,
    settle,
    fold,
    tiles,
    across,
    cornerId,
    nCorners,
    axis,
    stepM,
    stepG,
    turnOf,
    repIndex,
    rk,
    Rk,
  };
})();
globalThis.Bring = Bring;
