"""F12f: guess minimal q-holonomic recursions in k (z = q^k) over GF(P) and read Newton polygons.

sum_{j=0}^{r} a_j(z) y_{k+j} = 0, a_j in GF(P)[z] of degree <= D.  Exact modular linear algebra;
a recursion is accepted only if it holds on >= 10 held-out colours beyond the fitting rows
(the system is over-determined by >= 10 rows) and its nullity is 1.
Pre-registration: f12f_stokes_preregistration.md (H7).
"""
import json
import sys
from fractions import Fraction


def nullspace_modp(rows, ncols, P):
    M = [r[:] for r in rows]
    piv, r = [], 0
    for c in range(ncols):
        p = next((i for i in range(r, len(M)) if M[i][c] % P), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        inv = pow(M[r][c], P - 2, P)
        M[r] = [x * inv % P for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c]:
                f = M[i][c]
                M[i] = [(x - f * y) % P for x, y in zip(M[i], M[r])]
        piv.append(c)
        r += 1
        if r == len(M):
            break
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for fc in free:
        v = [0] * ncols
        v[fc] = 1
        for i, pc in enumerate(piv):
            v[pc] = (-M[i][fc]) % P
        basis.append(v)
    return basis


def guess(seq, q, P, rmax=8, unknown_cap=None, extra=10):
    """Return (r, D, coeffs[j][d]) of the first (smallest r, then smallest D) recursion found."""
    K = len(seq)  # seq[i] = y_{i+1}
    for r in range(1, rmax + 1):
        Dmax = (K - r - extra) // (r + 1) - 1
        for D in range(0, Dmax + 1):
            n = (r + 1) * (D + 1)
            rows = []
            for i in range(K - r):
                z = pow(q, i + 1, P)
                zp = [pow(z, d, P) for d in range(D + 1)]
                rows.append([zp[d] * seq[i + j] % P for j in range(r + 1) for d in range(D + 1)])
            ns = nullspace_modp(rows, n, P)
            if ns:
                coeffs = [[ns[0][j * (D + 1) + d] for d in range(D + 1)] for j in range(r + 1)]
                return r, D, coeffs, len(ns), len(rows) - n
    return None


def newton(coeffs):
    """Slopes at z = inf (from degrees) and at z = 0 (from valuations) of sum a_j sigma^j."""
    pts_inf, pts_0 = [], []
    for j, a in enumerate(coeffs):
        nz = [d for d, c in enumerate(a) if c]
        if nz:
            pts_inf.append((j, max(nz)))
            pts_0.append((j, min(nz)))

    def hull(pts, upper):
        # upper hull for degrees (behaviour at infinity), lower hull for valuations (at 0)
        pts = sorted(pts)
        h = []
        for p in pts:
            while len(h) >= 2:
                (x1, y1), (x2, y2) = h[-2], h[-1]
                cr = (x2 - x1) * (p[1] - y1) - (y2 - y1) * (p[0] - x1)
                if (cr >= 0) if upper else (cr <= 0):
                    h.pop()
                else:
                    break
            h.append(p)
        return [(Fraction(b[1] - a[1], b[0] - a[0]), b[0] - a[0]) for a, b in zip(h, h[1:])]
    return hull(pts_inf, True), hull(pts_0, False)


if __name__ == "__main__":
    path = sys.argv[1]
    T = json.load(open(path))
    q, P = T["q"], T["P"]
    seqs = dict(T["J"])
    inv4 = pow(4, P - 2, P)
    L = min(len(v) for v in seqs.values())
    seqs["p"] = [sum(seqs[c][i] for c in "abcd") * inv4 % P for i in range(L)]
    seqs["n"] = [sum(seqs[c][i] for c in "bdef") * inv4 % P for i in range(L)]
    names = sys.argv[2:] or sorted(seqs)
    for nm in names:
        g = guess(seqs[nm][:L], q, P)
        if g is None:
            print(f"{nm}: no recursion with order <= 8 within K = {L}")
            continue
        r, D, co, nullity, slack = g
        inf, zero = newton(co)
        print(f"{nm}: order {r}, z-degree {D}, nullity {nullity}, held-out rows {slack}; "
              f"slopes at inf {[(str(s), m) for s, m in inf]}; slopes at 0 {[(str(s), m) for s, m in zero]}", flush=True)
