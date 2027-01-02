#!/usr/bin/env python3
"""Lead D of docs/audits/2027-01-02-twisted-dirac-yang-mills-gap.md (qou-vwl3).

Response of the state to a U(1) connection on a finite closed cell complex:
W = (1/2) log det'(D^2 + m^2), D = d + d^dagger the twisted Hodge-Dirac operator
(curved-hodge-dirac-square), twisted coboundaries as in twisted-plaquette-curvature.
Exterior reading: the trace over all states of an exterior object is det D, so W = log|det D|.
All arithmetic in mpmath (no float).  No comparison with any measured number.

Complexes: 'S2' = boundary of a tetrahedron (4 v, 6 e, 4 f);
           'S3' = two tetrahedra glued along their boundary (cup and cap; + two 3-cells).
"""
import sys, itertools
import mpmath as mp

mp.mp.dps = 60

V = [0, 1, 2, 3]
E = [(a, b) for a, b in itertools.combinations(V, 2)]
Fc = [c for c in itertools.combinations(V, 3)]
eidx = {e: i for i, e in enumerate(E)}

def phase(u, a, b):
    """transport from b back to a along edge a-b: u[(a,b)] if a<b else conj."""
    return u[(a, b)] if a < b else mp.conj(u[(b, a)])

def edge_val(omega, u, a, b):
    """value of the edge cochain on the oriented edge a->b, based at a."""
    if a < b:
        return omega[eidx[(a, b)]]
    # stored as (b,a) based at b: reversed edge value based at a is -transport
    return -phase(u, a, b) * omega[eidx[(b, a)]]

def build(u, with_cells, base3=0, via=None):
    nV, nE, nF = len(V), len(E), len(Fc)
    d0 = mp.matrix(nE, nV)
    for i, (a, b) in enumerate(E):
        d0[i, b] += u[(a, b)]
        d0[i, a] += -1
    d1 = mp.matrix(nF, nE)
    for fi, (i, j, k) in enumerate(Fc):
        cyc = [(i, j), (j, k), (k, i)]
        T = mp.mpc(1)
        for (p, r) in cyc:
            # contribution T * edge_val(p->r)
            if p < r:
                d1[fi, eidx[(p, r)]] += T
            else:
                d1[fi, eidx[(r, p)]] += -T * phase(u, p, r)
            T = T * phase(u, p, r)
    mats = [d0, d1]
    dims = [nV, nE, nF]
    if with_cells:
        # 3-cells: +[0123] and -[0123]; boundary of [0123] = [123]-[023]+[013]-[012]
        bd = [((1, 2, 3), 1), ((0, 2, 3), -1), ((0, 1, 3), 1), ((0, 1, 2), -1)]
        d2 = mp.matrix(2, nF)
        for ci, s in enumerate([1, -1]):
            for (f, o) in bd:
                base = f[0]
                if base == base3:
                    t = mp.mpc(1)
                elif via is not None and via not in (base3, base):
                    # two-edge path base3 -> via -> base
                    t = phase(u, base3, via) * phase(u, via, base)
                else:
                    t = phase(u, base3, base)
                d2[ci, Fc.index(f)] += s * o * t
        mats.append(d2)
        dims.append(2)
    N = sum(dims)
    off = [sum(dims[:k]) for k in range(len(dims))]
    D = mp.matrix(N, N)
    for k, M in enumerate(mats):
        for r in range(M.rows):
            for c in range(M.cols):
                D[off[k + 1] + r, off[k] + c] += M[r, c]
                D[off[k] + c, off[k + 1] + r] += mp.conj(M[r, c])
    return D, mats

def eig_D2(D):
    D2 = D * D
    ev = mp.eighe(D2, eigvals_only=True)
    return sorted([mp.re(x) for x in ev])

