"""Twisted Hodge-Dirac operator under the 2-3 move (mpmath, no float).

Corners 0,1,2 (shared triangle, W) and 3,4 (tips, V).
  two tetrahedra   {0123},{0124}:        9 edges, 7 faces, 2 cells
  three tetrahedra {0134},{0234},{1234}: 10 edges (adds 34), 9 faces, 3 cells
Transport rule (stated, the book fixes a base only for faces): every cell is based at its smallest
corner; a face of a cell is transported from the cell base to the face base along the direct edge,
which exists inside a simplex. Faces follow twisted-plaquette-curvature.
Report: W = 1/2 log det' D^2 (zero modes dropped below 1e-20) and tr D^4.
"""
import itertools
import sys
import mpmath as mp

mp.mp.dps = 40


def ph(u, a, b):
    return u[(a, b)] if a < b else mp.conj(u[(b, a)])


def build(verts, edges, faces, cells, u):
    ei = {e: n for n, e in enumerate(edges)}
    fi = {f: n for n, f in enumerate(faces)}
    vi = {v: n for n, v in enumerate(verts)}
    d0 = mp.matrix(len(edges), len(verts))
    for n, (a, b) in enumerate(edges):
        d0[n, vi[b]] += u[(a, b)]
        d0[n, vi[a]] += -1
    d1 = mp.matrix(len(faces), len(edges))
    for n, (i, j, k) in enumerate(faces):
        T = mp.mpc(1)
        for (p, r) in [(i, j), (j, k), (k, i)]:
            if p < r:
                d1[n, ei[(p, r)]] += T
            else:
                d1[n, ei[(r, p)]] += -T * ph(u, p, r)
            T = T * ph(u, p, r)
    mats = [d0, d1]
    dims = [len(verts), len(edges), len(faces)]
    if cells:
        d2 = mp.matrix(len(cells), len(faces))
        for n, c in enumerate(cells):
            base = c[0]
            for k in range(4):
                f = tuple(x for m, x in enumerate(c) if m != k)
                t = mp.mpc(1) if f[0] == base else ph(u, base, f[0])
                d2[n, fi[f]] += (-1) ** k * t
        mats.append(d2)
        dims.append(len(cells))
    N = sum(dims)
    off = [sum(dims[:k]) for k in range(len(dims))]
    D = mp.matrix(N, N)
    for k, M in enumerate(mats):
        for r in range(M.rows):
            for c in range(M.cols):
                D[off[k + 1] + r, off[k] + c] += M[r, c]
                D[off[k] + c, off[k + 1] + r] += mp.conj(M[r, c])
    return D


def invariants(D):
    D2 = D * D
    ev = [mp.re(x) for x in mp.eighe(D2, eigvals_only=True)]
    nz = [x for x in ev if abs(x) > mp.mpf(10) ** -20]
    tr4 = mp.re(sum((D2 * D2)[i, i] for i in range(D2.rows)))
    return mp.fsum(mp.log(x) for x in nz) / 2, tr4, len(ev) - len(nz)


def faces_of(cells):
    return sorted({f for c in cells for f in itertools.combinations(c, 3)})


def edges_of(faces):
    return sorted({e for f in faces for e in itertools.combinations(f, 2)})


def face_turn(u, f):
    i, j, k = f
    return ph(u, i, j) * ph(u, j, k) * ph(u, k, i)


two = [(0, 1, 2, 3), (0, 1, 2, 4)]
three = [(0, 1, 3, 4), (0, 2, 3, 4), (1, 2, 3, 4)]
V = list(range(5))


