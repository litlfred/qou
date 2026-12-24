"""Exploratory: sqrt(3)-subdivision of the chiral q-tetrahedron surface (refine all 4 facets at a centre, flip all 6 old edges).
Are all cotangent weights of the result positive? Intrinsic lengths, mpmath 60 dps. Edge conductances as in
prop:high-energy-impact-folding-rebound: c12=c03=1, c13=c20=q, c10=c23=1/q; each facet's shape = its cotangent triangle."""
import mpmath as mp, itertools
def run(qv, centre):
    with mp.workdps(max(60, mp.mp.dps)):
        return _run(qv, centre)
def _run(qv, centre):
    q = mp.mpf(qv); s = q+1+1/q; r = mp.sqrt(s)
    c = {(1, 2): 1, (0, 3): 1, (1, 3): q, (0, 2): q, (0, 1): 1/q, (2, 3): 1/q}
    C = lambda i, j: c[tuple(sorted((i, j)))]
    # side length ∝ sin(opposite angle) = 1/sqrt(1+cot^2), cot = C/r  (same shape for every facet -> consistent lengths)
    L = lambda i, j: 1/mp.sqrt(1+(C(i, j)/r)**2)
    faces = [(0, 1, 2), (0, 1, 3), (0, 2, 3), (1, 2, 3)]
    def place(f, i, j, up):  # coords of face f with i at 0, j at (L,0), third vertex above/below
        k = [v for v in f if v not in (i, j)][0]; a, b, d = L(i, j), L(i, k), L(j, k)
        x = (a*a+b*b-d*d)/(2*a); y = mp.sqrt(b*b-x*x)
        return {i: mp.matrix([0, 0]), j: mp.matrix([a, 0]), k: mp.matrix([x, y if up else -y])}
    def centre_pt(f, pts):
        if centre == 'centroid': w = {v: 1 for v in f}
        else: w = {v: 1/C(*[u for u in f if u != v]) for v in f}   # ∝ 1/(opposite side conductance)
        return sum((w[v]*pts[v] for v in f), mp.matrix([0, 0]))/sum(w.values())
    # lengths |v P_f| and |P_f P_g| (across shared edge)
    d = {}
    for f in faces:
        i, j = f[0], f[1]; pts = place(f, i, j, True); P = centre_pt(f, pts)
        for v in f: d[(v, f)] = mp.norm(pts[v]-P)
    for f, g in itertools.combinations(faces, 2):
        sh = [v for v in f if v in g]
        if len(sh) != 2: continue
        i, j = sh; pf = place(f, i, j, True); pg = place(g, i, j, False)
        d[(f, g)] = d[(g, f)] = mp.norm(centre_pt(f, pf)-centre_pt(g, pg))
    # triangles of the sqrt3 mesh: (v, P_f, P_g) for each old edge (i,j) shared by f,g and each endpoint v
    W = {}
    def cotan(a, b, cc):  # angle opposite side a, given side lengths
        A = mp.sqrt((a+b+cc)*(-a+b+cc)*(a-b+cc)*(a+b-cc))/4
        return (b*b+cc*cc-a*a)/(4*A)
    for f, g in itertools.combinations(faces, 2):
        sh = [v for v in f if v in g]
        if len(sh) != 2: continue
        for v in sh:
            # In triangle (v, P_f, P_g) the weight on leg v-P_f is the cotangent of the angle at P_g, which is
            # opposite that leg (length a_vf). Corrected 2026-12-04 (issue #11170): this line used a_vg for the
            # leg v-P_f, i.e. the two leg weights were swapped, which made the q-barycentre mesh look negative at q = 2.
            a_fg, a_vf, a_vg = d[(f, g)], d[(v, f)], d[(v, g)]
            for key, opp, o1, o2 in [(('P', f, g), a_fg, a_vf, a_vg), (('v', v, f), a_vf, a_fg, a_vg), (('v', v, g), a_vg, a_fg, a_vf)]:
                W[key] = W.get(key, 0) + cotan(opp, o1, o2)/2
    neg = {str(k): mp.nstr(w, 8) for k, w in W.items() if w <= 0}
    return min(W.values()), len(W), neg
for qv in ['1', '1.1', '2', '4']:
    for cen in ['centroid', 'q-barycentre']:
        m, n, neg = run(qv, cen)
        print(f'q={qv:4} {cen:13} edges={n}  min weight={mp.nstr(m, 10)}  nonpositive={neg if neg else "none"}')