def W(u, with_cells, m2=None, drop=0):
    D, _ = build(u, with_cells)
    ev = eig_D2(D)
    if m2 is not None:
        return mp.mpf(1) / 2 * mp.fsum(mp.log(x + m2) for x in ev)
    # drop the `drop` smallest eigenvalues (the zero modes and their continuations)
    return mp.mpf(1) / 2 * mp.fsum(mp.log(x) for x in ev[drop:])

def flux(u):
    out = []
    for (i, j, k) in Fc:
        H = phase(u, i, j) * phase(u, j, k) * phase(u, k, i)
        out.append(mp.arg(H))
    return out

def config(alpha):
    return {e: mp.exp(mp.mpc(0, 1) * alpha[n]) for n, e in enumerate(E)}

def main():
    # check curvature: d1 d0 at a non-flat connection equals (H-1) at the base vertex
    al = [mp.mpf(k) / 7 for k in range(1, 7)]
    u = config(al)
    D, mats = build(u, False)
    F = mats[1] * mats[0]
    fl = flux(u)
    for fi, (i, j, k) in enumerate(Fc):
        H = mp.exp(mp.mpc(0, 1) * fl[fi])
        err = abs(F[fi, i] - (H - 1)) + sum(abs(F[fi, c]) for c in V if c != i)
        assert err < mp.mpf(10) ** -40, ("curvature check", fi, err)
    print("check: d1 d0 = (H - 1) at the base vertex, all faces: OK")

    flat = config([0] * 6)
    for cells in (False, True):
        name = "S3 (cup+cap)" if cells else "S2 (tetrahedron boundary)"
        ev0 = eig_D2(build(flat, cells)[0])
        nz = sum(1 for x in ev0 if abs(x) < mp.mpf(10) ** -40)
        print(f"\n{name}: dim = {len(ev0)}, zero modes at flat connection = {nz}")
        # direction: phase on edge (0,1) only (fluxes on faces 012 and 013), and a second direction
        dirs = {"edge01": [1, 0, 0, 0, 0, 0], "edges01+23": [1, 0, 0, 0, 0, 1]}
        for dn, v in dirs.items():
            t = mp.mpf(10) ** -12
            ut = config([t * x for x in v])
            sumth2 = mp.fsum(x ** 2 for x in flux(ut)) / t ** 2
            # eigenvalues that vanish at flat: track count at t
            evt = eig_D2(build(ut, cells)[0])
            small = [x for x in evt if x < mp.mpf(10) ** -10]
            print(f"  direction {dn}: sum_f theta_f^2 / t^2 = {mp.nstr(sumth2, 12)}; "
                  f"eigenvalues below 1e-10 at t: {len(small)} "
                  f"({', '.join(mp.nstr(x / t**2, 8) for x in small)} in units of t^2)")
            # (i) drop the nz smallest modes
            w0 = W(flat, cells, drop=nz)
            wt = W(ut, cells, drop=nz)
            K_drop = (wt - w0) / (t ** 2) / sumth2
            # (ii) mass m^2 for several m
            Km = []
            for m2 in [mp.mpf(10) ** -2, mp.mpf(10) ** -4, mp.mpf(10) ** -6]:
                Km.append((m2, (W(ut, cells, m2=m2) - W(flat, cells, m2=m2)) / t ** 2 / sumth2))
            print(f"    K (zero modes dropped)     = {mp.nstr(K_drop, 15)}")
            for m2, k in Km:
                print(f"    K (mass m^2 = {mp.nstr(m2, 2)}) = {mp.nstr(k, 15)}")

if __name__ == "__main__":
    main()


def hessian(cells, drop=2):
    """Second-order kernel of W in the six edge phases, by polarization at step t."""
    t = mp.mpf(10) ** -12
    flat = config([0] * 6)
    w0 = W(flat, cells, drop=drop)
    def q(v):
        return (W(config([t * x for x in v]), cells, drop=drop) - w0) / t ** 2
    n = len(E)
    Hm = mp.matrix(n, n)
    diag = []
    for i in range(n):
        ei = [1 if k == i else 0 for k in range(n)]
        diag.append(q(ei))
    for i in range(n):
        Hm[i, i] = diag[i]
        for j in range(i + 1, n):
            eij = [1 if k in (i, j) else 0 for k in range(n)]
            Hm[i, j] = Hm[j, i] = (q(eij) - diag[i] - diag[j]) / 2
    return Hm


