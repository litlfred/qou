/* Viewer. Everything is kept as (pentagon, point in that pentagon), so one drawing serves every surface. */
{
  const $ = (id) => document.getElementById(id),
    B = Bring,
    { columns, components, strands, simplest, subdivide, nucleus, torus, cube, toGrid, fromGrid } = BringDrawing,
    { sinh, cosh, tanh, PI } = Math;
  const canvas = $("c"),
    gl = canvas.getContext("webgl2", { antialias: true, alpha: true, premultipliedAlpha: true, preserveDrawingBuffer: true });
  const fail = (t) => {
    $("err").hidden = false;
    $("err").textContent = t;
  };
  const SURF = [
    {
      id: "bowl",
      name: "Hyperboloid",
      cap: "The hyperbolic plane that covers Bring’s surface",
      note: "The hyperbolic plane on a curved sheet, cut off at its rim. It is not Bring’s surface itself but its universal cover: Bring’s surface is this plane divided by a group of isometries, so tiles with the same number and kind are the same tile of Bring’s surface. The 24 tiles nearest the middle, one of each, are drawn bright: they make up one copy of Bring’s surface. Everything else repeats it. Use Move to slide it for ever.",
    },
    {
      id: "disc",
      name: "Flat disc",
      cap: "The covering plane as a flat disc",
      note: "The same covering plane pressed flat. Angles are right, sizes shrink towards the rim. The 24 bright tiles, one of each, are one copy of Bring’s surface; the dim ones repeat it, and so does the braid, which is drawn in every copy.",
    },
    {
      id: "ring",
      name: "True-size ring",
      cap: "One third of Bring’s surface, every length true",
      note: "A piece of Bring’s surface round one closed loop, bent into space without stretching. All lengths, angles and areas are the hyperbolic ones. Its area is 4π, one third of the whole, and it cannot be extended past the two rims.",
    },
    {
      id: "star",
      name: "Star solid",
      cap: "All 24 tiles, as a star solid",
      note: "The whole closed surface as the dodecadodecahedron: 12 tiles are pentagons and 12 are five-pointed stars. It keeps 60 of the 120 symmetries, but the faces pass through each other. The star centres are pushed in a little so that you can see both layers.",
    },
    {
      id: "solid",
      name: "Smooth solid",
      cap: "All 24 tiles, with no self-crossing",
      note: "The whole closed surface as the skin of a solid with four tunnels. It never cuts through itself, but the tiles are stretched and the symmetry is lost.",
    },
  ];
  const COL = {
    blue: [0.122, 0.306, 0.62],
    orange: [0.941, 0.627, 0.227],
    green: [0.165, 0.616, 0.333],
    purple: [0.557, 0.267, 0.678],
    red: [0.753, 0.224, 0.169],
    pink: [0.753, 0.224, 0.169],
  };
  const PATH = { space: 100, cross: 100, thick: 38, slide: 0 };
  const css = (c) => `rgb(${c.map((v) => Math.round(v * 255))})`;

  // ---------- shaders
  const H2 = `
uniform mat3 uV; uniform float uM; uniform int uModel; uniform float uC, uHalf; uniform mat4 uP; uniform mat3 uR; uniform vec3 uT; uniform float uBias;
out vec3 vH; out vec3 vN; out vec3 vE;
float prof(float s){ float z=0.; for(int i=0;i<12;i++){ float x=(float(i)+.5)/12.*s; float k=uC*sinh(x); z+=sqrt(max(0.,1.-k*k)); } return z*s/12.; }
void place(vec3 h){
  vec3 p,n; vH=h;
  if(uModel==0){ vec3 a=vec3(h.xy/(1.+h.z),0.)*1.25; vec3 b=vec3(h.xy,h.z-1.)*.30-vec3(0.,0.,.55);
    p=mix(a,b,uM); n=normalize(mix(vec3(0.,0.,1.),vec3(-h.xy,h.z),uM)); }
  else { float s=asinh(h.y), u=atanh(clamp(h.x/h.z,-.99999,.99999)); float top=asinh(1./uC); float k=clamp(s,-top,top); float r=uC*cosh(k), a=u/uC;
    p=vec3(r*cos(a),r*sin(a),prof(k)); float dr=uC*sinh(k), dz=sqrt(max(0.,1.-dr*dr)); n=vec3(cos(a)*dz,sin(a)*dz,-dr); vH=vec3(u,s,0.); }
  vN=uR*n; vec3 e=uR*p+uT; vE=e; gl_Position=uP*vec4(e,1.); gl_Position.z-=uBias*gl_Position.w; }`;
  const CLOSED = `uniform mat4 uP; uniform mat3 uR; uniform vec3 uT; uniform float uBias; out vec3 vH,vN,vE;
void placeC(vec3 p,vec3 n){ vH=vec3(0.); vN=uR*n; vec3 e=uR*p+uT; vE=e; gl_Position=uP*vec4(e,1.); gl_Position.z-=uBias*gl_Position.w; }`;
  const HEAD = "#version 300 es\nprecision highp float; precision highp int;\n";
  const CUT = `uniform int uModel; uniform float uM,uC,uHalf; in vec3 vH,vN,vE;
void cut(){ if(uModel==0){ if(uM>.0 && vH.z>mix(60.,4.6,smoothstep(0.,.6,uM))) discard; } else if(uModel==1){ if(abs(vH.x)>uHalf||abs(uC*sinh(vH.y))>1.) discard; } }
float lamp(){ vec3 n=normalize(vN); float side=dot(n,-normalize(vE)); if(side<0.) n=-n; float d=max(0.,dot(n,normalize(vec3(-.35,.55,.75)))); return (.56+.50*d)*(side<0.?.80:1.)*mix(.62,1.,smoothstep(0.,.30,abs(side))); }`;
  const TILE_F =
    HEAD +
    CUT +
    `in vec2 vK; flat in vec2 vI; uniform float uNum; uniform sampler2D uAtlas; uniform int uOnly; uniform float uHit[24]; uniform float uDom; out vec4 o;
void main(){ cut(); int p=int(vI.x+.5); if(uOnly==1&&uHit[p]<.5) discard; float far=step(63.5,vI.y); float kd=mod(vI.y,64.);
  float q=1./sqrt(max(1e-4,1.-dot(vK,vK))); vec3 h=vec3(vK*q,q); float d=1e9;
  for(int k=0;k<5;k++){ float a=1.2566370614*float(k); d=min(d,${sinh(B.inR).toFixed(9)}*h.z-${cosh(B.inR).toFixed(9)}*(h.x*cos(a)+h.y*sin(a))); }
  float fw=max(fwidth(d),1e-5); float ram=mod(kd,2.); vec3 c=ram>.5?vec3(.77,.78,.80):vec3(.985,.985,.985);
  if(uNum>.5){ float num=floor(kd/2.)-1.; vec2 t=vK/.26*.5+.5; vec2 g=fwidth(t); if(all(greaterThan(t,vec2(0.)))&&all(lessThan(t,vec2(1.)))){ vec2 cell=vec2(mod(num,4.),floor(num/4.));
     float a=textureGrad(uAtlas,(cell+vec2(t.x,1.-t.y))/vec2(4.,3.),dFdx(t)/4.,dFdy(t)/3.).a; c=mix(c,vec3(.086,.094,.11),a); } }
  float w=max(.75*fw,min(.011,1.5*fw)); c=mix(vec3(.086,.094,.11),c,smoothstep(w,w+fw,d));
  c=mix(c,vec3(.52,.56,.60),.55*far*uDom); o=vec4(c*lamp(),1.); }`;
  const RIB_F =
    HEAD +
    CUT +
    `in vec3 vC; in float vS; uniform float uGhost; out vec4 o;
void main(){ cut(); float e=abs(vS); vec3 c=vC*(1.12-.35*e*e); c=mix(c,vec3(.04,.045,.06),smoothstep(.72,.86,e)*(1.-smoothstep(.25,.8,fwidth(vS)))); o=vec4(c*mix(1.,lamp(),.55)*1.08,1.)*uGhost; }`;
  function prog(v, f, loc) {
    const p = gl.createProgram();
    for (const [t, s] of [
      [gl.VERTEX_SHADER, v],
      [gl.FRAGMENT_SHADER, f],
    ]) {
      const x = gl.createShader(t);
      gl.shaderSource(x, s);
      gl.compileShader(x);
      if (!gl.getShaderParameter(x, gl.COMPILE_STATUS)) throw Error(gl.getShaderInfoLog(x));
      gl.attachShader(p, x);
    }
    loc.forEach((n, i) => gl.bindAttribLocation(p, i, n));
    gl.linkProgram(p);
    if (!gl.getProgramParameter(p, gl.LINK_STATUS)) throw Error(gl.getProgramInfoLog(p));
    const u = {};
    return { p, u: (n) => (n in u ? u[n] : (u[n] = gl.getUniformLocation(p, n))) };
  }
  const buf = (data, old) => {
    const b = old || gl.createBuffer();
    gl.bindBuffer(gl.ARRAY_BUFFER, b);
    gl.bufferData(gl.ARRAY_BUFFER, data, gl.DYNAMIC_DRAW);
    return b;
  };
  const attr = (i, b, n, stride, off, div) => {
    gl.bindBuffer(gl.ARRAY_BUFFER, b);
    gl.enableVertexAttribArray(i);
    gl.vertexAttribPointer(i, n, gl.FLOAT, false, stride * 4, off * 4);
    gl.vertexAttribDivisor(i, div || 0);
  };

  function start(params, words, bring, shape, fcc, dartTable) {
    const P = {
      tile: prog(
        HEAD +
          H2 +
          `in vec2 aK; in vec3 a0,a1,a2; in vec2 aI; out vec2 vK; flat out vec2 vI; void main(){ float q=1./sqrt(1.-dot(aK,aK)); vec3 h=vec3(aK*q,q); vK=aK; vI=aI; place(uV*vec3(dot(a0,h),dot(a1,h),dot(a2,h))); }`,
        TILE_F,
        ["aK", "a0", "a1", "a2", "aI"],
      ),
      rib: prog(
        HEAD +
          H2 +
          `in vec3 aH; in vec4 aC; in vec3 a0,a1,a2; out vec3 vC; out float vS; void main(){ vC=aC.rgb; vS=aC.a; place(uV*vec3(dot(a0,aH),dot(a1,aH),dot(a2,aH))); }`,
        RIB_F,
        ["aH", "aC", "a0", "a1", "a2"],
      ),
      tileC: prog(
        HEAD +
          CLOSED +
          `in vec3 aP,aN; in vec2 aK,aI; out vec2 vK; flat out vec2 vI; void main(){ vK=aK; vI=aI; placeC(aP,aN); }`,
        TILE_F,
        ["aP", "aN", "aK", "aI"],
      ),
      ribC: prog(
        HEAD + CLOSED + `in vec3 aP,aN; in vec4 aC; out vec3 vC; out float vS; void main(){ vC=aC.rgb; vS=aC.a; placeC(aP,aN); }`,
        RIB_F,
        ["aP", "aN", "aC"],
      ),
    };
    const S = {
      surf: "bowl",
      dict: "particles",
      item: { particles: 0, bring: 0 },
      el: 2,
      iso: "2,2",
      bond: "one",
      where: "tile",
      simple: false,
      dom: true,
      outline: false,
      flags: true,
      qtet: true,
      qstep: 0,
      num: false,
      only: false,
      spin: false,
      ...PATH,
      guide: false,
      ghost: true,
      mode: "turn",
    };
    S.item.particles = Math.max(
      0,
      words.particles.findIndex((p) => p.id === "proton"),
    );

    // ---------- one pentagon, cut finely, in Klein coordinates (straight sides)
    const N = 8,
      klein = (q) => [q[0] / q[2], q[1] / q[2]],
      KC = [0, 1, 2, 3, 4].map((k) => klein(B.corner(k)));
    const wedge = (k, i, j, n) => {
      const a = KC[k],
        b = KC[(k + 1) % 5];
      return [(i * a[0] + j * b[0]) / n, (i * a[1] + j * b[1]) / n];
    };
    const tileMesh = [];
    const wedgeTris = [];
    for (let i = 0; i < N; i++)
      for (let j = 0; i + j < N; j++) {
        wedgeTris.push([
          [i, j],
          [i + 1, j],
          [i, j + 1],
        ]);
        if (i + j < N - 1)
          wedgeTris.push([
            [i + 1, j],
            [i + 1, j + 1],
            [i, j + 1],
          ]);
      }
    for (let k = 0; k < 5; k++) for (const t of wedgeTris) for (const [i, j] of t) tileMesh.push(...wedge(k, i, j, N));
    const tileBuf = buf(new Float32Array(tileMesh)),
      nTile = tileMesh.length / 2;
    const kind = (p) => 2 * B.pentagons[p].number + (B.pentagons[p].ram ? 1 : 0);

    // ---------- the plane: which copies of the pentagons to draw, seen from (view matrix, permutation)
    const all = B.tiles(6.3).sort((a, b) => a.d - b.d);
    const view = { V: B.I3, G: B.id5 };
    globalThis.__bringOutline = () => outlinePaths();
    // for each pentagon of Bring's surface, the copy nearest the start view, as a matrix from its own coordinates
    const homeM = [],
      allCopies = all.map((t) => B.settle(t.raw, t.g));
    for (const s of allCopies) if (!homeM[s.p]) homeM[s.p] = s.m;
    const tileName = (p) => `${B.pentagons[p].number} ${B.pentagons[p].ram ? "shaded" : "white"}`;
    const instBuf = gl.createBuffer();
    let nInst = 0;
    const perLabel = [...Array(24)].map(() => ({ b: gl.createBuffer(), n: 0 }));
    function copies() {
      const ring = S.surf === "ring",
        G = ring ? B.id5 : view.G,
        F = ring && frameInv();
      const out = [],
        by = perLabel.map(() => []),
        seen = new Set();
      for (const t of all) {
        if (ring) {
          const c = B.ap(F, [t.m[2], t.m[5], t.m[8]]);
          if (Math.abs(Math.asinh(c[1])) > 2.1 || Math.abs(Math.atanh(c[0] / c[2])) > ringLoop().length / 2 + 0.9) continue;
        } else if (S.surf === "bowl" && t.d > 4.4 && morph > 0.98) break;
        const s = B.settle(t.raw, B.pm(G, t.g));
        const row = [...s.m];
        out.push(...row, s.p, kind(s.p) + (!ring && seen.has(s.p) ? 64 : 0));
        seen.add(s.p);
        if (ring || t.d < 4.6) by[s.p].push(...row);
      }
      nInst = out.length / 11;
      buf(new Float32Array(out), instBuf);
      by.forEach((r, p) => {
        perLabel[p].n = r.length / 9;
        buf(new Float32Array(r), perLabel[p].b);
      });
    }
    const loopById = (id) => bring.loops.find((l) => l.id === id);
    const ringLoop = () => loopById(S.where) || bring.loops[0];
    const frameInv = () => B.inv(ringLoop().frame);

    // ---------- closed shapes: a point of a pentagon to a point in space
    const dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2],
      sub = (a, b) => a.map((v, i) => v - b[i]),
      add = (a, b) => a.map((v, i) => v + b[i]),
      scl = (a, k) => a.map((v) => v * k),
      crs = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]],
      unit = (a) => scl(a, 1 / Math.hypot(...a));
    shape = subdivide(subdivide(shape));
    const star = (() => {
      const f = (1 + Math.sqrt(5)) / 2,
        ax = [];
      for (const a of [1, -1]) for (const b of [1, -1]) ax.push([0, a, b * f], [a, b * f, 0], [b * f, 0, a]);
      const mids = [];
      for (let i = 0; i < 12; i++)
        for (let j = 0; j < i; j++) if (Math.abs(dot(ax[i], ax[j]) - f) < 1e-9) mids.push(unit(add(ax[i], ax[j])));
      const faces = [];
      for (const v of ax.map(unit))
        for (const s of [1, 0]) {
          const h = s ? 0.8506508 : 0.5257311,
            r = mids.map((m, i) => i).filter((i) => Math.abs(dot(mids[i], v) - h) < 1e-5);
          const e1 = unit(crs(v, [0.31, 0.52, 0.79])),
            e2 = crs(v, e1),
            an = (i) => Math.atan2(dot(mids[i], e2), dot(mids[i], e1));
          r.sort((a, b) => an(a) - an(b));
          faces.push({ v, h, s, c: s ? [0, 2, 4, 1, 3].map((i) => r[i]) : r });
        }
      const side = new Map();
      faces.forEach((q, i) => q.c.forEach((a, k) => side.set(a + "," + q.c[(k + 1) % 5], [i, k])));
      // match faces to pentagons side by side; shaded tiles become stars
      const at = Array(24),
        p0 = B.pentagons.findIndex((p) => p.ram),
        q = [[p0, 0, faces.findIndex((x) => x.s), 0]];
      while (q.length) {
        const [p, k, i, j] = q.shift();
        if (at[p]) {
          if (at[p].i !== i || (at[p].o - (j - k) + 10) % 5) throw Error("star solid does not match");
          continue;
        }
        at[p] = { i, o: (((j - k) % 5) + 5) % 5 };
        for (let m = 0; m < 5; m++) {
          const n = B.across(p, m),
            v = B.corner(m);
          let h = -1;
          for (let t = 0; t < 5; t++) {
            const w = B.ap(n.m, B.corner(t));
            if (Math.hypot(w[0] - v[0], w[1] - v[1]) < 1e-7) h = t;
          }
          const c = faces[i].c,
            jj = (m + at[p].o) % 5,
            o = side.get(c[(jj + 1) % 5] + "," + c[jj]);
          q.push([n.p, (h + 4) % 5, o[0], o[1]]);
        }
      }
      if (new Set(at.map((a) => a.i)).size !== 24 || B.pentagons.some((p, i) => p.ram !== !!faces[at[i].i].s))
        throw Error("star solid does not match");
      const size = 1.3,
        cent = at.map((a) => scl(faces[a.i].v, size * (faces[a.i].s ? 0.7 : faces[a.i].h))),
        cor = at.map((a) => [0, 1, 2, 3, 4].map((k) => scl(mids[faces[a.i].c[(k + a.o) % 5]], size)));
      return (p, k, a, b) => {
        const c = cent[p],
          u = cor[p][k],
          w = cor[p][(k + 1) % 5];
        return [c.map((x, i) => x * (1 - a - b) + a * u[i] + b * w[i]), unit(crs(sub(u, c), sub(w, c)))];
      };
    })();
    const solid = (p, k, a, b) => {
      const n = shape.n,
        x = a * n,
        y = b * n;
      let i = Math.min(n - 1, Math.max(0, Math.floor(x + 1e-9))),
        j = Math.min(n - 1, Math.max(0, Math.floor(y + 1e-9)));
      if (i + j >= n) {
        if (i > j) i = n - 1 - j;
        else j = n - 1 - i;
      }
      let u = x - i,
        v = y - j,
        w;
      const idx = (r, s) => shape.grid[p * 5 * T1 + k * T1 + row[r] + s];
      let q;
      if (u + v > 1 && i + j < n - 1) {
        q = [idx(i + 1, j + 1), idx(i, j + 1), idx(i + 1, j)];
        w = [u + v - 1, 1 - u, 1 - v];
      } else {
        q = [idx(i, j), idx(i + 1, j), idx(i, j + 1)];
        w = [1 - u - v, u, v];
      }
      const o = [0, 0, 0],
        m = [0, 0, 0];
      for (let t = 0; t < 3; t++)
        for (let c = 0; c < 3; c++) {
          o[c] += w[t] * shape.pos[3 * q[t] + c];
          m[c] += w[t] * shape.nor[3 * q[t] + c];
        }
      return [o, unit(m)];
    };
    const T1 = ((shape.n + 1) * (shape.n + 2)) / 2,
      row = [];
    {
      let c = 0;
      for (let i = 0; i <= shape.n; i++) {
        row.push(c);
        c += shape.n + 1 - i;
      }
    }
    {
      // rounding of the stored numbers, then a normal at every point
      const F = [];
      for (let p = 0; p < 24; p++)
        for (let k = 0; k < 5; k++)
          for (let i = 0; i < shape.n; i++)
            for (let j = 0; i + j < shape.n; j++) {
              const g = (r, s) => shape.grid[p * 5 * T1 + k * T1 + row[r] + s];
              F.push([g(i, j), g(i + 1, j), g(i, j + 1)]);
              if (i + j < shape.n - 1) F.push([g(i + 1, j), g(i + 1, j + 1), g(i, j + 1)]);
            }
      shape.pos = shape.pos.map((v) => v / shape.scale);
      shape.nor = new Array(shape.pos.length).fill(0);
      const at = (i) => [shape.pos[3 * i], shape.pos[3 * i + 1], shape.pos[3 * i + 2]];
      for (const [a, b, c] of F) {
        const n = crs(sub(at(b), at(a)), sub(at(c), at(a)));
        for (const i of [a, b, c]) for (let t = 0; t < 3; t++) shape.nor[3 * i + t] += n[t];
      }
      for (let i = 0; i < shape.nor.length; i += 3) {
        const n = unit(shape.nor.slice(i, i + 3));
        for (let t = 0; t < 3; t++) shape.nor[i + t] = n[t];
      }
    }
    const det = KC.map((a, k) => {
      const b = KC[(k + 1) % 5];
      return a[0] * b[1] - a[1] * b[0];
    });
    function space(f, p, K) {
      // Klein point of pentagon p
      let k = Math.floor((Math.atan2(K[1], K[0]) / (2 * PI)) * 5 + 0.5 + 10) % 5;
      const a = KC[k],
        b = KC[(k + 1) % 5];
      if (f === solid) {
        const th = Math.atan2(a[0] * K[1] - a[1] * K[0], a[0] * K[0] + a[1] * K[1]);
        return f(p, k, ...toGrid(Math.hypot(...K) / Math.hypot(...a), Math.min(1.2566370614, Math.max(0, th))));
      }
      let u = (K[0] * b[1] - K[1] * b[0]) / det[k],
        v = (a[0] * K[1] - a[1] * K[0]) / det[k];
      u = Math.max(0, u);
      v = Math.max(0, v);
      const s = u + v;
      if (s > 1) {
        u /= s;
        v /= s;
      }
      return f(p, k, u, v);
    }
    const inTile = (k, u, v) => {
      // the Klein point at grid coordinates u, v of wedge k
      const [r, th] = fromGrid(u, v),
        c = Math.cos(th),
        s = Math.sin(th);
      return [r * (c * KC[k][0] - s * KC[k][1]), r * (s * KC[k][0] + c * KC[k][1])];
    };
    const closed = {};
    for (const [id, f] of [
      ["star", star],
      ["solid", solid],
    ]) {
      const o = [],
        n = id === "solid" ? shape.n : 2;
      for (let p = 0; p < 24; p++)
        for (let k = 0; k < 5; k++)
          for (let i = 0; i < n; i++)
            for (let j = 0; i + j < n; j++)
              for (const t of [
                [
                  [i, j],
                  [i + 1, j],
                  [i, j + 1],
                ],
                ...(i + j < n - 1
                  ? [
                      [
                        [i + 1, j],
                        [i + 1, j + 1],
                        [i, j + 1],
                      ],
                    ]
                  : []),
              ])
                for (const [a, b] of t) {
                  const [x, m] = f(p, k, a / n, b / n);
                  o.push(...x, ...m, ...(f === solid ? inTile(k, a / n, b / n) : wedge(k, a, b, n)), p, kind(p));
                }
      closed[id] = { f, tiles: buf(new Float32Array(o)), n: o.length / 10, rib: gl.createBuffer(), nr: 0 };
    }

    // ---------- braid words
    const nucleon = words.particles.find((p) => p.id === "proton");
    function word() {
      if (S.dict === "none" || S.dict === "fcc") return null;
      if (S.dict !== "nuclides") {
        const e = (S.dict === "bring" ? words.torus : words.particles)[S.item[S.dict]];
        if (S.simple) {
          const m = simplest(e);
          return { ...m, title: e.name, given: e, reduced: m.strands < e.strands || m.letters.length < e.letters.length };
        }
        return { ...e, title: e.name };
      }
      const x = words.nuclides.find((u) => u.z + "," + u.n === S.iso);
      return { title: x.name, symbol: x.symbol, ...nucleus(nucleon.letters, x.z, x.n, S.bond), z: x.z, A: x.z + x.n };
    }
    const TRI = [COL.blue, COL.orange, COL.green];
    const SIX = [COL.blue, COL.orange, COL.green, COL.pink, COL.purple, [0.55, 0.45, 0.1]];
    function strandColour(w, comp) {
      // paper colours; protons warm and neutrons cool in a nucleus
      if (w.A)
        return (s) => {
          const k = Math.floor(s / 3),
            base =
              k < w.z
                ? [
                    [0.8, 0.13, 0.2],
                    [0.93, 0.36, 0.16],
                    [0.62, 0.06, 0.28],
                  ]
                : [
                    [0.12, 0.31, 0.72],
                    [0.05, 0.52, 0.72],
                    [0.3, 0.22, 0.66],
                  ];
          return base[s % 3];
        };
      return (s) => (comp.n === 1 ? COL.purple : TRI[comp.c[s] % 3]);
    }
    // ---------- ribbons on the surface
    const foldM = (p) => {
      let g = B.id5,
        M = B.I3;
      for (let n = 0; n < 300; n++) {
        let b = -1,
          far = 1e-12;
        for (let k = 0; k < 5; k++) {
          const d = B.lor(p, B.sideNormal[k]);
          if (d > far) {
            far = d;
            b = k;
          }
        }
        if (b < 0) break;
        const s = B.inv(B.stepM[b]);
        p = B.ap(s, p);
        M = B.mul(s, M);
        g = B.pm(g, B.stepG[b]);
      }
      const h = g.join(""),
        k = B.turnOf[h];
      return { p: B.repIndex[h], M: k ? B.mul(B.rk[k], M) : M };
    };
    const mid = (a, b) => {
      const m = a.map((v, i) => v + b[i]),
        k = 1 / Math.sqrt(-B.lor(m, m));
      return m.map((v) => v * k);
    };
    const ribs = { braid: null };
    function ribbon(paths) {
      // paths: {l:[points], r:[points], col:[colours]}
      const by = [...Array(24)].map(() => []);
      for (const { l, r, col } of paths)
        for (let i = 0; i + 1 < l.length; i++) {
          const c = mid(mid(l[i], r[i]), mid(l[i + 1], r[i + 1])),
            f = foldM(c),
            q = [l[i], r[i], l[i + 1], r[i + 1]].map((x) => B.ap(f.M, x));
          for (const [j, s, m] of [
            [0, -1, 0],
            [1, 1, 0],
            [2, -1, 1],
            [2, -1, 1],
            [1, 1, 0],
            [3, 1, 1],
          ])
            by[f.p].push(...q[j], ...col[i + m], s);
        }
      const o = {
        hit: by.map((b) => b.length > 0),
        parts: by.map((b, p) => ({ p, b: b.length ? buf(new Float32Array(b)) : null, n: b.length / 7, raw: b })),
      };
      return o;
    }
    // smooth solids need every corner of a ribbon folded on its own
    function toClosed(id, list) {
      const f = closed[id].f,
        o = [];
      for (const rb of list)
        if (rb)
          for (const { p, raw } of rb.parts)
            for (let i = 0; i < raw.length; i += 7) {
              const w = relabel(p, [raw[i], raw[i + 1], raw[i + 2]]);
              const [x, n] = space(f, w.p, klein(w.q));
              o.push(...x, ...n, raw[i + 3], raw[i + 4], raw[i + 5], raw[i + 6]);
            }
      closed[id].nr = o.length / 10;
      buf(new Float32Array(o), closed[id].rib);
    }
    function relabel(p, x) {
      for (let n = 0; n < 6; n++) {
        let b = -1,
          far = 1e-9;
        for (let k = 0; k < 5; k++) {
          const d = B.lor(x, B.sideNormal[k]);
          if (d > far) {
            far = d;
            b = k;
          }
        }
        if (b < 0) break;
        const a = B.across(p, b);
        x = B.ap(B.inv(a.m), x);
        p = a.p;
      }
      return { p, q: x };
    }
    const drop = (r) => r && r.parts.forEach((q) => q.b && gl.deleteBuffer(q.b));

    // ---------- the six loops of the FCC covering, along sides of the tiling
    function fccPaths() {
      const paths = [],
        lift = (v) => {
          const k = 1 / Math.sqrt(-B.lor(v, v));
          return v.map((x) => x * k);
        },
        geo = (a, b, t) => {
          const d = Math.acosh(Math.max(1, -B.lor(a, b))),
            s = Math.sinh(d) || 1;
          return a.map((x, i) => (Math.sinh((1 - t) * d) * x + Math.sinh(t * d) * b[i]) / s);
        },
        ring = (c, rad, th) => lift([c[0] + rad * Math.cos(th), c[1] + rad * Math.sin(th), c[2]]);
      const near = (a, b) => -B.lor(a, b) < 1 + 1e-6;
      fcc.loops.forEach((L, i) => {
        // Walk the loop through the covering plane from the marked corner: each side is drawn in the copy of its
        // tile that starts where the last side ended, so the loop reads as one path (it ends at a copy of the corner).
        // The six loops run side by side along a shared side, each at its own small offset across it.
        const o = (i - 2.5) * 0.05,
          w = 0.02,
          c = SIX[i];
        let here = B.ap(homeM[0], B.corner(fcc.baseCorner));
        for (const [p, k, dir] of L.sides) {
          const from = dir > 0 ? k : (k + 1) % 5,
            to = dir > 0 ? (k + 1) % 5 : k,
            T = (allCopies.find((s) => s.p === p && near(B.ap(s.m, B.corner(from)), here)) || { m: homeM[p] }).m;
          here = B.ap(T, B.corner(to));
          const l = [],
            r = [],
            col = [],
            a = B.corner(k),
            b = B.corner((k + 1) % 5),
            m = 40;
          for (let j = 0; j <= m; j++) {
            const x = geo(a, b, j / m),
              at = (u) => B.ap(T, lift([x[0], x[1], x[2] + u]));
            l.push(at(o - w));
            r.push(at(o + w));
            col.push(c);
          }
          paths.push({ l, r, col });
        }
      });
      // the corner all six loops pass through
      const c0 = B.corner(fcc.baseCorner),
        l = [],
        r = [],
        col = [];
      for (let j = 0; j <= 32; j++) {
        const th = (2 * PI * j) / 32;
        l.push(B.ap(homeM[0], ring(c0, 0.1, th)));
        r.push(B.ap(homeM[0], ring(c0, 0.15, th)));
        col.push([0.1, 0.1, 0.1]);
      }
      paths.push({ l, r, col });
      return paths;
    }
    // ---------- the closed walk of a 3-strand word on the dessin (hurwitz-dart-walk-and-chevalley-weil-a5, item 2)
    // ---------- one copy of Bring's surface on the plane: the 24 bright tiles, and the sides where it is cut open.
    // Each side on the rim of the copy is glued to the one other rim side that is the same edge of Bring's surface
    // (the same two corners); the two sides of a glued pair get one colour and one dash pattern.
    let outlineCache = null;
    function outlinePaths() {
      if (outlineCache) return outlineCache;
      const lift = (v) => {
          const k = 1 / Math.sqrt(-B.lor(v, v));
          return v.map((x) => x * k);
        },
        geo = (a, b, t) => {
          const d = Math.acosh(Math.max(1, -B.lor(a, b))),
            s = Math.sinh(d) || 1;
          return a.map((x, i) => (Math.sinh((1 - t) * d) * x + Math.sinh(t * d) * b[i]) / s);
        },
        near = (a, b) => -B.lor(a, b) < 1 + 1e-6,
        F = B.cornerId,
        ends = (p, k) => [B.ap(homeM[p], B.corner(k)), B.ap(homeM[p], B.corner((k + 1) % 5))],
        sides = [];
      for (let p = 0; p < 24; p++)
        for (let k = 0; k < 5; k++) {
          const [a, b] = ends(p, k);
          let inner = false;
          for (let q = 0; q < 24 && !inner; q++)
            for (let j = 0; j < 5 && !inner; j++)
              if (q !== p) {
                const [c, d] = ends(q, j);
                inner = (near(a, c) && near(b, d)) || (near(a, d) && near(b, c));
              }
          if (!inner) sides.push({ p, k, e: [F[p][k], F[p][(k + 1) % 5]].sort((x, y) => x - y).join(",") });
        }
      const pairs = [...new Set(sides.map((x) => x.e))],
        HUE = [COL.red, COL.blue, COL.orange, COL.green, COL.purple, [0.0, 0.6, 0.6], [0.85, 0.2, 0.6], [0.5, 0.35, 0.15], [0.3, 0.3, 0.3]],
        paths = [];
      for (const { p, k, e } of sides) {
        const i = pairs.indexOf(e),
          col = HUE[i % HUE.length],
          dash = Math.floor(i / HUE.length) % 4, // 0 solid, 1 long dashes, 2 short dashes, 3 dots
          a = B.corner(k),
          b = B.corner((k + 1) % 5),
          T = homeM[p],
          n = [1, 3, 5, 8][dash],
          seg = dash === 0 ? [[0, 1]] : [...Array(n)].map((_, j) => [j / n, (j + (dash === 3 ? 0.35 : 0.6)) / n]);
        for (const [t0, t1] of seg) {
          const l = [],
            r = [],
            cc = [];
          for (let j = 0; j <= 12; j++) {
            const x = geo(a, b, t0 + ((t1 - t0) * j) / 12),
              at = (u) => B.ap(T, lift([x[0] * (1 - u), x[1] * (1 - u), x[2]]));
            l.push(at(0.0));
            r.push(at(0.07));
            cc.push(col);
          }
          paths.push({ l, r, col: cc });
        }
      }
      return (outlineCache = { paths, nSides: sides.length, nPairs: pairs.length, sides });
    }
    // ---------- every pentagon cut into its 10 flag triangles: a spoke from the centre to each corner and to the
    // middle of each side. Drawn once per tile of the surface, so it shows on every copy.
    // With finer=k each flag triangle is split again k times by spokes, so the tile has 10·2^k cells round its
    // centre: the flag layout picks k so that every crossing gets a cell of its own.
    const flagCache = {};
    let flagLevel = 0;
    const kin = Math.tanh(B.inR),
      rPent = (th) => kin / Math.cos((((th + PI / 5) % ((2 * PI) / 5)) + (2 * PI) / 5) % ((2 * PI) / 5) - PI / 5);
    function flagPaths(k = 0) {
      if (flagCache[k]) return flagCache[k];
      const lift = (x, y) => [x, y, Math.sqrt(1 + x * x + y * y)],
        GREY = [0.42, 0.45, 0.5],
        out = [];
      for (let p = 0; p < 24; p++)
        for (let m = 0; m < 10 << k; m++) {
          const th = (m * Math.PI) / (5 << k),
            end = Math.atanh(rPent(th)),
            w = m % (1 << k) ? 0.0028 : 0.0045,
            o = [-Math.sin(th) * w, Math.cos(th) * w],
            l = [],
            r = [],
            col = [];
          for (let i = 0; i <= 16; i++) {
            const c = B.polar((end * i) / 16, th);
            l.push(B.ap(homeM[p], lift(c[0] + o[0], c[1] + o[1])));
            r.push(B.ap(homeM[p], lift(c[0] - o[0], c[1] - o[1])));
            col.push(GREY);
          }
          out.push({ l, r, col });
        }
      return (flagCache[k] = out);
    }
    const withOutline = (paths) => [...(S.flags ? flagPaths(flagLevel) : []), ...paths, ...(S.outline ? outlinePaths().paths : [])];
    function dessinPaths(w) {
      const D = globalThis.BringDessin,
        legs = D.legs(w, dartTable);
      if (!legs) return null;
      const lift = (v) => {
          const k = 1 / Math.sqrt(-B.lor(v, v));
          return v.map((x) => x * k);
        },
        geo = (a, b, t) => {
          const d = Math.acosh(Math.max(1, -B.lor(a, b))),
            s = Math.sinh(d) || 1;
          return a.map((x, i) => (Math.sinh((1 - t) * d) * x + Math.sinh(t * d) * b[i]) / s);
        },
        near = (a, b) => -B.lor(a, b) < 1 + 1e-6,
        paths = [],
        used = new Map(),
        LEG = [COL.blue, COL.orange, COL.green, COL.purple];
      const start = [B.cornerId[0][0], B.cornerId[0][1]];
      let here = B.ap(homeM[0], B.corner(0)),
        dart = start;
      legs.forEach((moves, i) => {
        const W = D.walkOn(B.cornerId, moves, dart);
        dart = W.end;
        for (const [p, k, dir] of W.sides) {
          const from = dir > 0 ? k : (k + 1) % 5,
            to = dir > 0 ? (k + 1) % 5 : k,
            T = (allCopies.find((s) => s.p === p && near(B.ap(s.m, B.corner(from)), here)) || { m: homeM[p] }).m;
          here = B.ap(T, B.corner(to));
          // a side gone along more than once is drawn again a little further across, so each pass shows
          const key = p + ":" + k,
            n = used.get(key) || 0;
          used.set(key, n + 1);
          const o = (n % 2 ? -1 : 1) * Math.ceil(n / 2) * 0.05 * dir,
            wd = 0.018,
            l = [],
            r = [],
            col = [],
            a = B.corner(k),
            b = B.corner((k + 1) % 5);
          for (let j = 0; j <= 40; j++) {
            const x = geo(a, b, j / 40),
              at = (u) => B.ap(T, lift([x[0], x[1], x[2] + u]));
            l.push(at(o - wd));
            r.push(at(o + wd));
            col.push(LEG[i]);
          }
          paths.push({ l, r, col });
        }
      });
      // the starting side: a ring at its tail
      const c0 = B.corner(0),
        l = [],
        r = [],
        col = [];
      for (let j = 0; j <= 32; j++) {
        const th = (2 * PI * j) / 32,
          ring = (rad) => lift([c0[0] + rad * Math.cos(th), c0[1] + rad * Math.sin(th), c0[2]]);
        l.push(B.ap(homeM[0], ring(0.08)));
        r.push(B.ap(homeM[0], ring(0.12)));
        col.push([0.1, 0.1, 0.1]);
      }
      paths.push({ l, r, col });
      return { paths, legs };
    }
    function braid() {
      flagLevel = 0;
      drop(ribs.braid);
      ribs.braid = null;
      if (S.dict === "fcc") {
        ribs.braid = ribbon(withOutline(fccPaths()));
        return { fcc: true };
      }
      const w = word();
      if (!w) return null;
      if (S.where === "dessin") {
        const g = w.given || w,
          d = dessinPaths(g);
        ribs.braid = d || S.outline || S.flags ? ribbon(withOutline(d ? d.paths : [])) : null;
        return { dessin: true, legs: d && d.legs, strands: g.strands };
      }
      // Across one tile: draw the word as given, so the strand a Markov move takes away keeps its cap and cup
      const flag = S.where === "flag",
        box = S.where === "box" || flag,
        shown = box && w.given ? { ...w.given, title: w.title } : w,
        comp = components(shown),
        colour = strandColour(shown, comp),
        st = strands(shown),
        n = shown.strands;
      let at, step, colLen;
      const sp = S.space / 100,
        sh = S.slide / 100;
      // the braid runs left to right across the middle of the tile; each strand closes round a stadium,
      // inner strands on small ones, the last strand on the outside
      const Lb = 0.3,
        r00 = 0.07,
        E = (x, y) => B.polar(Math.hypot(x, y), Math.atan2(y, x));
      // On the flag triangles (the owner's proposal, drawn as asked, not derived): the braid runs along one side of
      // the tile, from corner A to corner B; each strand closes by a spoke from B in to the centre and a spoke from
      // the centre out to A. Strand j sits on its own nested triangle, all of them meeting at the centre.
      // Positions are in the Klein model of the tile, where the sides and spokes are straight.
      const K0 = Math.tanh(B.outR),
        fS = (j) => 0.95 - (0.4 * j) / Math.max(1, n - 1 || 1),
        dA = (j) => 0.05 + (0.14 * j) / Math.max(1, n - 1 || 1),
        th0 = PI, // a corner of the tile
        KL = (x, y) => {
          const z = 1 / Math.sqrt(Math.max(1e-9, 1 - x * x - y * y));
          return [x * z, y * z, z];
        },
        flagPt = (u, j) => {
          const th = th0 + dA(j) + u * (2 * PI - 2 * dA(j)),
            r = fS(j) * rPent(th);
          return [r * Math.cos(th), r * Math.sin(th)];
        };
      if (flag) {
        // cut the flag triangles again while the cells round the centre stay no more than the crossings
        flagLevel = Math.max(0, Math.floor(Math.log2(shown.letters.length / 10)));
        step = Math.min(0.06, (n > 1 ? (kin * 0.4) / (n - 1) : 0.1) / (1 - kin * kin));
        let len0 = 0;
        for (let i = 0; i < 200; i++) len0 += Math.acosh(Math.max(1, -B.lor(KL(...flagPt(i / 200, 0)), KL(...flagPt((i + 1) / 200, 0)))));
        colLen = len0 / st.n;
        at = (u, j) => KL(...flagPt(u, j));
      } else if (box) {
        step = Math.min(0.12 * sp, 0.26 / Math.max(1, n - 1));
        colLen = (2 * Lb) / st.n;
        at = (u, j) => E(-Lb + 2 * Lb * u, r00 + j * step);
      } else if (S.where === "tile") {
        const r0 = 0.14,
          r1 = 0.56;
        step = Math.min(0.15 * sp, (r1 - r0) / Math.max(1, n - 1));
        const in0 = Math.max(r0, Math.min(0.27, r1 - (n - 1) * step));
        colLen = (2 * PI * sinh(in0 + ((n - 1) * step) / 2)) / st.n;
        at = (u, j) => B.polar(in0 + j * step, 2 * PI * (u + sh));
      } else {
        const L = loopById(S.where),
          F = L.frame,
          half = Math.min(L.collar * 0.9, S.surf === "ring" ? Math.asinh((2 * PI) / L.length) * 0.92 : 9);
        step = Math.min(0.28 * sp, (2 * half) / n);
        colLen = L.length / st.n;
        at = (u, j) => {
          const t = (u - 0.5 + sh) * L.length,
            s = ((n - 1) / 2 - j) * step;
          return B.ap(F, [sinh(t) * cosh(s), sinh(s), cosh(t) * cosh(s)]);
        };
      }
      const hw = (step * S.thick) / 200,
        // across a tile a word of one or two letters would stretch its crossing over the whole width
        len = Math.max(0.12, S.cross / 100) * (box ? Math.min(1, st.n / 3) : 1),
        fine = n > 60 ? 0.06 : 0.022,
        M = Math.max(12, Math.min(n > 60 ? 16 : 64, Math.ceil((len * colLen) / fine)));
      const paths = [],
        kinkA = (1.1 * step) / (st.n * colLen),
        // where a removed strand's loop joins the strand next to it, that strand is broken so the loop takes its place
        made = [
          ...st.make(
            (sep, slope) => (sep * step) / Math.hypot(1, (slope * step) / (len * colLen)) < 2.15 * hw,
            len,
            M,
          ),
        ],
        // the rings at the seam (the drawing may pull strands in from the integer places)
        seamJ = made.flatMap((r) => r.pts.filter((p) => p[0] === 0).map((p) => p[1])),
        topJ = Math.max(...seamJ),
        botJ = Math.min(...seamJ),
        gaps = (box ? [] : w.moves || []).map((mv) => (mv.side === "top" ? topJ : botJ)),
        cut = (p) =>
          gaps.some((j0) => Math.abs(p[1] - j0) < 1e-6) && Math.min(p[0], 1 - p[0]) < 0.703 * kinkA - 1e-9;
      for (const r of made) {
        const l = [],
          q = [],
          col = [],
          c = colour(r.s),
          P = []; // refine long straight pieces
        r.pts.forEach((p, i) => {
          if (i) {
            const a = r.pts[i - 1],
              d = Math.abs(p[0] - a[0]) * st.n * colLen,
              m = Math.ceil(d / fine);
            for (let t = 1; t < m; t++) P.push([a[0] + ((p[0] - a[0]) * t) / m, a[1] + ((p[1] - a[1]) * t) / m]);
          }
          P.push(p);
        });
        let seg = { l, r: q, col };
        P.forEach((p, i) => {
          if (cut(p)) { 
            if (seg.l.length > 1) paths.push(seg);
            seg = { l: [], r: [], col: [] };
            return;
          }
          const a = P[Math.max(0, i - 1)],
            b = P[Math.min(P.length - 1, i + 1)];
          const du = (b[0] - a[0]) * st.n * colLen,
            dj = (b[1] - a[1]) * step,
            k = Math.hypot(du, dj) || 1;
          const nu = ((-dj / k) * hw) / (st.n * colLen),
            nj = ((du / k) * hw) / step;
          seg.l.push(at(p[0] - nu, p[1] - nj));
          seg.r.push(at(p[0] + nu, p[1] + nj));
          seg.col.push(c);
        });
        if (seg.l.length > 1) paths.push(seg);
      }
      // Each strand the Markov moves removed is drawn as what it became: a small loop on the strand next to it,
      // a cap and a cup joined by the one crossing it had, at the seam where the word closes up.
      if (flag) {
        const ends = [...new Set(seamJ.map((j) => +j.toFixed(6)))].sort((a, b) => a - b),
          marks = [],
          kw = hw * (1 - K0 * K0 * 0.6),
          part = (pts, cc, out, wm = 1) => {
            const l = [],
              q = [],
              col = [];
            pts.forEach((p, i) => {
              const a = pts[Math.max(0, i - 1)],
                b2 = pts[Math.min(pts.length - 1, i + 1)],
                dx = b2[0] - a[0],
                dy = b2[1] - a[1],
                m = Math.hypot(dx, dy) || 1;
              l.push(KL(p[0] + (dy / m) * kw * wm, p[1] - (dx / m) * kw * wm));
              q.push(KL(p[0] - (dy / m) * kw * wm, p[1] + (dx / m) * kw * wm));
              col.push(cc);
            });
            out.push({ l, r: q, col });
          },
          seg = (a, b) => Array.from({ length: 31 }, (_, i) => [a[0] + ((b[0] - a[0]) * i) / 30, a[1] + ((b[1] - a[1]) * i) / 30]),
          disc = (x, y, r0, r1) => {
            const pts = [];
            for (let i = 0; i <= 24; i++) {
              const a = (2 * PI * i) / 24;
              pts.push([x + ((r0 + r1) / 2) * Math.cos(a), y + ((r0 + r1) / 2) * Math.sin(a)]);
            }
            const save = kw;
            part(pts, [0.08, 0.08, 0.1], marks);
            return save;
          };
        for (const j of ends) {
          const from = made.find((r) => r.pts.some((p) => Math.abs(p[0] - 1) < 1e-9 && Math.abs(p[1] - j) < 1e-6)),
            c = from ? colour(from.s) : [0.3, 0.3, 0.3],
            A = flagPt(0, j),
            Bp = flagPt(1, j),
            C = [0, 0];
          part(seg(Bp, C), c, paths); // cup: in from the side to the centre
          part(seg(C, A), c, paths); // cap: out from the centre to the side
          const mid = (P, Q, t) => [P[0] + (Q[0] - P[0]) * t, P[1] + (Q[1] - P[1]) * t];
          const dot = mid(C, A, 0.55),
            ring = mid(Bp, C, 0.45);
          // filled dot on the cap spoke, open ring on the cup spoke
          for (let k = 1; k <= 3; k++) disc(dot[0], dot[1], 0, (1.5 * kw * k) / 3);
          disc(ring[0], ring[1], 2.0 * kw, 2.6 * kw);
        }
        disc(0, 0, 2.4 * kw, 3.2 * kw); // the centre, where every cap starts and every cup ends
        if (S.qtet) {
          // Each crossing drawn as a q-tetrahedron seen from above (a triangle and its three edges to the apex), in
          // its own cell. Sign of the letter = orientation: + black solid pointing out, − grey dashed pointing in.
          // Consecutive crossings are joined at their shared face (the fold); QTetFoldRibbon.fold_orientation proves
          // a rotation glue alternates the sign, so a fold between two crossings of the same sign is dashed grey:
          // the corpus has no glue for it (C-FW1).
          const { at: colOf } = columns(shown),
            ctr = [],
            // the q-tetrahedron as its electrical network (prop:high-energy-impact-folding-rebound): base v1 v2 v3,
            // apex v0 seen from above; conductances c12 = c03 = 1, c13 = c20 = q, c10 = c23 = q^-1, drawn as
            // width 1, 1.6, 0.55 (widths exaggerated; at q0 the real ratio is 1.11). A negative letter is the
            // mirror, so q and q^-1 swap (a drawing choice). A folded tetrahedron (a step already taken) is the
            // folded facet of the same proposition: hinge 1, both wings [2]_q = q + q^-1.
            tri = (cx, cy, r, ang, cc, plus, folded, out) => {
              const v = [0, 1, 2].map((i) => [cx + r * Math.cos(ang + (2 * PI * i) / 3), cy + r * Math.sin(ang + (2 * PI * i) / 3)]),
                a = [cx, cy],
                W = { one: 0.9, q: plus ? 1.6 : 0.5, qi: plus ? 0.5 : 1.6 };
              if (folded) {
                part(seg(v[0], v[1]), cc, out, W.one);
                part(seg(v[1], v[2]), cc, out, 2.1);
                part(seg(v[2], v[0]), cc, out, 2.1);
                return;
              }
              part(seg(v[0], v[1]), cc, out, W.one); // c12 = 1
              part(seg(v[0], v[2]), cc, out, W.q); // c13 = q
              part(seg(v[1], v[2]), cc, out, W.qi); // c23 = q^-1
              part(seg(a, v[0]), cc, out, W.qi); // c10 = q^-1
              part(seg(a, v[1]), cc, out, W.q); // c20 = q
              part(seg(a, v[2]), cc, out, W.one); // c03 = 1
            };
          shown.letters.forEach((l, i) => {
            if (S.qstep > 0 && colOf[i] >= S.qstep) return; // only the fold steps up to this Wick tick
            const u = (colOf[i] + 0.5) / st.n,
              j = Math.abs(l) - 0.5,
              [cx, cy] = flagPt(u, j),
              th = Math.atan2(cy, cx),
              gap = n > 1 ? Math.abs(fS(0) - fS(1)) * rPent(th) : 0.12,
              r = Math.min(0.62 * gap, 0.35 * Math.hypot(cx, cy) * (2 * PI) / st.n),
              plus = l > 0;
            ctr.push([cx, cy, plus, colOf[i]]);
            tri(cx, cy, r, th + (plus ? 0 : PI), plus ? [0.02, 0.02, 0.02] : [0.3, 0.3, 0.3], plus, S.qstep > 0 && colOf[i] < S.qstep - 1, paths);
          });
          // crossings in one column fold at the same time (one step); each joins the nearest crossing of the step before
          const cols = [...new Set(ctr.map((c) => c[3]))].sort((x, y) => x - y),
            joins = [];
          cols.forEach((c, k) => {
            if (!k) return;
            const prev = ctr.filter((t) => t[3] === cols[k - 1]);
            for (const b of ctr.filter((t) => t[3] === c))
              joins.push([prev.reduce((m, t) => (Math.hypot(t[0] - b[0], t[1] - b[1]) < Math.hypot(m[0] - b[0], m[1] - b[1]) ? t : m)), b]);
          });
          for (const [a, b] of joins) {
            const pts = seg(a, b),
              ok = a[2] !== b[2];
            if (ok) part(pts, [0.35, 0.35, 0.35], paths);
            else for (let k = 0; k < 30; k += 5) part(pts.slice(k, k + 3), [0.55, 0.55, 0.55], paths);
          }
        }
        paths.unshift(...marks.reverse());
      } else if (box) {
        // the return arcs: down round the right end (a cap on its side), back along the bottom, up round the left
        // end (a cup). The strands the Markov moves take away are marked, so their cap and cup show.
        const ends = [...new Set(seamJ.map((j) => +j.toFixed(6)))].sort((a, b) => a - b),
          moves = w.given ? simplest(w.given, 1).moves : [],
          tops = moves.filter((m) => m.side === "top").length,
          bots = moves.length - tops,
          marks = [];
        for (const [k, j] of ends.entries()) {
          const d = r00 + j * step,
            from = made.find((r) => r.pts.some((p) => Math.abs(p[0] - 1) < 1e-9 && Math.abs(p[1] - j) < 1e-6)),
            c = from ? colour(from.s) : [0.3, 0.3, 0.3],
            gone = k >= ends.length - tops || k < bots,
            part = (pts, cc) => {
              const l = [],
                q = [],
                col = [];
              pts.forEach((p, i) => {
                const a = pts[Math.max(0, i - 1)],
                  b2 = pts[Math.min(pts.length - 1, i + 1)],
                  dx = b2[0] - a[0],
                  dy = b2[1] - a[1],
                  m = Math.hypot(dx, dy) || 1;
                l.push(E(p[0] + (dy / m) * hw, p[1] - (dx / m) * hw));
                q.push(E(p[0] - (dy / m) * hw, p[1] + (dx / m) * hw));
                col.push(cc);
              });
              paths.push({ l, r: q, col });
            },
            arc = (cx, a0, a1) =>
              Array.from({ length: 41 }, (_, i) => {
                const a = a0 + ((a1 - a0) * i) / 40;
                return [cx + d * Math.cos(a), d * Math.sin(a)];
              });
          part(arc(Lb, PI / 2, -PI / 2), c);
          part(
            Array.from({ length: 21 }, (_, i) => [Lb - (2 * Lb * i) / 20, -d]),
            c,
          );
          part(arc(-Lb, -PI / 2, -1.5 * PI), c);
          // Closing adds an evaluation (a cap) and a coevaluation (a cup) to every strand and no crossing
          // (rem:braid-closure-physical-reading): a filled dot marks the cap, an open ring the cup. A strand a
          // Markov move takes away gets larger marks: its cup, its one crossing and its cap are one curl.
          const R0 = hw * (gone ? 2.6 : 1.8),
            disc = (x, y, r0, r1) => {
              const l = [],
                q = [],
                col = [];
              for (let i = 0; i <= 24; i++) {
                const a = (2 * PI * i) / 24;
                l.push(E(x + r0 * Math.cos(a), y + r0 * Math.sin(a)));
                q.push(E(x + r1 * Math.cos(a), y + r1 * Math.sin(a)));
                col.push([0.08, 0.08, 0.1]);
              }
              marks.push({ l, r: q, col });
            };
          disc(Lb + d, 0, 0, R0);
          disc(-Lb - d, 0, R0 * 0.5, R0);
        }
        // drawn first, so the marks sit over the strands 
        paths.unshift(...marks.reverse());
      } else if (w.moves && w.moves.length) {
        let top = 0,
          bot = 0;
        for (const mv of w.moves) {
          const up = mv.side === "top",
            j0 = up ? topJ : botJ,
            h = (up ? 1 : -1) * (1.1 + 0.6 * (up ? top++ : bot++)),
            u0 = 0, // the seam, between the last crossing and the first
            A = kinkA,
            col0 = colour(up ? n - 1 : 0);
          // an alpha-shaped loop: both legs on the strand, a crossing above it, a round cap; the leg that passes
          // under is broken, the way the crossing's sign says
          const T0 = 1.25,
            gap = mv.sign > 0 ? -1 : 1,
            pieces = [[], []];
          for (let i = 0; i <= 120; i++) {
            const t = -T0 + (2 * T0 * i) / 120;
            if (Math.abs(t - gap) < 0.12) continue;
            pieces[t < gap ? 0 : 1].push([u0 + A * (t * t * t - t), j0 + (h * (T0 * T0 - t * t)) / (T0 * T0)]);
          }
          for (const pts of pieces) {
            if (pts.length < 2) continue;
            const l = [],
              q = [],
              col = [];
            pts.forEach((p, i) => {
              const a = pts[Math.max(0, i - 1)],
                b2 = pts[Math.min(pts.length - 1, i + 1)],
                du = (b2[0] - a[0]) * st.n * colLen,
                dj = (b2[1] - a[1]) * step,
                k = Math.hypot(du, dj) || 1;
              const nu = ((-dj / k) * hw) / (st.n * colLen),
                nj = ((du / k) * hw) / step;
              l.push(at(p[0] - nu, p[1] - nj));
              q.push(at(p[0] + nu, p[1] + nj));
              col.push(col0);
            });
            paths.push({ l, r: q, col });
          }
        }
      }
      if (S.guide && S.where === "tile") {
        // The pentagon cut into its 10 flag triangles (centre, corner, middle of a side), and one tick per
        // crossing round the outside: the angle round the centre is the time of the thermal circle.
        const line = (pts, c, w) => {
          const l = [],
            q = [],
            col = [];
          pts.forEach((p, i) => {
            const a = pts[Math.max(0, i - 1)],
              b2 = pts[Math.min(pts.length - 1, i + 1)],
              d = [b2[0] - a[0], b2[1] - a[1]],
              k = Math.hypot(d[0], d[1]) || 1,
              o = [(-d[1] / k) * w, (d[0] / k) * w];
            const lift = (x, y) => [x, y, Math.sqrt(1 + x * x + y * y)];
            l.push(lift(p[0] + o[0], p[1] + o[1]));
            q.push(lift(p[0] - o[0], p[1] - o[1]));
            col.push(c);
          });
          paths.unshift({ l, r: q, col });
        };
        for (let m = 0; m < 10; m++) {
          const end = m % 2 ? B.outR : B.inR,
            pts = [];
          for (let i = 0; i <= 24; i++) pts.push(B.polar((end * i) / 24, (m * PI) / 5));
          line(pts, COL.pink, 0.004);
        }
        for (let c = 0; c < st.n; c++) {
          const th = 2 * PI * (c / st.n + sh);
          line([B.polar(0.585, th), B.polar(0.62, th)], COL.pink, 0.005);
        }
      }
      if (S.guide && loopById(S.where)) {
        const L = loopById(S.where),
          l = [],
          q = [],
          col = [],
          m = Math.ceil(L.length / 0.03);
        for (let i = 0; i <= m; i++) {
          const t = (i / m - 0.5) * L.length,
            p = (s) => B.ap(L.frame, [sinh(t) * cosh(s), sinh(s), cosh(t) * cosh(s)]);
          l.push(p(0.006));
          q.push(p(-0.006));
          col.push(COL.pink);
        }
        paths.unshift({ l, r: q, col });
      }
      ribs.braid = ribbon(withOutline(paths));
      return { w, comp, cols: st.n };
    }
    // ---------- numbers 1 to 12
    {
      const c = document.createElement("canvas");
      c.width = 1024;
      c.height = 768;
      const x = c.getContext("2d");
      x.font = "600 150px 'STIX Two Text',Georgia,serif";
      x.textAlign = "center";
      x.textBaseline = "middle";
      for (let i = 0; i < 12; i++) {
        const X = 128 + 256 * (i % 4),
          Y = 128 + 256 * Math.floor(i / 4);
        x.fillText(i + 1, X, Y);
        if (i === 5 || i === 8) x.fillRect(X - 38, Y + 64, 76, 10);
      }
      gl.bindTexture(gl.TEXTURE_2D, gl.createTexture());
      gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, c);
      gl.generateMipmap(gl.TEXTURE_2D);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR_MIPMAP_LINEAR);
    }

    // ---------- camera
    const cam = {};
    let homeCam,
      morph = 1,
      morphTo = 1,
      dirty = true;
    const rx = (a) => {
        const c = Math.cos(a),
          s = Math.sin(a);
        return [1, 0, 0, 0, c, -s, 0, s, c];
      },
      ry = (a) => {
        const c = Math.cos(a),
          s = Math.sin(a);
        return [c, 0, s, 0, 1, 0, -s, 0, c];
      },
      rz = (a) => {
        const c = Math.cos(a),
          s = Math.sin(a);
        return [c, -s, 0, s, c, 0, 0, 0, 1];
      };
    const plane = () => S.surf === "disc" || S.surf === "bowl";
    function facing() {
      // turn a closed shape so that the middle of the braid looks at us
      const L = loopById(S.where),
        o = L ? foldM(B.ap(L.frame, [0, 0, 1])) : null,
        q = L ? B.ap(o.M, B.ap(L.frame, [0, 0, 1])) : [0, 0, 1],
        n = space(closed[S.surf].f, L ? o.p : 0, [q[0] / q[2] + 1e-6, q[1] / q[2]])[1];
      const x = unit(crs(Math.abs(n[1]) > 0.9 ? [1, 0, 0] : [0, 1, 0], n));
      return ortho(B.mul(rx(0.2), [...x, ...crs(n, x), ...n]));
    }
    function home() {
      cam.x = cam.y = 0;
      cam.z = plane() && (S.where === "tile" || S.where === "box" || S.where === "flag") ? 1.7 : S.where === "dessin" ? 1.2 : 1;
      view.V = B.I3;
      view.G = B.id5;
      cam.R =
        S.surf === "disc" ? B.I3 : S.surf === "bowl" ? rx(-0.72) : S.surf === "ring" ? B.mul(rx(-1.15), rz(-PI / 2)) : facing();
      homeCam = { z: cam.z, R: cam.R };
      copies();
      dirty = true;
    }
    const ortho = (m) => {
      let a = unit(m.slice(0, 3)),
        b = m.slice(3, 6);
      b = unit(sub(b, scl(a, dot(a, b))));
      return [...a, ...b, ...crs(a, b)];
    };
    const turn = (dx, dy) => {
      cam.R = ortho(B.mul(B.mul(ry(dx), rx(dy)), cam.R));
      dirty = true;
    };
    const roll = (a) => {
      cam.R = ortho(B.mul(rz(-a), cam.R));
      dirty = true;
    };
    function move(dx, dy) {
      // screen shares, in units of the view height
      const h = 3.1 / cam.z;
      dx *= h;
      dy *= h;
      if (plane()) {
        const R = cam.R,
          vx = R[0] * dx + R[3] * dy,
          vy = R[1] * dx + R[4] * dy,
          k = morph > 0.5 ? 2.2 : 1.6;
        view.V = B.fix(B.mul(B.pushTo(vx * k, vy * k), view.V));
        recentre();
      } else {
        cam.x += dx;
        cam.y += dy;
      }
      dirty = true;
    }
    function recentre() {
      let ch = false;
      for (let n = 0; n < 40; n++) {
        const o = B.ap(B.inv(view.V), [0, 0, 1]);
        let b = -1,
          far = 1e-9;
        for (let k = 0; k < 5; k++) {
          const d = B.lor(o, B.sideNormal[k]);
          if (d > far) {
            far = d;
            b = k;
          }
        }
        if (b < 0) break;
        view.V = B.fix(B.mul(view.V, B.stepM[b]));
        view.G = B.pm(view.G, B.stepG[b]);
        ch = true;
      }
      if (ch) copies();
    }
    const zoom = (k) => {
      cam.z = Math.min(60, Math.max(0.4, cam.z * k));
      dirty = true;
    };

    // ---------- drawing
    function common(pr, W, H) {
      gl.useProgram(pr.p);
      const f = 3.2,
        asp = W / H,
        fit = Math.min(1, asp * 1.02),
        a = f * fit * cam.z,
        n = 1,
        fr = 12,
        d = 5; // tall screens fit the width
      gl.uniformMatrix4fv(pr.u("uP"), false, [
        a / asp,
        0,
        0,
        0,
        0,
        a,
        0,
        0,
        0,
        0,
        -(fr + n) / (fr - n),
        -1,
        0,
        0,
        (-2 * fr * n) / (fr - n),
        0,
      ]);
      const R = cam.R;
      gl.uniformMatrix3fv(pr.u("uR"), true, R);
      gl.uniform3f(pr.u("uT"), plane() ? 0 : cam.x, plane() ? 0 : cam.y, -d);
      const ring = S.surf === "ring",
        L = ringLoop();
      gl.uniform1i(pr.u("uModel"), ring ? 1 : plane() ? 0 : 2);
      gl.uniform1f(pr.u("uM"), morph);
      gl.uniform1f(pr.u("uC"), L.length / 2 / PI);
      gl.uniform1f(pr.u("uHalf"), L.length / 2);
      if (pr === P.tile || pr === P.rib) gl.uniformMatrix3fv(pr.u("uV"), true, ring ? frameInv() : view.V);
    }
    // the stage's own colour, so that an exported picture is opaque
    const paper = () => [
      ...getComputedStyle($("stage"))
        .backgroundColor.match(/\d+/g)
        .slice(0, 3)
        .map((x) => x / 255),
      1,
    ];
    function draw() {
      const dpr = Math.min(2, devicePixelRatio || 1),
        W = Math.round(canvas.clientWidth * dpr),
        H = Math.round(canvas.clientHeight * dpr);
      if (!W || !H) return;
      if (canvas.width !== W || canvas.height !== H) {
        canvas.width = W;
        canvas.height = H;
      }
      gl.viewport(0, 0, W, H);
      gl.clearColor(...paper());
      gl.clear(gl.COLOR_BUFFER_BIT | gl.DEPTH_BUFFER_BIT);
      gl.enable(gl.DEPTH_TEST);
      const cl = closed[S.surf],
        t = cl ? P.tileC : P.tile,
        r = cl ? P.ribC : P.rib;
      const hit = [...Array(24)].map((_, p) => (ribs.braid && ribs.braid.hit[p] ? 1 : 0)),
        only = S.only && hit.some(Boolean);
      common(t, W, H);
      gl.uniform1f(t.u("uBias"), 0);
      gl.uniform1f(t.u("uNum"), S.num ? 1 : 0);
      gl.uniform1i(t.u("uOnly"), only ? 1 : 0);
      gl.uniform1f(t.u("uDom"), plane() && S.dom ? 1 : 0);
      gl.uniform1fv(t.u("uHit"), hit);
      for (let i = 0; i < 8; i++) gl.disableVertexAttribArray(i);
      if (cl) {
        attr(0, cl.tiles, 3, 10, 0);
        attr(1, cl.tiles, 3, 10, 3);
        attr(2, cl.tiles, 2, 10, 6);
        attr(3, cl.tiles, 2, 10, 8);
        gl.drawArrays(gl.TRIANGLES, 0, cl.n);
      } else {
        attr(0, tileBuf, 2, 2, 0);
        for (let i = 0; i < 3; i++) attr(1 + i, instBuf, 3, 11, 3 * i, 1);
        attr(4, instBuf, 2, 11, 9, 1);
        gl.drawArraysInstanced(gl.TRIANGLES, 0, nTile, nInst);
      }
      for (const ghost of S.ghost ? [0, 1] : [0]) {
        common(r, W, H);
        gl.uniform1f(r.u("uBias"), 0.0011);
        gl.uniform1f(r.u("uGhost"), ghost ? 0.34 : 1);
        if (ghost) {
          gl.enable(gl.BLEND);
          gl.blendFunc(gl.ONE, gl.ONE_MINUS_SRC_ALPHA);
          gl.depthFunc(gl.GREATER);
          gl.depthMask(false);
        }
        if (cl) {
          if (cl.nr) {
            attr(0, cl.rib, 3, 10, 0);
            attr(1, cl.rib, 3, 10, 3);
            attr(2, cl.rib, 4, 10, 6);
            gl.disableVertexAttribArray(3);
            gl.drawArrays(gl.TRIANGLES, 0, cl.nr);
          }
        } else
          [ribs.braid].forEach(
            (rb) =>
              rb &&
              rb.parts.forEach((q) => {
                const c = perLabel[q.p];
                if (!q.n || !c.n) return;
                gl.uniform1f(r.u("uBias"), 0.0011);
                attr(0, q.b, 3, 7, 0);
                attr(1, q.b, 4, 7, 3);
                for (let i = 0; i < 3; i++) attr(2 + i, c.b, 3, 9, 3 * i, 1);
                gl.drawArraysInstanced(gl.TRIANGLES, 0, q.n, c.n);
              }),
          );
      }
      gl.disable(gl.BLEND);
      gl.depthFunc(gl.LESS);
      gl.depthMask(true);
    }
    const still = matchMedia("(prefers-reduced-motion: reduce)").matches;
    let last = 0;
    function frame(t) {
      const dt = Math.min(0.05, (t - last) / 1000);
      last = t;
      if (S.spin && !ptr.size) {
        if (plane()) cam.R = ortho(B.mul(cam.R, rz(dt * 0.35)));
        else if (S.surf === "ring") cam.R = ortho(B.mul(cam.R, rz(dt * 0.35)));
        else cam.R = ortho(B.mul(ry(dt * 0.35), cam.R));
        dirty = true;
      }
      if (morph !== morphTo) {
        const s = still ? 1 : dt * 1.4;
        morph = Math.abs(morphTo - morph) <= s ? morphTo : morph + Math.sign(morphTo - morph) * s;
        if (morph === morphTo) copies();
        dirty = true;
      }
      if (dirty) {
        dirty = false;
        draw();
      }
      requestAnimationFrame(frame);
    }

    // ---------- touch, mouse, keys
    const ptr = new Map();
    let two = null;
    const span = () => {
      const [a, b] = [...ptr.values()];
      return { d: Math.hypot(a.x - b.x, a.y - b.y), a: Math.atan2(b.y - a.y, b.x - a.x), x: (a.x + b.x) / 2, y: (a.y + b.y) / 2 };
    };
    canvas.addEventListener("pointerdown", (e) => {
      canvas.setPointerCapture(e.pointerId);
      ptr.set(e.pointerId, { x: e.clientX, y: e.clientY });
      if (ptr.size === 2) two = span();
    });
    canvas.addEventListener("pointermove", (e) => {
      const p = ptr.get(e.pointerId);
      if (!p) return;
      const dx = e.clientX - p.x,
        dy = e.clientY - p.y,
        h = Math.min(canvas.clientHeight, canvas.clientWidth);
      p.x = e.clientX;
      p.y = e.clientY;
      if (ptr.size === 1) {
        if (S.mode === "move" || e.shiftKey || e.buttons === 2) move(dx / h, -dy / h);
        else turn((dx / h) * 3, (dy / h) * 3);
      } else if (ptr.size === 2) {
        const n = span();
        zoom(n.d / two.d);
        move((n.x - two.x) / h, -(n.y - two.y) / h);
        let a = n.a - two.a;
        if (a > PI) a -= 2 * PI;
        if (a < -PI) a += 2 * PI;
        roll(a);
        two = n;
      }
    });
    for (const v of ["pointerup", "pointercancel"])
      canvas.addEventListener(v, (e) => {
        ptr.delete(e.pointerId);
        two = ptr.size === 2 ? span() : null;
      });
    canvas.addEventListener("contextmenu", (e) => e.preventDefault());
    canvas.addEventListener(
      "wheel",
      (e) => {
        e.preventDefault();
        zoom(Math.exp(-e.deltaY * 0.0015));
      },
      { passive: false },
    );
    canvas.tabIndex = 0;
    canvas.addEventListener("keydown", (e) => {
      const k = { ArrowLeft: [-1, 0], ArrowRight: [1, 0], ArrowUp: [0, -1], ArrowDown: [0, 1] }[e.key];
      if (k) {
        e.preventDefault();
        S.mode === "move" ? move(k[0] * 0.06, -k[1] * 0.06) : turn(k[0] * 0.15, k[1] * 0.15);
      } else if (e.key === "+" || e.key === "=") zoom(1.2);
      else if (e.key === "-") zoom(1 / 1.2);
    });
    new ResizeObserver(() => {
      dirty = true;
    }).observe(canvas);

    // ---------- controls
    const press = (id, v) => $(id).setAttribute("aria-pressed", v),
      fill = (sel, list) => {
        sel.replaceChildren(
          ...list.map(([v, t]) => {
            const o = document.createElement("option");
            o.value = v;
            o.textContent = t;
            return o;
          }),
        );
      };
    const small = (n) => String(n).replace(/\d/g, (d) => "₀₁₂₃₄₅₆₇₈₉"[d]),
      sup = (n) => String(n).replace(/\d/g, (d) => "⁰¹²³⁴⁵⁶⁷⁸⁹"[d]);
    const sg = (l) => "σ" + small(Math.abs(l) - 1) + (l < 0 ? "⁻¹" : "");
    const cap1 = (s) => s[0].toUpperCase() + s.slice(1);
    const nameEl = (z) =>
      words.nuclides
        .find((u) => u.z === z)
        .name.replace(/[-\s]?\d+$/, "")
        .replace(/^(Deuterium|Tritium)$/, "Hydrogen");
    SURF.forEach((s) => {
      const b = document.createElement("button");
      b.id = "s-" + s.id;
      b.textContent = s.name;
      b.onclick = () => {
        setSurf(s.id);
      };
      $("surf").append(b);
    });
    fill($("dict"), [
      ["particles", "Particles"],
      ["nuclides", "Nuclides"],
      ["bring", "Links without a particle name"],
      ["fcc", "Six loops of the FCC covering"],
      ["none", "No braid"],
    ]);
    fill($("bond"), [
      ["cube", "Six crossings a bond"],
      ["one", "Atom word, one crossing"],
      ["free", "No bonds"],
    ]);
    fill($("where"), [
      ["tile", "Round the middle of one tile"],
      ["box", "Across one tile, closed round the outside"],
      ["flag", "On the flag triangles: cap and cup on spokes to the centre"],
      ["dessin", "Walk on the dessin, along the sides (3 strands)"],
      ...bring.loops.map((l) => [l.id, `${l.name}, length ${l.length.toFixed(2)}`]),
    ]);
    const els = [...new Set(words.nuclides.map((u) => u.z))].sort((a, b) => a - b);
    fill(
      $("el"),
      els.map((z) => [z, `${z}  ${nameEl(z)}`]),
    );
    function lists() {
      const nu = S.dict === "nuclides";
      $("elRow").hidden = $("bondRow").hidden = !nu;
      $("itRow").hidden = S.dict === "none" || S.dict === "fcc";
      $("dict").value = S.dict;
      $("bond").value = S.bond;
      $("where").value = S.where;
      if (nu) {
        $("el").value = S.el;
        const iso = words.nuclides.filter((u) => u.z === S.el).sort((a, b) => a.n - b.n);
        if (!iso.some((u) => u.z + "," + u.n === S.iso)) S.iso = iso[0].z + "," + iso[0].n;
        fill(
          $("it"),
          iso.map((u) => [u.z + "," + u.n, `${sup(u.z + u.n)}${u.symbol}  ${u.name}`]),
        );
        $("it").value = S.iso;
      } else if (S.dict !== "none" && S.dict !== "fcc") {
        fill(
          $("it"),
          (S.dict === "bring" ? words.torus : words.particles).map((p, i) => [
            i,
            p.symbol ? `${p.symbol}  ${cap1(p.name)}` : p.name,
          ]),
        );
        $("it").value = S.item[S.dict];
      }
    }
    function tell(b) {
      const k = $("key");
      k.replaceChildren();
      if (!b) {
        $("word").textContent = "";
        $("info").textContent = S.dict === "none" ? "" : "";
        return;
      }
      if (b.fcc) {
        $("word").textContent = "";
        SIX.forEach((c, i) => {
          const s = document.createElement("span"),
            e = document.createElement("i");
          e.style.background = css(c);
          s.append(e, "loop " + fcc.loops[i].id);
          k.append(s);
        });
        $("info").textContent =
          "Six closed loops along sides of the tiling, all through the corner marked with a ring. Cut along them, Bring’s surface opens into one face; gluing copies of that face builds a covering on which the FCC contact graph lies with no crossings. Each loop changes sheet, so the covering is the double cover of genus 7. The six loops are one choice among several: the paper does not fix them. Loops share some sides near the corner; they are drawn side by side, each at its own offset.";
        return;
      }
      if (b.dessin) {
        const w = word();
        $("word").textContent = w ? (w.given || w).letters.slice(0, 60).map(sg).join(" ") : "";
        if (b.legs)
          ["h₀", "h₁", "h₂", "(h₀h₁h₂)⁻¹"].forEach((n, i) => {
            const s = document.createElement("span"),
              e = document.createElement("i");
            e.style.background = css([COL.blue, COL.orange, COL.green, COL.purple][i]);
            s.append(e, n + ": " + (b.legs[i] || "none"));
            k.append(s);
          });
        $("info").textContent = "";
        return;
      }
      const { w, comp, cols } = b,
        L = w.letters;
      $("word").textContent = L.slice(0, 60).map(sg).join(" ") + (L.length > 60 ? " …" : "");
      const key = w.A
        ? [
            ["protons", COL.red],
            ["neutrons", COL.blue],
          ].filter((_, i) => (i ? w.A > w.z : w.z))
        : comp.n === 1
          ? [["one closed strand", COL.purple]]
          : TRI.slice(0, comp.n).map((c, i) => ["closed strand " + (i + 1), c]);
      for (const [t, c] of key) {
        const s = document.createElement("span"),
          i = document.createElement("i");
        i.style.background = css(c);
        s.append(i, t);
        k.append(s);
      }
      let t = `${w.strands} strands, ${L.length} ${L.length === 1 ? "crossing" : "crossings"}. Closed up it has ${comp.n} ${comp.n === 1 ? "component" : "components"}.`;
      if (w.A) t += " Protons come first, then neutrons.";
      if (w.A && S.bond === "cube" && w.A > 1)
        t += " This word depends only on the number of nucleons; only the colours tell protons from neutrons.";
      if (w.A && S.bond === "one" && w.A > 1)
        t +=
          " The paper averages the crossing between a proton and a neutron over σ and σ⁻¹; the drawing shows the branch with σ. Where a bond joins two nucleons, the colour changes at the starting line.";
      if (w.A > 20) t += " Zoom in to follow single strands.";
      if (w.given)
        t += w.reduced
          ? ` Drawn in its simplest form: the paper's word ${w.given.letters.map(sg).join(" ")} on ${w.given.strands} strands closes up to the same link as this one, by Markov moves. Each strand they removed is the small loop at the seam: it came in, crossed once and went back, a cap and a cup joined by one crossing, which the Markov move shrinks away.`
          : " This word has no shorter form by the Markov moves tried here.";
      if (S.dict === "particles") t += " Particles without a single braid word are not in the list.";
      if (S.dict === "bring") t += " The list has the Borromean link and the six torus knots of genus at most 4.";
      $("info").textContent = t;
    }
    function refresh() {
      lists();
      const b = braid();
      tell(b);
      const inTile = S.where === "tile";
      $("whereNote").textContent = S.where === "dessin"
        ? b && b.legs
          ? `Derived, and proved in Lean with no sorry (hurwitz-dart-walk-and-chevalley-weil-a5, item 2). The sides of the tiling, each with a direction, are the 120 elements of S₅: the dessin of Bring's surface. The word acts on the triple (A, S, L⁻¹) by Hurwitz moves and gives three sides h₀, h₁, h₂; each has one shortest walk (straight on, a turn round a pentagon, or back). Blue, orange, green and purple are the walks of h₀, h₁, h₂ and (h₀h₁h₂)⁻¹, which is always 1 because Hurwitz moves keep the product, so its walk is empty. Together they come back, on Bring's surface, to the side they started on, marked with a ring; in this covering picture the end can land on another copy of that side, so the drawing need not close up here. Moves: ${b.legs.map((x) => x || "none").join(" · ")}. Only the starting side is free, and every side is like every other. A side gone along twice is drawn twice, side by side. The paper does not say which part is a cap or a cup, and this walk is not a drawing of the link.`
          : `The walk is proved for words on three strands only; this word has ${b ? b.strands : "more"} strands.`
        : S.where === "flag"
        ? "Your proposal, drawn as asked; not derived and not in the paper. The pentagon is cut into its flag triangles, and cut again as the word gets longer, but never into more cells than the word has crossings. Each strand starts at the centre and goes out along a spoke to the edge (the cap, filled dot), runs all the way round the five sides, and comes back in along a spoke to the centre (the cup, open ring). Every strand has its own loop, nested inside the one before, and all of them meet at the centre. Where the loops start, and the sizes, are choices. With Crossings as q-tetrahedra on, each crossing is a small tetrahedron seen from above: solid black pointing out for a positive letter, dashed grey pointing in for a negative one. Crossings in the same column fold at the same time, as one step; each is joined to the nearest crossing of the step before, where the two tetrahedra share a face (a fold). The paper proves that folding by a rotation alternates the sign, so a solid join is a fold the paper has, and a dashed join, between two crossings of the same sign, is a fold it does not have yet. Reading a fold as a braid letter is a dictionary the paper chose."
        : S.where === "box"
        ? "The braid runs left to right across the middle of the tile, one crossing per tick. Each strand closes up round the outside: down round the right end, back along the bottom, up round the left end. The turn at each end is a cap and a cup. With Fewest strands on, the strands a Markov move takes away are kept, with larger marks: that strand's cup, its one crossing and its cap form a curl, and removing it leaves the smaller braid. Closing the braid adds a cap (filled dot, an evaluation) and a cup (open ring, a coevaluation) to every strand and no crossing. Derived: the strand offsets and one crossing per tick. A choice, not fixed by the paper: which tile, the shape of the return arcs, and the size."
        : S.dict === "fcc"
        ? "The loops follow sides of the tiling, so this setting does not move them."
        : inTile
        ? `The circle can shrink to a point, so this is the closed diagram of the braid closure. Time runs round the circle: one crossing per tick, the thermal circle of the Wick rotation. Strands sit on rings, from the inside out. Show the ticks to see the tile cut into its 10 flag triangles and one tick for each crossing. The length of a tick is set by the word, so that the ticks fill the circle: the paper does not fix it in this picture's units. The tile is ${tileName(0)}, which holds the middle of the view; the value is the same round any other point.`
        : "The loop goes round a hole and cannot shrink, so this is not the braid closure of the paper, which is a number. All strands run side by side along it. Letters on different strands are drawn at the same height.";
      if (closed[S.surf]) toClosed(S.surf, [ribs.braid]);
      dirty = true;
    }
    function setSurf(id) {
      const was = plane();
      S.surf = id;
      const s = SURF.find((x) => x.id === id);
      SURF.forEach((x) => press("s-" + x.id, x.id === id));
      $("cap").textContent = s.cap;
      $("surfNote").textContent = s.note;
      morphTo = id === "disc" ? 0 : 1;
      if (!was || !plane()) morph = morphTo;
      home();
      refresh();
      copies();
    }
    const step = (sel, d) => {
      const o = $(sel);
      o.selectedIndex = (o.selectedIndex + d + o.length) % o.length;
      o.dispatchEvent(new Event("change"));
    };
    $("dict").onchange = (e) => {
      S.dict = e.target.value;
      refresh();
    };
    $("el").onchange = (e) => {
      S.el = +e.target.value;
      const u = words.nuclides.filter((x) => x.z === S.el);
      S.iso = u[0].z + "," + u[0].n;
      refresh();
    };
    $("it").onchange = (e) => {
      if (S.dict === "nuclides") S.iso = e.target.value;
      else S.item[S.dict] = +e.target.value;
      refresh();
    };
    $("bond").onchange = (e) => {
      S.bond = e.target.value;
      refresh();
    };
    $("where").onchange = (e) => {
      S.where = e.target.value;
      refresh();
      copies();
    };
    $("elPrev").onclick = () => step("el", -1);
    $("elNext").onclick = () => step("el", 1);
    $("itPrev").onclick = () => step("it", -1);
    $("itNext").onclick = () => step("it", 1);
    for (const [id, k] of [
      ["tNum", "num"],
      ["tOnly", "only"],
      ["tSpin", "spin"],
      ["tGhost", "ghost"],
    ])
      $(id).onclick = () => {
        S[k] = !S[k];
        press(id, S[k]);
        dirty = true;
      };
    const mode = (m) => {
      S.mode = m;
      press("mTurn", m === "turn");
      press("mMove", m === "move");
    };
    $("mTurn").onclick = () => mode("turn");
    $("mMove").onclick = () => mode("move");
    $("zin").onclick = () => zoom(1.3);
    $("zout").onclick = () => zoom(1 / 1.3);
    $("reset").onclick = home;
    const RANGE = [
      ["space", "%"],
      ["cross", "%"],
      ["thick", "%"],
      ["slide", "%"],
    ];
    let queued = false;
    const showRange = () =>
      RANGE.forEach(([k, u]) => {
        $("r-" + k).value = S[k];
        $("v-" + k).textContent = S[k] + " " + u;
      });
    const later = () => {
      if (queued) return;
      queued = true;
      requestAnimationFrame(() => {
        queued = false;
        refresh();
      });
    };
    RANGE.forEach(([k]) => {
      const el = $("r-" + k),
        nudge = (d) => {
          S[k] = Math.min(+el.max, Math.max(+el.min, S[k] + d * +el.dataset.step));
          showRange();
          later();
        };
      el.oninput = () => {
        S[k] = +el.value;
        showRange();
        later();
      };
      $("a-" + k).onclick = () => nudge(-1);
      $("b-" + k).onclick = () => nudge(1);
    });
    $("tSimple").onclick = () => {
      S.simple = !S.simple;
      press("tSimple", S.simple);
      refresh();
    };
    $("tFlags").onclick = () => {
      S.flags = !S.flags;
      press("tFlags", S.flags);
    press("tQtet", S.qtet);
      refresh();
    };
    $("tQtet").onclick = () => {
      S.qtet = !S.qtet;
      press("tQtet", S.qtet);
      refresh();
    };
    $("tOutline").onclick = () => {
      S.outline = !S.outline;
      press("tOutline", S.outline);
      refresh();
    };
    $("tDom").onclick = () => {
      S.dom = !S.dom;
      press("tDom", S.dom);
      dirty = true;
    };
    $("tGuide").onclick = () => {
      S.guide = !S.guide;
      press("tGuide", S.guide);
      refresh();
    };
    $("pathReset").onclick = () => {
      Object.assign(S, PATH);
      showRange();
      refresh();
    };
    // ---------- the state as URL parameters, the names the views of sim:bring-braids-3d use
    const round = (m, k) => m.map((x) => +x.toFixed(k));
    function getParams() {
      const o = { surface: S.surf };
      if (S.dict === "nuclides") Object.assign(o, { nuclide: S.iso, bond: S.bond });
      else o.word = S.dict === "none" || S.dict === "fcc" ? S.dict : (S.dict === "bring" ? words.torus : words.particles)[S.item[S.dict]].id;
      if (S.where !== "tile") o.loop = S.where;
      for (const [k, d] of Object.entries(PATH)) if (S[k] !== d) o[k] = S[k];
      for (const [k, d] of [
        ["num", false],
        ["only", false],
        ["ghost", true],
        ["guide", false],
        ["simple", false],
        ["dom", true],
      ])
        if (S[k] !== d) o[k] = S[k] ? "1" : "0";
      const h = homeCam;
      if (Math.abs(cam.z / h.z - 1) > 1e-6) o.zoom = +cam.z.toFixed(4);
      if (cam.R.some((x, i) => Math.abs(x - h.R[i]) > 1e-6)) o.turn = round(cam.R, 5).join(" ");
      if (cam.x || cam.y) o.shift = round([cam.x, cam.y], 4).join(" ");
      if (view.V.some((x, i) => Math.abs(x - B.I3[i]) > 1e-9)) o.at = view.G.join("") + " " + round(view.V, 6).join(" ");
      return o;
    }
    function setParams(q) {
      if (words.nuclides.some((u) => u.z + "," + u.n === q.nuclide)) {
        S.dict = "nuclides";
        S.iso = q.nuclide;
        S.el = +q.nuclide.split(",")[0];
      } else if (q.word === "none" || q.word === "fcc") S.dict = q.word;
      else
        for (const [d, list] of [
          ["particles", words.particles],
          ["bring", words.torus],
        ]) {
          const i = list.findIndex((p) => p.id === q.word);
          if (i >= 0) {
            S.dict = d;
            S.item[d] = i;
          }
        }
      if (["cube", "one", "free"].includes(q.bond)) S.bond = q.bond;
      if (loopById(q.loop) || q.loop === "box" || q.loop === "flag" || q.loop === "dessin") S.where = q.loop;
      for (const k of Object.keys(PATH)) {
        const el = $("r-" + k),
          n = Number(q[k]);
        if (k in q && n >= +el.min && n <= +el.max) S[k] = n;
      }
      for (const k of ["num", "only", "ghost", "guide", "simple", "dom", "outline", "flags", "qtet"]) if (k in q) S[k] = q[k] === "1";
      if (Number(q.qstep) > 0) S.qstep = Number(q.qstep);
      setSurf(SURF.some((s) => s.id === q.surface) ? q.surface : S.surf);
      const nums = (s, n) => {
        const m = String(s ?? "")
          .trim()
          .split(/\s+/)
          .map(Number);
        return m.length === n && m.every(Number.isFinite) ? m : null;
      };
      if (Number(q.zoom) > 0) zoom(Number(q.zoom) / cam.z);
      const R = nums(q.turn, 9),
        at = nums(q.at, 10),
        xy = nums(q.shift, 2);
      if (R) cam.R = ortho(R);
      if (xy) [cam.x, cam.y] = xy;
      if (at && plane()) {
        const g = String(q.at).trim().slice(0, 5);
        if ([...g].sort().join("") === "01234") {
          view.G = [...g].map(Number);
          view.V = B.fix(at.slice(1));
          copies();
        }
      }
      dirty = true;
    }
    setParams(params);
    showRange();
    press("tNum", S.num);
    press("tOnly", S.only);
    press("tSpin", S.spin);
    press("tGhost", S.ghost);
    press("tGuide", S.guide);
    press("tSimple", S.simple);
    press("tDom", S.dom);
    press("tOutline", S.outline);
    press("tFlags", S.flags);
    mode(S.mode);
    requestAnimationFrame(frame);
    return { S, getParams, refresh, setSurf, draw, cam, zoom, turn, move, home, view, word };
  }
  // Start with the given parameters; resolves to the handle the page registers with QouSim.
  globalThis.startBringBraids = async (params, { PARTICLES, ELEMENT_SYMBOLS }) => {
    try {
      if (!gl) throw Error("this page needs WebGL 2, which this browser does not offer");
      const [nuclides, loops, shape, fcc, dartWalk] = await Promise.all(
        ["nuclides", "loops", "shape", "fcc_loops", "dart_walk"].map(async (f) => {
          const r = await fetch(`bring_braids_3d/${f}.json`);
          if (!r.ok) throw Error(f);
          return r.json();
        }),
      );
      const words = {
        particles: PARTICLES.filter((p) => p.word).map((p) => ({
          id: p.id,
          name: p.id.replaceAll("-", " "),
          symbol: p.symbol,
          ...p.word,
        })),
        torus: [
          { id: "borromean", name: "(σ₀σ₁⁻¹)³, the Borromean link", strands: 3, letters: cube(1) },
          ...[
            [2, 3],
            [2, 5],
            [2, 7],
            [2, 9],
            [3, 4],
            [3, 5],
          ].map(([m, n]) => ({ id: `T${m}${n}`, name: `T(${m}, ${n})`, ...torus(m, n) })),
        ],
        nuclides: nuclides.nuclides.map(([z, n, name]) => ({ z, n, name, symbol: ELEMENT_SYMBOLS[z] })),
      };
      return start(params, words, loops, shape, fcc, dartWalk.table);
    } catch (e) {
      fail("Could not start: " + e.message);
      throw e;
    }
  };
}
