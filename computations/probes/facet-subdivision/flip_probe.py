"""Exploratory (not preregistered): sqrt(3)-style flip of the hinge edge after refining both facets that share it.
Two q-facets of the chiral q-tetrahedron sharing hinge v1v2 (conductance 1), unfolded flat across the hinge.
Each facet carries kappa * cotangent weights (kappa = 2 sqrt(s)). mpmath 60 dps."""
import mpmath as mp, itertools
dot = lambda u, v: u[0]*v[0]+u[1]*v[1]; cr = lambda u, v: u[0]*v[1]-u[1]*v[0]
cot = lambda o, u, v: dot(u-o, v-o)/cr(u-o, v-o)
def apex(cotL, cotR, up):  # triangle on base (0,0)-(1,0) with cot at left/right base vertex
    h = 1/(cotL+cotR); return mp.matrix([cotL*h, h if up else -h])
def lap(nodes, edges):
    n = len(nodes); L = mp.zeros(n, n)
    for (i, j), w in edges.items():
        L[i, j] -= w; L[j, i] -= w; L[i, i] += w; L[j, j] += w
    return L
def tri_weights(tris, pts, kap):  # tris: list of (i,j,k,kappa)
    E = {}
    for (i, j, k, kp) in tris:
        for (u, v, o) in [(i, j, k), (j, k, i), (k, i, j)]:
            key = tuple(sorted((u, v))); E[key] = E.get(key, 0) + kp/2*cot(pts[o], pts[u], pts[v]) * (1 if cr(pts[u]-pts[o], pts[v]-pts[o]) > 0 else 1)
    return E
def energy_kron(pts, tris, keep, data):
    E = tri_weights(tris, pts, None); L = lap(pts, E); n = len(pts)
    free = [i for i in range(n) if i not in keep]
    phi = [mp.mpf(0)]*n
    for i, v in zip(keep, data): phi[i] = mp.mpf(v)
    if free:
        A = mp.matrix([[L[i, j] for j in free] for i in free]); bvec = mp.matrix([-sum(L[i, k]*phi[k] for k in keep) for i in free])
        sol = mp.lu_solve(A, bvec)
        for i, v in zip(free, sol): phi[i] = v
    en = sum(w*(phi[i]-phi[j])**2 for (i, j), w in E.items())
    return en, E
def orient(tris, pts):  # make every triangle counter-clockwise
    out = []
    for (i, j, k, kp) in tris:
        out.append((i, j, k, kp) if cr(pts[j]-pts[i], pts[k]-pts[i]) > 0 else (i, k, j, kp))
    return out
with mp.workdps(max(60, mp.mp.dps)):
    for qv in ['1', '1.1', '2']:
        q = mp.mpf(qv); s = q + 1 + 1/q; kap = 2*mp.sqrt(s); r = mp.sqrt(s)
        v1, v2 = mp.matrix([0, 0]), mp.matrix([1, 0])
        # F1=[v0,v1,v2]: c12=1 (opp v0), c20=q (opp v1), c01=1/q (opp v2) -> cot at v1 = q/r, cot at v2 = (1/q)/r
        v0 = apex(q/r, (1/q)/r, True)
        # F2=[v3,v1,v2]: c12=1, c23=1/q (opp v1), c31=q (opp v2) -> cot at v1 = (1/q)/r, cot at v2 = q/r
        v3 = apex((1/q)/r, q/r, False)
        pts = [v0, v1, v2, v3]
        coarse = orient([(0, 1, 2, kap), (3, 1, 2, kap)], pts)
        for cname, wts in [('centroid', lambda x, y, z: (1, 1, 1)), ('q-barycentre', None)]:
            if wts is None:   # weights ∝ 1/(opposite side conductance), per facet
                P1 = (1*v0 + (1/q)*v1 + q*v2)/(1+q+1/q)       # F1: opp v0 is 1, opp v1 is q, opp v2 is 1/q
                P2 = (1*v3 + q*v1 + (1/q)*v2)/(1+q+1/q)        # F2: opp v3 is 1, opp v1 is 1/q, opp v2 is q
            else:
                P1 = (v0+v1+v2)/3; P2 = (v3+v1+v2)/3
            P = pts + [P1, P2]
            ref = orient([(4, 0, 1, kap), (4, 1, 2, kap), (4, 2, 0, kap), (5, 3, 1, kap), (5, 1, 2, kap), (5, 2, 3, kap)], P)
            flip = orient([(4, 0, 1, kap), (4, 2, 0, kap), (5, 3, 1, kap), (5, 2, 3, kap), (4, 1, 5, kap), (4, 5, 2, kap)], P)
            print(f'=== q={qv} centre={cname}')
            for tag, tris in [('refined', ref), ('refined+flip', flip)]:
                Ew = tri_weights(tris, P, None)
                neg = {k: mp.nstr(w, 8) for k, w in Ew.items() if w < 0}
                print(f'  {tag}: negative weights {neg}')
            for data in [(0, 1, 0, 0), (1, 0, 0, 0), (2, -1, 3, 1)]:
                e0, _ = energy_kron(pts, coarse, [0, 1, 2, 3], data)
                e1, _ = energy_kron(P, ref, [0, 1, 2, 3], data)
                e2, _ = energy_kron(P, flip, [0, 1, 2, 3], data)
                print(f'  data {data}: coarse {mp.nstr(e0, 12)}  refined {mp.nstr(e1, 12)}  flipped {mp.nstr(e2, 12)}  drop {mp.nstr(e1-e2, 8)}')
            # globally affine data on the flat rhombus: flip should not change energy
            g = mp.matrix([mp.mpf('0.3'), mp.mpf('-1.7')]); data = [dot(g, p) for p in pts]
            e1, _ = energy_kron(P, ref, [0, 1, 2, 3], data); e2, _ = energy_kron(P, flip, [0, 1, 2, 3], data)
            print(f'  global affine: refined {mp.nstr(e1, 15)} flipped {mp.nstr(e2, 15)} diff {mp.nstr(e1-e2, 5)}')