def incidence():
    """flux_f = sum_e B[f,e] alpha_e for small edge phases."""
    B = mp.matrix(len(Fc), len(E))
    for fi, (i, j, k) in enumerate(Fc):
        for (p, r) in [(i, j), (j, k), (k, i)]:
            if p < r:
                B[fi, eidx[(p, r)]] += 1
            else:
                B[fi, eidx[(r, p)]] -= 1
    return B


if __name__ == "__main__" and "--hessian" in sys.argv:
    B = incidence()
    BtB = B.T * B
    for cells in (False, True):
        Hm = hessian(cells)
        name = "S3 (cup+cap)" if cells else "S2"
        # best fit Hm = c * BtB (least squares over entries) and residual
        num = mp.fsum(Hm[i, j] * BtB[i, j] for i in range(6) for j in range(6))
        den = mp.fsum(BtB[i, j] ** 2 for i in range(6) for j in range(6))
        c = num / den
        res = mp.sqrt(mp.fsum((Hm[i, j] - c * BtB[i, j]) ** 2 for i in range(6) for j in range(6)))
        print(f"{name}: Hessian = c * B^T B with c = {mp.nstr(c, 15)}, residual = {mp.nstr(res, 5)}")
        print("  Hessian rows:", [[mp.nstr(Hm[i, j], 10) for j in range(6)] for i in range(6)])
        ev = mp.eighe(Hm, eigvals_only=True)
        print("  Hessian eigenvalues:", [mp.nstr(x, 12) for x in sorted(ev)])
        evB = mp.eighe(BtB, eigvals_only=True)
        print("  B^T B eigenvalues:", [mp.nstr(x, 12) for x in sorted(evB)])


# ---------------------------------------------------------------------------
# General 2-dimensional simplicial complexes (no 3-cells): locality and refinement survey.
# ---------------------------------------------------------------------------

def build_general(verts, edges, faces, u):
    """Twisted Hodge-Dirac operator on a 2-complex; edges (a,b) with a<b, faces (i,j,k) sorted."""
    ei = {e: n for n, e in enumerate(edges)}
    nV, nE, nF = len(verts), len(edges), len(faces)
    vi = {v: n for n, v in enumerate(verts)}
    def ph(a, b):
        return u[(a, b)] if a < b else mp.conj(u[(b, a)])
    d0 = mp.matrix(nE, nV)
    for n, (a, b) in enumerate(edges):
        d0[n, vi[b]] += u[(a, b)]
        d0[n, vi[a]] += -1
    d1 = mp.matrix(nF, nE)
    for fn, (i, j, k) in enumerate(faces):
        T = mp.mpc(1)
        for (p, r) in [(i, j), (j, k), (k, i)]:
            if p < r:
                d1[fn, ei[(p, r)]] += T
            else:
                d1[fn, ei[(r, p)]] += -T * ph(p, r)
            T = T * ph(p, r)
    N = nV + nE + nF
    D = mp.matrix(N, N)
    for (M, o_in, o_out) in [(d0, 0, nV), (d1, nV, nV + nE)]:
        for r in range(M.rows):
            for c in range(M.cols):
                D[o_out + r, o_in + c] += M[r, c]
                D[o_in + c, o_out + r] += mp.conj(M[r, c])
    return D


def fluxes(edges, faces, alpha):
    ei = {e: n for n, e in enumerate(edges)}
    out = []
    for (i, j, k) in faces:
        s = 0
        for (p, r) in [(i, j), (j, k), (k, i)]:
            s += alpha[ei[(p, r)]] if p < r else -alpha[ei[(r, p)]]
        out.append(s)
    return out