def case(alpha, theta, label):
    u = {e: mp.exp(mp.mpc(0, 1) * a) for e, a in alpha.items()}
    u[(3, 4)] = mp.exp(mp.mpc(0, 1) * theta)
    out = {}
    for name, cells in (("two", two), ("three", three)):
        F = faces_of(cells); E = edges_of(F)
        for withc in (False, True):
            out[(name, withc)] = invariants(build(V, E, F, cells if withc else [], u))
    # turn around the new edge 34: faces 034, 134, 234 seen from edge 34 (abelian: product of oriented turns)
    turns = [face_turn(u, f) for f in [(0, 3, 4), (1, 3, 4), (2, 3, 4)]]
    return out, turns


if __name__ == "__main__":
    edges9 = edges_of(faces_of(two))
    # flat background: all phases from a vertex potential -> every face turn 1
    import random
    rng = random.Random(7)
    pots = {v: mp.mpf(rng.randint(-50, 50)) / 37 for v in V}
    flat = {(a, b): pots[b] - pots[a] for (a, b) in edges9}
    generic = {e: mp.mpf(rng.randint(-50, 50)) / 29 for e in edges9}
    for bname, alpha in (("flat (pure gauge) on the 9 edges", flat), ("generic phases on the 9 edges", generic)):
        print("==", bname)
        for theta in (pots[4] - pots[3], mp.mpf(0), mp.mpf(1) / 3, mp.mpf(11) / 10):
            out, turns = case(alpha, theta, bname)
            w2, t2, z2 = out[("two", True)]; w3, t3, z3 = out[("three", True)]
            w2b, t2b, _ = out[("two", False)]; w3b, t3b, _ = out[("three", False)]
            print(f" theta={mp.nstr(theta,8)}: cells: W2={mp.nstr(w2,15)} W3={mp.nstr(w3,15)} dW={mp.nstr(w3-w2,15)} "
                  f"tr4: {mp.nstr(t2,12)} -> {mp.nstr(t3,12)} (zero modes {z2},{z3}); "
                  f"no cells: dW={mp.nstr(w3b-w2b,15)} dtr4={mp.nstr(t3b-t2b,12)}; "
                  f"turns at 34: {[mp.nstr(mp.arg(t),8) for t in turns]}")


def torsion_log(verts, edges, faces, cells, u):
    """1/2 sum_k (-1)^(k+1) k log det' Delta_k  (Ray-Singer combination), Delta_k the degree-k block of D^2."""
    D = build(verts, edges, faces, cells, u)
    dims = [len(verts), len(edges), len(faces)] + ([len(cells)] if cells else [])
    D2 = D * D
    off = 0; tot = mp.mpf(0)
    for k, n in enumerate(dims):
        blk = mp.matrix(n, n)
        for r in range(n):
            for c in range(n):
                blk[r, c] = D2[off + r, off + c]
        ev = [mp.re(x) for x in mp.eighe(blk, eigvals_only=True)]
        tot += (-1) ** (k + 1) * k * mp.fsum(mp.log(x) for x in ev if abs(x) > mp.mpf(10) ** -20)
        off += n
    return tot / 2


if __name__ == "__main__" and "--torsion" in sys.argv:
    import random
    rng = random.Random(7)
    pots = {v: mp.mpf(rng.randint(-50, 50)) / 37 for v in V}
    edges9 = edges_of(faces_of(two))
    for label, thetas in (("flat, pure gauge", [pots[4] - pots[3]]), ("flat 9 edges, turn phi at 34", [mp.mpf(0), mp.mpf(1) / 3])):
        for th in thetas:
            u = {(a, b): mp.exp(mp.mpc(0, 1) * (pots[b] - pots[a])) for (a, b) in edges9}
            u[(3, 4)] = mp.exp(mp.mpc(0, 1) * th)
            t2 = torsion_log(V, edges_of(faces_of(two)), faces_of(two), two, u)
            t3 = torsion_log(V, edges_of(faces_of(three)), faces_of(three), three, u)
            print(f"{label}, theta={mp.nstr(th,8)}: torsion-type combination two={mp.nstr(t2,15)} three={mp.nstr(t3,15)} diff={mp.nstr(t3-t2,15)}")
