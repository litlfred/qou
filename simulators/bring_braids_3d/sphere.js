// Three wireframe pictures of the sphere beside Bring's surface, drawn on a 2D canvas. Drag to turn.
//   cover: Bring's surface as a three-sheeted cover of the sphere, branched over the 12 corners of an icosahedron
//          (fig:bring-plane-to-sphere).
//   tetra: the sphere cut by the rotation group of the tetrahedron. A drawing only: no block of the paper ties it
//          to Bring's surface.
//   kepler: Kepler's small stellated dodecahedron, whose surface with the conformal structure of its faces is
//          Bring's curve (rem:bring-kepler-small-stellated, Weber 2005).
(function () {
  "use strict";
  const phi = (1 + Math.sqrt(5)) / 2;
  const norm = (v) => {
    const k = Math.hypot(...v);
    return v.map((x) => x / k);
  };
  const dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
  const ico = [];
  for (const a of [-1, 1]) for (const b of [-1, 1]) ico.push([0, a, b * phi], [a, b * phi, 0], [b * phi, 0, a]);
  const V = ico.map(norm);
  const pairs = (d) => {
    const o = [];
    for (let i = 0; i < 12; i++) for (let j = i + 1; j < 12; j++) if (Math.abs(dot(V[i], V[j]) - d) < 1e-6) o.push([i, j]);
    return o;
  };
  const edges = pairs(1 / Math.sqrt(5)), // 30 edges of the icosahedron
    star = pairs(-1 / Math.sqrt(5)); // 30 edges of the small stellated dodecahedron
  const faces = [];
  for (let i = 0; i < 12; i++)
    for (let j = i + 1; j < 12; j++)
      for (let k = j + 1; k < 12; k++) {
        const n = 1 / Math.sqrt(5);
        if ([dot(V[i], V[j]), dot(V[j], V[k]), dot(V[i], V[k])].every((d) => Math.abs(d - n) < 1e-6)) faces.push([i, j, k]);
      }
  const arc = (a, b, m = 16) => {
    const o = [];
    for (let t = 0; t <= m; t++) o.push(norm(a.map((x, i) => x * (1 - t / m) + b[i] * (t / m))));
    return o;
  };
  // the tetrahedral tiling: 4 corners of a tetrahedron, their 6 edges, and the barycentric cut into 24 triangles
  const T = [
    [1, 1, 1],
    [1, -1, -1],
    [-1, 1, -1],
    [-1, -1, 1],
  ].map(norm);
  function draw(cv, mode, R) {
    const g = cv.getContext("2d"),
      W = cv.width,
      H = cv.height,
      s = 0.36 * Math.min(W, H),
      dark = getComputedStyle(document.documentElement).getPropertyValue("--ink") || "#16181c";
    g.clearRect(0, 0, W, H);
    const P = (v, r = 1) => {
      const x = [0, 1, 2].map((i) => R[3 * i] * v[0] + R[3 * i + 1] * v[1] + R[3 * i + 2] * v[2]);
      return [W / 2 + s * r * x[0], H / 2 - s * r * x[1], x[2]];
    };
    const line = (pts, r, col, wd, back) => {
      // front part solid, back part faint
      for (let i = 0; i + 1 < pts.length; i++) {
        const a = P(pts[i], typeof r === "function" ? r(pts[i]) : r),
          b = P(pts[i + 1], typeof r === "function" ? r(pts[i + 1]) : r),
          front = a[2] + b[2] > 0;
        if (!front && !back) continue;
        g.strokeStyle = col;
        g.globalAlpha = front ? 1 : 0.18;
        g.lineWidth = wd;
        g.beginPath();
        g.moveTo(a[0], a[1]);
        g.lineTo(b[0], b[1]);
        g.stroke();
      }
      g.globalAlpha = 1;
    };
    const dotAt = (v, r, col, rad) => {
      const p = P(v, r);
      g.globalAlpha = p[2] > 0 ? 1 : 0.25;
      g.fillStyle = col;
      g.beginPath();
      g.arc(p[0], p[1], rad, 0, 2 * Math.PI);
      g.fill();
      g.globalAlpha = 1;
    };
    g.lineCap = "round";
    if (mode === "cover") {
      // three sheets; near each corner the inner two meet at one point
      const cols = ["#1f4e9c", "#e0902c", "#2a9d55"],
        pinch = (v) => Math.exp(-Math.pow(Math.acos(Math.min(1, Math.max(...V.map((c) => dot(c, v))))) / 0.28, 2));
      const rad = [(v) => 1 - 0.07 * (1 - pinch(v)), (v) => 1 + 0.07 * (1 - pinch(v)), () => 1.2];
      for (let k = 2; k >= 0; k--) for (const [i, j] of edges) line(arc(V[i], V[j], 24), rad[k], cols[k], 1.6, true);
      // the 12 pentagons of the sphere under Bring's 24 tiles: one white and one shaded tile over each
      for (const f of faces) {
        const c = norm(f.reduce((a, i) => a.map((x, n) => x + V[i][n]), [0, 0, 0]));
        dotAt(c, 1.2, "#888", 1.6);
      }
      V.forEach((v) => {
        dotAt(v, 1, "#c0392b", 4.5);
        dotAt(v, 1.2, "#16181c", 3);
      });
    } else if (mode === "tetra") {
      const mids = [];
      for (let i = 0; i < 4; i++) for (let j = i + 1; j < 4; j++) mids.push([i, j, norm(T[i].map((x, n) => x + T[j][n]))]);
      const cents = [0, 1, 2, 3].map((o) => norm([0, 1, 2].map((n) => -T[o][n])));
      for (const [i, j] of mids.map((m) => [m[0], m[1]])) line(arc(T[i], T[j], 30), 1, "#1f4e9c", 2.2, true);
      for (let f = 0; f < 4; f++)
        for (let i = 0; i < 4; i++) if (i !== f) line(arc(cents[f], T[i], 20), 1, "#8a8f98", 1, true);
      for (let f = 0; f < 4; f++)
        for (const [i, j, m] of mids) if (i !== f && j !== f) line(arc(cents[f], m, 20), 1, "#8a8f98", 1, true);
      T.forEach((v) => dotAt(v, 1, "#c0392b", 4));
    } else {
      for (const [i, j] of star) {
        const a = P(V[i]),
          b = P(V[j]);
        g.strokeStyle = "#1f4e9c";
        g.globalAlpha = a[2] + b[2] > 0 ? 0.95 : 0.3;
        g.lineWidth = 1.6;
        g.beginPath();
        g.moveTo(a[0], a[1]);
        g.lineTo(b[0], b[1]);
        g.stroke();
      }
      g.globalAlpha = 1;
      V.forEach((v) => dotAt(v, 1, "#c0392b", 3.5));
    }
  }
  const NOTE = {
    cover:
      "Bring’s surface lies three times over the sphere: three sheets, drawn as three shells over the icosahedron. Over each of the 12 red corners two sheets meet at one point, the middle of a shaded tile, and the third passes on its own, the middle of a white tile. That is why the 24 tiles come in two kinds of 12. The inner two shells meet at every corner here; on the real surface which two sheets meet changes from corner to corner.",
    tetra:
      "The sphere cut by the rotations of the tetrahedron: 4 corners (red), 6 edges (blue), and the cut into 24 small triangles (grey). A drawing only: no block of the paper ties this tiling to Bring’s surface, whose map to the sphere is branched over the icosahedron.",
    kepler:
      "Kepler’s small stellated dodecahedron: 12 corners, those of an icosahedron, joined in five-pointed stars, 30 edges. Read as a closed surface it has genus 4, and with the shape of its faces it is Bring’s curve (Weber 2005). The rotations of the icosahedron act on it as the even half of Bring’s symmetries.",
  };
  function startSphere(cv, sel, note) {
    let R = [1, 0, 0, 0, 1, 0, 0, 0, 1],
      mode = sel.value,
      drag = null,
      spin = true;
    const rot = (ax, a) => {
      const c = Math.cos(a),
        s = Math.sin(a);
      return ax === "x" ? [1, 0, 0, 0, c, -s, 0, s, c] : [c, 0, s, 0, 1, 0, -s, 0, c];
    };
    const mul = (A, B) => {
      const o = [];
      for (let i = 0; i < 3; i++) for (let j = 0; j < 3; j++) o.push(A[3 * i] * B[j] + A[3 * i + 1] * B[3 + j] + A[3 * i + 2] * B[6 + j]);
      return o;
    };
    R = mul(rot("x", 0.4), R);
    const go = () => {
      draw(cv, mode, R);
      note.textContent = NOTE[mode];
    };
    sel.onchange = () => {
      mode = sel.value;
      go();
    };
    cv.onpointerdown = (e) => {
      drag = [e.clientX, e.clientY];
      spin = false;
      cv.setPointerCapture(e.pointerId);
    };
    cv.onpointermove = (e) => {
      if (!drag) return;
      R = mul(rot("x", (e.clientY - drag[1]) * 0.01), mul(rot("y", (e.clientX - drag[0]) * 0.01), R));
      drag = [e.clientX, e.clientY];
      go();
    };
    cv.onpointerup = () => (drag = null);
    const tick = () => {
      if (spin && cv.offsetParent) {
        R = mul(rot("y", 0.006), R);
        go();
      }
      requestAnimationFrame(tick);
    };
    go();
    requestAnimationFrame(tick);
    return { set: (m) => ((sel.value = mode = m), go()) };
  }
  window.BringSphere = { startSphere, edges, star, faces, V };
})();