def complex_pillow():
    # two triangles glued along their boundary: a sphere with 3 vertices, 3 edges, 2 faces
    # faces must be distinct as cells; encode the second face by a fourth label glued? Use a
    # subdivided pillow instead: the boundary of a triangular bipyramid (5 v, 9 e, 6 f).
    V = [0, 1, 2, 3, 4]
    F = [(0, 1, 3), (1, 2, 3), (0, 2, 3), (0, 1, 4), (1, 2, 4), (0, 2, 4)]
    return V, F


def complex_tetra():
    return [0, 1, 2, 3], [(0, 1, 2), (0, 1, 3), (0, 2, 3), (1, 2, 3)]


def complex_octahedron():
    # vertices 0,1 poles; 2,3,4,5 equator
    eq = [2, 3, 4, 5]
    F = []
    for k in range(4):
        a, b = eq[k], eq[(k + 1) % 4]
        F.append(tuple(sorted((0, a, b))))
        F.append(tuple(sorted((1, a, b))))
    return [0, 1, 2, 3, 4, 5], F


def complex_tetra_subdivided():
    # midpoint subdivision of each face of the tetrahedron: 4 + 6 = 10 vertices, 16 faces
    base = [(0, 1, 2), (0, 1, 3), (0, 2, 3), (1, 2, 3)]
    mid = {}
    nxt = 4
    for a, b in itertools.combinations(range(4), 2):
        mid[(a, b)] = nxt
        nxt += 1
    def m(a, b):
        return mid[(min(a, b), max(a, b))]
    F = []
    for (i, j, k) in base:
        mij, mjk, mik = m(i, j), m(j, k), m(i, k)
        for f in [(i, mij, mik), (j, mij, mjk), (k, mik, mjk), (mij, mjk, mik)]:
            F.append(tuple(sorted(f)))
    return list(range(nxt)), F


def edges_of(F):
    E = set()
    for (i, j, k) in F:
        E |= {(i, j), (j, k), (i, k)}
    return sorted(E)


def survey(name, V, F, ndirs=4):
    E = edges_of(F)
    t = mp.mpf(10) ** -10
    def W_of(alpha, drop):
        u = {e: mp.exp(mp.mpc(0, 1) * alpha[n]) for n, e in enumerate(E)}
        D = build_general(V, E, F, u)
        ev = sorted(mp.re(x) for x in mp.eighe(D * D, eigvals_only=True))
        return ev, mp.mpf(1) / 2 * mp.fsum(mp.log(x) for x in ev[drop:])
    ev0, _ = W_of([0] * len(E), 0)
    # zero modes: threshold well above the working precision; chi = 2 forces at least two
    nz = sum(1 for x in ev0 if abs(x) < mp.mpf(10) ** -15)
    _, w0 = W_of([0] * len(E), nz)
    chi = len(V) - len(E) + len(F)
    print(f"\n{name}: V={len(V)} E={len(E)} F={len(F)} chi={chi}; zero modes at flat = {nz}")
    Ks = []
    for dn in range(ndirs):
        # deterministic, non-symmetric directions
        v = [mp.mpf((7 * (n + 1) * (dn + 2)) % 11 - 5) / 5 for n in range(len(E))]
        th = fluxes(E, F, v)
        s2 = mp.fsum(x ** 2 for x in th)
        if s2 == 0:
            continue
        evt, wt = W_of([t * x for x in v], nz)
        lifted = [x for x in evt[:nz]]
        K = (wt - w0) / t ** 2 / s2
        Ks.append(K)
        print(f"  direction {dn}: sum theta^2 = {mp.nstr(s2, 8)}, K = {mp.nstr(K, 15)}, "
              f"largest of the {nz} lowest eigenvalues / t^2 = {mp.nstr(max(abs(x) for x in lifted) / t**2, 5)}")
    if Ks:
        spread = max(Ks) - min(Ks)
        print(f"  K spread over directions = {mp.nstr(spread, 5)}  ({'local' if spread < mp.mpf(10)**-15 else 'NOT local'})")


