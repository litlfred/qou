/* The closed walk of a 3-strand braid word on Bring's {5,4} map, from the dessin of Bring's surface
   (hurwitz-dart-walk-and-chevalley-weil-a5, item 2; Lean QOU/BringsSurface/HurwitzDartWalkAndChevalleyWeilA5.lean,
   sorry-free). The 120 darts (sides with a direction) are S5. The word acts on the Belyi triple
   tau_Bring = (A, S, L^-1) by Hurwitz moves, giving darts (h0, h1, h2); each dart has one shortest walk in a
   fixed table, and the four walks of h0, h1, h2 and (h0 h1 h2)^-1 join into a walk that comes back to where
   it started. Only the starting side is free, and every side is like every other under the symmetries. */
(function () {
  // permutations of {0..4} as arrays, multiplied as in Mathlib: (f * g)(x) = f(g(x))
  const id = [0, 1, 2, 3, 4],
    mul = (f, g) => g.map((x) => f[x]),
    inv = (f) => {
      const r = [];
      f.forEach((y, x) => (r[y] = x));
      return r;
    },
    swap = (i, j) => id.map((x) => (x === i ? j : x === j ? i : x)),
    eq = (f, g) => f.every((x, i) => x === g[i]);
  const S = mul(mul(swap(1, 2), swap(2, 3)), swap(3, 4)),
    A = swap(0, 1),
    MOVE = { A, L: mul(A, S), R: mul(A, mul(S, mul(S, S))), G: mul(A, mul(S, S)) };
  const tau = [A, S, inv(MOVE.L)];
  // the Lehmer index the Lean table is keyed by
  function lehmer(g) {
    const [p0, p1, p2, p3] = g,
      a1 = p1 - (p1 > p0),
      a2 = p2 - (p2 > p0) - (p2 > p1),
      a3 = p3 - (p3 > p0) - (p3 > p1) - (p3 > p2);
    return ((p0 * 4 + a1) * 3 + a2) * 2 + a3;
  }
  // letter l > 0 is sigma_(l-1), l < 0 its inverse; Hurwitz moves as in the Lean file
  function hurwitz(letters, t = tau) {
    let [a, b, c] = t;
    for (const l of letters) {
      if (l === 1) [a, b, c] = [mul(mul(a, b), inv(a)), a, c];
      else if (l === -1) [a, b, c] = [b, mul(mul(inv(b), a), b), c];
      else if (l === 2) [a, b, c] = [a, mul(mul(b, c), inv(b)), b];
      else if (l === -2) [a, b, c] = [a, c, mul(mul(inv(c), b), c)];
      else return null;
    }
    return [a, b, c];
  }
  const evalWalk = (moves, d = id) => [...moves].reduce((g, m) => mul(g, MOVE[m]), d);
  // the four legs of W(beta; tau_Bring), or null for a word on more than three strands
  function legs(word, table) {
    if (word.strands > 3) return null;
    const h = hurwitz(word.letters);
    if (!h) return null;
    return [h[0], h[1], h[2], inv(mul(mul(h[0], h[1]), h[2]))].map((g) => table[lehmer(g)]);
  }
  // Walk the moves on the simulator's tiling. faces: the corners of each pentagon in one turning order.
  // A side with a direction is [tail, head]; a move goes along it, then turns: G straight on, L and R round a
  // pentagon, A back. Returns the sides gone along, each as [pentagon, side, +1 or -1].
  function walkOn(faces, moves, start = [faces[0][0], faces[0][1]]) {
    const turn = ([a, b]) => {
      // the next side round the corner a, in the turning order of the faces
      for (const f of faces) {
        const k = f.indexOf(a);
        if (k >= 0 && f[(k + 4) % 5] === b) return [a, f[(k + 1) % 5]];
      }
      throw Error("not a side");
    };
    const side = (a, b) => {
      for (const [p, f] of faces.entries())
        for (let k = 0; k < 5; k++) {
          if (f[k] === a && f[(k + 1) % 5] === b) return [p, k, 1];
          if (f[k] === b && f[(k + 1) % 5] === a) return [p, k, -1];
        }
      throw Error("not a side");
    };
    const k = { A: 0, L: 1, G: 2, R: 3 },
      out = [];
    let d = start;
    for (const m of moves) {
      out.push(side(d[0], d[1]));
      d = [d[1], d[0]];
      for (let i = 0; i < k[m]; i++) d = turn(d);
    }
    return { sides: out, end: d, turn };
  }
  const api = { id, mul, inv, eq, S, A, MOVE, tau, lehmer, hurwitz, evalWalk, legs, walkOn };
  if (typeof module !== "undefined") module.exports = api;
  globalThis.BringDessin = api;
})();