if __name__ == "__main__" and "--survey" in sys.argv:
    mp.mp.dps = 40
    for nm, fn in [("tetrahedron boundary", complex_tetra), ("bipyramid", complex_pillow),
                   ("octahedron", complex_octahedron), ("tetrahedron, faces subdivided", complex_tetra_subdivided)]:
        Vv, Ff = fn()
        survey(nm, Vv, Ff)


def subdivide(V, F):
    """Midpoint subdivision of a triangulated surface: each triangle into four."""
    nxt = max(V) + 1
    mid = {}
    def m(a, b):
        nonlocal nxt
        key = (min(a, b), max(a, b))
        if key not in mid:
            mid[key] = nxt
            nxt += 1
        return mid[key]
    F2 = []
    for (i, j, k) in F:
        mij, mjk, mik = m(i, j), m(j, k), m(i, k)
        for f in [(i, mij, mik), (j, mij, mjk), (k, mik, mjk), (mij, mjk, mik)]:
            F2.append(tuple(sorted(f)))
    return list(range(nxt)), F2


if __name__ == "__main__" and "--refine" in sys.argv:
    mp.mp.dps = 40
    V, F = complex_tetra()
    for level in range(3):
        if level > 0:
            V, F = subdivide(V, F)
        survey(f"tetrahedron, subdivision level {level}", V, F)


# ---------------------------------------------------------------------------
# Section 13: smooth flux densities and the F Laplacian^-1 F form.
# ---------------------------------------------------------------------------

def sphere_positions(levels):
    """Subdivided tetrahedron on the unit sphere: vertices, faces, positions (mpf triples)."""
    base = {0: (1, 1, 1), 1: (1, -1, -1), 2: (-1, 1, -1), 3: (-1, -1, 1)}
    pos = {k: [mp.mpf(c) for c in v] for k, v in base.items()}
    def nrm(p):
        r = mp.sqrt(mp.fsum(c ** 2 for c in p))
        return [c / r for c in p]
    pos = {k: nrm(v) for k, v in pos.items()}
    V, F = complex_tetra()
    for _ in range(levels):
        nxt = max(V) + 1
        mid = {}
        F2 = []
        def m(a, b):
            nonlocal nxt
            key = (min(a, b), max(a, b))
            if key not in mid:
                mid[key] = nxt
                pos[nxt] = nrm([(pos[a][c] + pos[b][c]) / 2 for c in range(3)])
                nxt += 1
            return mid[key]
        for (i, j, k) in F:
            mij, mjk, mik = m(i, j), m(j, k), m(i, k)
            for f in [(i, mij, mik), (j, mij, mjk), (k, mik, mjk), (mij, mjk, mik)]:
                F2.append(tuple(sorted(f)))
        V, F = list(range(nxt)), F2
    return V, F, pos


def smooth_test(levels, patterns):
    V, F, pos = sphere_positions(levels)
    E = edges_of(F)
    ei = {e: n for n, e in enumerate(E)}
    nE, nF = len(E), len(F)
    B = mp.matrix(nF, nE)
    for fn, (i, j, k) in enumerate(F):
        for (p, r) in [(i, j), (j, k), (k, i)]:
            if p < r:
                B[fn, ei[(p, r)]] += 1
            else:
                B[fn, ei[(r, p)]] -= 1
    LF = B * B.T
    def area_centroid(f):
        a, b, c = (pos[v] for v in f)
        u = [b[x] - a[x] for x in range(3)]
        w = [c[x] - a[x] for x in range(3)]
        cr = [u[1] * w[2] - u[2] * w[1], u[2] * w[0] - u[0] * w[2], u[0] * w[1] - u[1] * w[0]]
        ar = mp.sqrt(mp.fsum(x ** 2 for x in cr)) / 2
        cen = [(a[x] + b[x] + c[x]) / 3 for x in range(3)]
        r = mp.sqrt(mp.fsum(x ** 2 for x in cen))
        # orientation of the stored triple against the outward normal
        sgn = 1 if mp.fsum(cr[x] * cen[x] for x in range(3)) > 0 else -1
        return ar, [x / r for x in cen], sgn
    geo = [area_centroid(f) for f in F]
    sg = [g[2] for g in geo]
    # kernel of L_F is the orientation vector; regularise with it
    reg = LF + mp.matrix([[mp.mpf(sg[i] * sg[j]) / nF for j in range(nF)] for i in range(nF)])
    t = mp.mpf(10) ** -10
    def W_of(alpha):
        u = {e: mp.exp(mp.mpc(0, 1) * alpha[n]) for n, e in enumerate(E)}
        D = build_general(V, E, F, u)
        ev = sorted(mp.re(x) for x in mp.eighe(D * D, eigvals_only=True))
        return mp.mpf(1) / 2 * mp.fsum(mp.log(x) for x in ev[2:])
    w0 = W_of([0] * nE)
    out = []
    for name, p in patterns:
        phi = [p(c) * a for (a, c, _) in geo]
        mean = mp.fsum(phi) / nF
        phi = [x - mean for x in phi]          # physical flux with total 0
        th = [sg[f] * phi[f] for f in range(nF)]  # in the stored orientation
        x = mp.lu_solve(reg, mp.matrix(th))
        alpha = B.T * x
        alpha = [alpha[n] for n in range(nE)]
        s2 = mp.fsum(y ** 2 for y in th)
        dinv = mp.fsum(alpha[n] ** 2 for n in range(nE))
        # check that B alpha reproduces theta
        back = B * mp.matrix(alpha)
        err = max(abs(back[f] - th[f]) for f in range(nF))
        dW = (W_of([t * y for y in alpha]) - w0) / t ** 2
        out.append((name, dW / s2, dW / dinv, err))
    return len(V), len(E), nF, out


if __name__ == "__main__" and "--smooth" in sys.argv:
    mp.mp.dps = 40
    pats = [("p1 = z", lambda c: c[2]), ("p2 = x y", lambda c: c[0] * c[1])]
    for lev in range(3):
        nV, nE, nF, res = smooth_test(lev, pats)
        print(f"level {lev} (V={nV}, E={nE}, F={nF}):")
        for name, r_loc, r_nonloc, err in res:
            print(f"  {name}: dW/sum(theta^2) = {mp.nstr(r_loc, 12)}; dW/theta^T L_F^+ theta = {mp.nstr(r_nonloc, 12)}; |B alpha - theta| = {mp.nstr(err, 3)}")


if __name__ == "__main__" and "--paths" in sys.argv:
    # 3-cell transport choices on cup + cap: base vertex of the 3-cells, and a two-edge path
    mp.mp.dps = 40
    tt = mp.mpf(10) ** -12
    flat = config([0] * 6)
    def hess(base3, via):
        def Wc(u):
            D, _ = build(u, True, base3=base3, via=via)
            ev = eig_D2(D)
            return mp.mpf(1) / 2 * mp.fsum(mp.log(x) for x in ev[2:])
        w0 = Wc(flat)
        def q(v):
            return (Wc(config([tt * x for x in v])) - w0) / tt ** 2
        n = 6
        diag = [q([1 if k == i else 0 for k in range(n)]) for i in range(n)]
        Hm = mp.matrix(n, n)
        for i in range(n):
            Hm[i, i] = diag[i]
            for j in range(i + 1, n):
                Hm[i, j] = Hm[j, i] = (q([1 if k in (i, j) else 0 for k in range(n)]) - diag[i] - diag[j]) / 2
        return sorted(mp.eighe(Hm, eigvals_only=True))
    for base3 in range(4):
        ev = hess(base3, None)
        print(f"base vertex {base3}, direct edges: nonzero Hessian eigenvalues", [mp.nstr(x, 10) for x in ev if abs(x) > mp.mpf(10) ** -15])
    ev = hess(0, 1)
    print("base vertex 0, two-edge paths via vertex 1:", [mp.nstr(x, 10) for x in ev if abs(x) > mp.mpf(10) ** -15])


# ---------------------------------------------------------------------------
# Section 16: flat twists by harmonic 1-cochains on the 3 x 3 torus (method test).
# ---------------------------------------------------------------------------

def torus3(n=3, m=3):
    idx = lambda i, j: (i % n) * m + (j % m)
    F = []
    hor, ver, dia = set(), set(), set()
    for i in range(n):
        for j in range(m):
            a, b, c, d = idx(i, j), idx(i + 1, j), idx(i + 1, j + 1), idx(i, j + 1)
            F.append(tuple(sorted((a, b, c))))
            F.append(tuple(sorted((a, d, c))))
            hor.add((a, b)); ver.add((a, d)); dia.add((a, c))
    return list(range(n * m)), F, hor, ver, dia


if __name__ == "__main__" and "--torus-flat" in sys.argv:
    mp.mp.dps = 40
    nn, mm = [int(x) for x in (sys.argv[sys.argv.index("--torus-flat")+1:] + ["3", "3"])[:2]]
    V, F, hor, ver, dia = torus3(nn, mm)
    E = edges_of(F)
    # harmonic 1-cochains: winding 1 along the first (second) cycle, oriented from (i,j) forward
    def cochain(kind):
        al = []
        for (a, b) in E:
            val = 0
            for (p, r) in [(a, b), (b, a)]:
                sgn = 1 if (p, r) == (a, b) else -1
                if kind == "A" and ((p, r) in hor or (p, r) in dia):
                    val = sgn
                if kind == "B" and ((p, r) in ver or (p, r) in dia):
                    val = sgn
            al.append(mp.mpf(val))
        return al
    A, Bc = cochain("A"), cochain("B")
    print("fluxes of A, B (should vanish):", max(abs(x) for x in fluxes(E, F, A)), max(abs(x) for x in fluxes(E, F, Bc)))
    def spectrum(alpha):
        u = {e: mp.exp(mp.mpc(0, 1) * alpha[n]) for n, e in enumerate(E)}
        D = build_general(V, E, F, u)
        return sorted(mp.re(x) for x in mp.eighe(D * D, eigvals_only=True))
    ev0 = spectrum([0] * len(E))
    nz = sum(1 for x in ev0 if abs(x) < mp.mpf(10) ** -15)
    print(f"torus: V={len(V)} E={len(E)} F={len(F)}; zero modes at the trivial connection = {nz}")
    t = mp.mpf(10) ** -8
    w0 = mp.fsum(mp.log(x) for x in ev0[nz:]) / 2
    res = {}
    for name, (a, b) in {"A": (1, 0), "B": (0, 1), "A+B": (1, 1), "A-B": (1, -1)}.items():
        al = [t * (a * A[n] + b * Bc[n]) for n in range(len(E))]
        ev = spectrum(al)
        lifted = [x / t ** 2 for x in ev[:nz]]
        w = mp.fsum(mp.log(x) for x in ev[nz:]) / 2
        res[name] = ((w - w0) / t ** 2, lifted)
        norm2 = mp.fsum(((a * A[n] + b * Bc[n]) ** 2) for n in range(len(E)))
        print(f"    l2 norm^2 of cochain = {mp.nstr(norm2, 12)}; (W'-W0)/(t^2 norm^2) = {mp.nstr((w - w0)/t**2/norm2, 12)}")
        print(f"  {name}: lifted eigenvalues / t^2 = {[mp.nstr(x, 10) for x in lifted]}; (W' - W0)/t^2 = {mp.nstr((w - w0)/t**2, 12)}")
