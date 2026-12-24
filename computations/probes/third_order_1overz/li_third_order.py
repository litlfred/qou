#!/usr/bin/env python3
"""Third-order 1/Z energy for 1s^2 nl (one valence electron over a closed 1s^2 core).

Preregistration: PREREGISTRATION.md beside this file (committed before this
script). Model: Z = 1 hydrogenic H0, V = sum 1/r_ij, Rayleigh-Schrodinger
perturbation theory on the determinant |1s a, 1s b, nl0 a>. No measured value
enters the model.

The first-order function psi1 has singles t_i^a = f_ai/(e_i - e_a) and doubles
t_ij^ab = <ab||ij>/(e_i + e_j - e_a - e_b), where f_pq = sum_k <pk||qk> is the
mean field of the occupied spin-orbitals (H0 is bare, so f_ai is not zero).
With V - E1 = F_N + W_N on the single and double excitations,

  E3 = <psi1|F_N + W_N|psi1>
     = sum t_i^a f_ab t_i^b - sum t_i^a f_ji t_j^a + sum t_i^a <aj||ib> t_j^b
     + 2 [ sum t_i^a f_kc t_ik^ac + 1/2 sum t_i^a <ak||cd> t_ik^cd - 1/2 sum t_i^a <kl||ic> t_kl^ac ]
     + 1/2 sum t_ij^ab f_bc t_ij^ac - 1/2 sum t_ij^ab f_kj t_ik^ab
     + 1/8 sum t_ij^ab <ab||cd> t_ij^cd + 1/8 sum t_ij^ab <kl||ij> t_kl^ab
     - sum t_ij^ab <kb||jc> t_ik^ac,

with unrestricted sums over spin-orbitals. Spin-orbitals are (l, m, spin,
radial); the sums over l, m and spin are done here as explicit loops of
angular weights (Slater c^k coefficients), and each distinct radial contraction
is evaluated once. Radial integrals over the monomials r^(l+1+p) e^(-z r) are
exact rationals; all radial algebra is in arb ball arithmetic (python-flint).
No float64 anywhere. The script is checked against brute_third_order.py (plain
Slater-Condon determinants) on small bases before it is used.

Usage: python3 li_third_order.py --val 2s|2p|3s|he --N 4 --L 2 --rates 1,1/2,2 [--core 1s2|ne]
(--core ne: closed 1s^2 2s^2 2p^6 core, the sodium sequence; --val he means core only.)
"""
import sys, time
from collections import defaultdict
from fractions import Fraction as Fr
from functools import lru_cache

import flint
import mpmath as mpm
from flint import arb, arb_mat, arb_poly

sys.path.insert(0, __import__("os").path.dirname(__file__))
from he_third_order import K, Channel  # noqa: E402

sys.path.insert(0, __import__("os").path.join(__import__("os").path.dirname(__file__),
                                               "..", "one_valence_second_order"))
from one_valence_second_order import ck as ck_mp  # noqa: E402

flint.ctx.prec = 400
mpm.mp.dps = 110
LOG = lambda *a: print(*a, file=sys.stderr, flush=True)  # noqa: E731
ZERO = arb(0)


def to_arb(x):
    return arb(mpm.nstr(x, 115, strip_zeros=False))


@lru_cache(None)
def ck(k, l, m, lp, mp_):
    v = ck_mp(k, l, m, lp, mp_)
    return None if v == 0 else to_arb(v)


@lru_cache(None)
def Ka(k, P1, Z1, P2, Z2):
    return arb(K(k, P1, Z1, P2, Z2))


class Basis:
    def __init__(self, N, L, rates):
        self.N, self.L, self.rates = N, L, rates
        self.ch = [Channel(l, N, rates) for l in range(L + 1)]
        self.f = [c.f for c in self.ch]
        self.M = [c.M for c in self.ch]
        self.C = [arb_mat([[to_arb(c.C[i, j]) for j in range(c.M)] for i in range(c.M)]) for c in self.ch]
        self.e = [[to_arb(x) for x in c.e] for c in self.ch]
        self.e_mp = [list(c.e) for c in self.ch]

    def find(self, l, energy):
        for r, x in enumerate(self.e_mp[l]):
            if abs(x - energy) < mpm.mpf(10) ** -60:
                return r
        raise SystemExit(f"exact orbital l={l} e={energy} is not in the span")


def ang(k, P, Q, R, S):
    """Angular-spin factor of <PQ|RS> for multipole k; labels (l, m, spin)."""
    if P[2] != R[2] or Q[2] != S[2] or P[1] + Q[1] != R[1] + S[1]:
        return None
    a = ck(k, P[0], P[1], R[0], R[1])
    if a is None:
        return None
    b = ck(k, S[0], S[1], Q[0], Q[1])
    if b is None:
        return None
    return a * b


def ks(P, Q, R, S):
    lo = max(abs(P[0] - R[0]), abs(Q[0] - S[0]))
    hi = min(P[0] + R[0], Q[0] + S[0])
    return [k for k in range(lo, hi + 1) if (P[0] + R[0] + k) % 2 == 0 and (Q[0] + S[0] + k) % 2 == 0]


class Engine:
    def __init__(self, val, N, L, rates, core="1s2"):
        self.B = B = Basis(N, L, rates)
        shells = [(1, 0)] if core == "1s2" else [(1, 0), (2, 0), (2, 1)]
        self.occ = []  # (l, radial, m, spin)
        for n, l in shells:
            r = B.find(l, mpm.mpf(-1) / (2 * n * n))
            self.occ += [(l, r, m, s) for m in range(-l, l + 1) for s in (0, 1)]
        if val is not None:
            n, l = val
            self.occ.append((l, B.find(l, mpm.mpf(-1) / (2 * n * n)), 0, 0))
        self.olab = [(o[0], o[2], o[3]) for o in self.occ]
        self.oeps = [B.e[o[0]][o[1]] for o in self.occ]
        self.vlab = [(l, m, s) for l in range(L + 1) for m in range(-l, l + 1) for s in (0, 1)]
        self.cache = {}
        # occupied spin-orbitals whose mean field enters f_pq. With the bare H0
        # this is every occupied one; a screened H0 = h + U (U the mean field of
        # a subset S) sets it to the complement, since f - U = sum over the rest.
        self.mf = list(range(len(self.occ)))

    # ------------------------------------------------------------------ masks
    def mask(self, lab):
        l, m, s = lab
        return tuple(sorted(o[1] for o in self.occ if o[0] == l and o[2] == m and o[3] == s))

    # -------------------------------------------------- generic radial tensor
    def density(self, X, Y):
        """Electron density from slots X, Y ('o', occ index) or ('f', l).
        Returns (free ls, {row tuple: {key: coef}}) in the monomial basis."""
        B = self.B
        frees, opts = [], []
        for sl in (X, Y):
            if sl[0] == "f":
                l = sl[1]
                frees.append(l)
                opts.append([((u,), arb(1), B.f[l][u]) for u in range(B.M[l])])
            else:
                o = self.occ[sl[1]]
                l, r = o[0], o[1]
                col = [(u, B.C[l][u, r]) for u in range(B.M[l])]
                opts.append([((), c, B.f[l][u]) for u, c in col])
        rows = defaultdict(lambda: defaultdict(lambda: arb(0)))
        for ix, cx, (px, zx) in opts[0]:
            for iy, cy, (py, zy) in opts[1]:
                rows[ix + iy][(px + py, zx + zy)] += cx * cy
        return frees, rows

    def rtensor(self, k, A, C, Bs, D):
        """R^k(A C; B D) in the monomial basis of the free slots, as arb_mat:
        rows = electron-1 free tuples, cols = electron-2 free tuples."""
        key = ("rt", k, A, C, Bs, D)
        if key in self.cache:
            return self.cache[key]
        f1, d1 = self.density(A, C)
        f2, d2 = self.density(Bs, D)
        k1 = sorted({x for r in d1.values() for x in r})
        k2 = sorted({x for r in d2.values() for x in r})
        r1, r2 = sorted(d1), sorted(d2)
        D1 = arb_mat(len(r1), len(k1))
        i1 = {x: i for i, x in enumerate(k1)}
        for i, r in enumerate(r1):
            for x, c in d1[r].items():
                D1[i, i1[x]] = c
        D2 = arb_mat(len(k2), len(r2))
        i2 = {x: i for i, x in enumerate(k2)}
        for j, r in enumerate(r2):
            for x, c in d2[r].items():
                D2[i2[x], j] = c
        Km = arb_mat([[Ka(k, P1, Z1, P2, Z2) for (P2, Z2) in k2] for (P1, Z1) in k1])
        out = (D1 * Km * D2, r1, r2, f1, f2)
        self.cache[key] = out
        return out

    def two_free(self, k, A, C, Bs, D):
        """R^k(A C; B D) with exactly two free slots, in the ORBITAL basis, as a
        matrix [first free slot, second free slot] in the order A, C, B, D."""
        key = ("tf", k, A, C, Bs, D)
        if key in self.cache:
            return self.cache[key]
        Mt, r1, r2, f1, f2 = self.rtensor(k, A, C, Bs, D)
        B = self.B
        if len(f1) == 1 and len(f2) == 1:
            Mm = Mt
            la, lb = f1[0], f2[0]
        elif len(f1) == 2:
            la, lb = f1
            Mm = arb_mat(B.M[la], B.M[lb])
            for i, (u, v) in enumerate(r1):
                Mm[u, v] = Mt[i, 0]
        else:
            la, lb = f2
            Mm = arb_mat(B.M[la], B.M[lb])
            for j, (u, v) in enumerate(r2):
                Mm[u, v] = Mt[0, j]
        out = B.C[la].transpose() * Mm * B.C[lb]
        self.cache[key] = out
        return out

    def one_free(self, k, A, C, Bs, D):
        key = ("of", k, A, C, Bs, D)
        if key in self.cache:
            return self.cache[key]
        Mt, r1, r2, f1, f2 = self.rtensor(k, A, C, Bs, D)
        if f1:
            l = f1[0]
            v = arb_mat(self.B.M[l], 1)
            for i, (u,) in enumerate(r1):
                v[u, 0] = Mt[i, 0]
        else:
            l = f2[0]
            v = arb_mat(self.B.M[l], 1)
            for j, (u,) in enumerate(r2):
                v[u, 0] = Mt[0, j]
        out = self.B.C[l].transpose() * v
        self.cache[key] = out
        return out

    def zero_free(self, k, A, C, Bs, D):
        return self.rtensor(k, A, C, Bs, D)[0][0, 0]

    # ----------------------------------------------------------- amplitudes
    def G(self, i, j, la, lb, k, ma_mask, mb_mask):
        """R^k(a o_i; b o_j)/(e_i + e_j - e_a - e_b), masked: the radial part of
        the direct doubles amplitude."""
        key = ("G", i, j, la, lb, k, ma_mask, mb_mask)
        if key in self.cache:
            return self.cache[key]
        R = self.two_free(k, ("f", la), ("o", i), ("f", lb), ("o", j))
        B = self.B
        E = self.oeps[i] + self.oeps[j]
        out = arb_mat(B.M[la], B.M[lb])
        for ra in range(B.M[la]):
            if ra in ma_mask:
                continue
            for rb in range(B.M[lb]):
                if rb in mb_mask:
                    continue
                den = E - B.e[la][ra] - B.e[lb][rb]
                if abs(den) < arb(10) ** -40:
                    assert abs(R[ra, rb]) < arb(10) ** -30, ("degenerate double", key, ra, rb)
                    continue
                out[ra, rb] = R[ra, rb] / den
        self.cache[key] = out
        return out

    def t2(self, i, j, A, Bl):
        """t_ij^AB as [(coef, Gkey)], value[ra, rb] = sum coef * G."""
        key = ("t2", i, j, A, Bl)
        if key in self.cache:
            return self.cache[key]
        oi, oj = self.olab[i], self.olab[j]
        out = []
        mA, mB = self.mask(A), self.mask(Bl)
        for k in ks(A, Bl, oi, oj):
            w = ang(k, A, Bl, oi, oj)
            if w is not None:
                out.append((w, ("G", i, j, A[0], Bl[0], k, mA, mB)))
        for k in ks(A, Bl, oj, oi):
            w = ang(k, A, Bl, oj, oi)
            if w is not None:
                out.append((-w, ("G", j, i, A[0], Bl[0], k, mA, mB)))
        self.cache[key] = out
        return out

    def Gval(self, gk):
        _, i, j, la, lb, k, ma, mb = gk
        return self.G(i, j, la, lb, k, ma, mb)

    def fvec_occ(self, A, i):
        """f_{A i} = sum_j <A j||i j> as a radial vector over A's orbitals (unmasked)."""
        v = arb_mat(self.B.M[A[0]], 1)
        hit = False
        oi = self.olab[i]
        for j in self.mf:
            oj = self.olab[j]
            for k in ks(A, oj, oi, oj):
                w = ang(k, A, oj, oi, oj)
                if w is not None:
                    v += w * self.one_free(k, ("f", A[0]), ("o", i), ("o", j), ("o", j))
                    hit = True
            for k in ks(A, oj, oj, oi):
                w = ang(k, A, oj, oj, oi)
                if w is not None:
                    v -= w * self.one_free(k, ("f", A[0]), ("o", j), ("o", j), ("o", i))
                    hit = True
        return v if hit else None

    def t1(self, i, A):
        key = ("t1", i, A)
        if key in self.cache:
            return self.cache[key]
        f = self.fvec_occ(A, i)
        out = None
        if f is not None:
            B = self.B
            mk = self.mask(A)
            out = arb_mat(B.M[A[0]], 1)
            for r in range(B.M[A[0]]):
                if r in mk:
                    continue
                den = self.oeps[i] - B.e[A[0]][r]
                if abs(den) < arb(10) ** -40:
                    assert abs(f[r, 0]) < arb(10) ** -30, ("degenerate single", i, A, r)
                    continue
                out[r, 0] = f[r, 0] / den
            if all(abs(out[r, 0]) < arb(10) ** -60 for r in range(out.nrows())):
                out = None
        self.cache[key] = out
        return out

    def fvv(self, Bl, C):
        """f_BC = sum_j <B j||C j>, matrix over (B radial, C radial)."""
        key = ("fvv", Bl, C)
        if key in self.cache:
            return self.cache[key]
        out = None
        for j in self.mf:
            oj = self.olab[j]
            for k in ks(Bl, oj, C, oj):
                w = ang(k, Bl, oj, C, oj)
                if w is not None:
                    m = w * self.two_free(k, ("f", Bl[0]), ("f", C[0]), ("o", j), ("o", j))
                    out = m if out is None else out + m
            for k in ks(Bl, oj, oj, C):
                w = ang(k, Bl, oj, oj, C)
                if w is not None:
                    m = w * self.two_free(k, ("f", Bl[0]), ("o", j), ("o", j), ("f", C[0]))
                    out = -m if out is None else out - m
        self.cache[key] = out
        return out

    def g_occ(self, P, Q, R, S):
        """<PQ||RS> with all four occupied (indices)."""
        v = arb(0)
        lp, lq, lr, ls_ = (self.olab[x] for x in (P, Q, R, S))
        for k in ks(lp, lq, lr, ls_):
            w = ang(k, lp, lq, lr, ls_)
            if w is not None:
                v += w * self.zero_free(k, ("o", P), ("o", R), ("o", Q), ("o", S))
        for k in ks(lp, lq, ls_, lr):
            w = ang(k, lp, lq, ls_, lr)
            if w is not None:
                v -= w * self.zero_free(k, ("o", P), ("o", S), ("o", Q), ("o", R))
        return v

    def f_oo(self, k_, j):
        return sum((self.g_occ(k_, m, j, m) for m in self.mf), arb(0))

    # --------------------------------------------------------- convolution
    def conv(self, Y1, la, lb, Y2, lc, ld, k):
        """sum Y1[a,b] Y2[c,d] R^k(a c; b d), orbitals -> monomials -> 2D convolution."""
        B = self.B
        N, rates = B.N, B.rates
        T1 = B.C[la] * Y1 * B.C[lb].transpose()
        T2 = B.C[lc] * Y2 * B.C[ld].transpose()
        nr = len(rates)
        W = 2 * N - 1
        acc = arb(0)
        for bi in range(nr):
            for bj in range(nr):
                pa = [arb(0)] * (W * N)
                for a in range(N):
                    for b in range(N):
                        pa[a + W * b] = T1[bi * N + a, bj * N + b]
                Pa = arb_poly(pa)
                for bp in range(nr):
                    for bq in range(nr):
                        pb = [arb(0)] * (W * N)
                        for a in range(N):
                            for b in range(N):
                                pb[a + W * b] = T2[bp * N + a, bq * N + b]
                        G = (Pa * arb_poly(pb)).coeffs()
                        Z1, Z2 = rates[bi] + rates[bp], rates[bj] + rates[bq]
                        for idx, g in enumerate(G):
                            s1, s2 = idx % W, idx // W
                            acc += g * Ka(k, la + lc + 2 + s1, Z1, lb + ld + 2 + s2, Z2)
        return acc

    def sd2_vec(self, k, kocc, la, lc, ld, Y, exch):
        """W[a] = sum_{c,d} R^k(a c; k d) Y[c,d]  (exch: R^k(a d; k c) Y[c,d]),
        returned in the orbital basis of la."""
        B = self.B
        if exch:  # R(a d; k c) Y[c, d] = R(a d'; k c') Y^T[d', c']
            Y = Y.transpose()
            lc, ld = ld, lc
        T = B.C[lc] * Y * B.C[ld].transpose()  # monomial [u_c, u_d]
        o = self.occ[kocc]
        ko = [(B.f[o[0]][u], B.C[o[0]][u, o[1]]) for u in range(B.M[o[0]])]
        # electron-2 density for each c: sum_d T[c,d] phi_k mono_d -> keys
        dens2 = [defaultdict(lambda: arb(0)) for _ in range(B.M[lc])]
        for uc in range(B.M[lc]):
            for ud, (pd, zd) in enumerate(B.f[ld]):
                t = T[uc, ud]
                for (pk, zk), cofk in ko:
                    dens2[uc][(pd + pk, zd + zk)] += t * cofk
        k2 = sorted({x for d in dens2 for x in d})
        k1 = sorted({(pa + pc, za + zc) for (pa, za) in B.f[la] for (pc, zc) in B.f[lc]})
        i1 = {x: i for i, x in enumerate(k1)}
        Km = arb_mat([[Ka(k, P1, Z1, P2, Z2) for (P2, Z2) in k2] for (P1, Z1) in k1])
        D2 = arb_mat(len(k2), B.M[lc])
        i2 = {x: i for i, x in enumerate(k2)}
        for uc in range(B.M[lc]):
            for x, c in dens2[uc].items():
                D2[i2[x], uc] = c
        Q = Km * D2  # [key1, u_c]
        w = arb_mat(B.M[la], 1)
        for ua, (pa, za) in enumerate(B.f[la]):
            s = arb(0)
            for uc, (pc, zc) in enumerate(B.f[lc]):
                s += Q[i1[(pa + pc, za + zc)], uc]
            w[ua, 0] = s
        return B.C[la].transpose() * w

    # --------------------------------------------------------------- energy
    def energies(self):
        t0 = time.time()
        no = len(self.occ)
        V = self.vlab
        terms = {}
        # E1, E2 (checks)
        E1 = sum((self.g_occ(i, j, i, j) for i in range(no) for j in range(i + 1, no)), arb(0))
        E2 = arb(0)
        sing = {}
        for i in range(no):
            for A in V:
                s = self.t1(i, A)
                if s is not None:
                    sing[(i, A)] = s
                    f = self.fvec_occ(A, i)
                    E2 += sum((s[r, 0] * f[r, 0] for r in range(s.nrows())), arb(0))
        dbl = {}  # (i, j, A, B) -> combined radial matrix (i < j)
        for i in range(no):
            for j in range(i + 1, no):
                for A in V:
                    for Bl in V:
                        lst = self.t2(i, j, A, Bl)
                        if not lst:
                            continue
                        Y = None
                        for c, gk in lst:
                            m = c * self.Gval(gk)
                            Y = m if Y is None else Y + m
                        dbl[(i, j, A, Bl)] = Y
        LOG(f"amplitudes: {len(sing)} singles, {len(dbl)} doubles blocks ({time.time()-t0:.0f}s)")

        def T2(i, j, A, Bl):
            if i == j:
                return None
            if i < j:
                return dbl.get((i, j, A, Bl))
            Y = dbl.get((j, i, A, Bl))
            return None if Y is None else -Y

        def dot(X, Y):
            return sum((X[a, b] * Y[a, b] for a in range(X.nrows()) for b in range(X.ncols())), arb(0))

        # E2 from doubles: 1/4 sum t <ij||ab> = sum_{i<j} 1/2 sum_{AB} t * numerator
        for (i, j, A, Bl), Y in dbl.items():
            # numerator = Y * denominator; recompute via the integral
            num = None
            oi, oj = self.olab[i], self.olab[j]
            for k in ks(A, Bl, oi, oj):
                w = ang(k, A, Bl, oi, oj)
                if w is not None:
                    m = w * self.two_free(k, ("f", A[0]), ("o", i), ("f", Bl[0]), ("o", j))
                    num = m if num is None else num + m
            for k in ks(A, Bl, oj, oi):
                w = ang(k, A, Bl, oj, oi)
                if w is not None:
                    m = w * self.two_free(k, ("f", A[0]), ("o", j), ("f", Bl[0]), ("o", i))
                    num = -m if num is None else num - m
            E2 += dot(Y, num) / 2
        LOG(f"E2 {E2.str(20)} ({time.time()-t0:.0f}s)")

        # ---- SS
        e = arb(0)
        for (i, A), s in sing.items():
            for Bl in V:
                if (i, Bl) not in sing:
                    continue
                F = self.fvv(A, Bl)
                if F is not None:
                    e += (s.transpose() * F * sing[(i, Bl)])[0, 0]
        terms["SS_fvv"] = e
        e = arb(0)
        for (i, A), s in sing.items():
            for j in range(no):
                if (j, A) in sing:
                    e -= self.f_oo(j, i) * (s.transpose() * sing[(j, A)])[0, 0]
        terms["SS_foo"] = e
        e = arb(0)
        for (i, A), s in sing.items():
            for (j, Bl), s2 in sing.items():
                oi, oj = self.olab[i], self.olab[j]
                # <A j || i B> = <Aj|iB> - <Aj|Bi>
                for k in ks(A, oj, oi, Bl):
                    w = ang(k, A, oj, oi, Bl)
                    if w is not None:
                        M = self.two_free(k, ("f", A[0]), ("o", i), ("o", j), ("f", Bl[0]))
                        e += w * (s.transpose() * M * s2)[0, 0]
                for k in ks(A, oj, Bl, oi):
                    w = ang(k, A, oj, Bl, oi)
                    if w is not None:
                        M = self.two_free(k, ("f", A[0]), ("f", Bl[0]), ("o", j), ("o", i))
                        e -= w * (s.transpose() * M * s2)[0, 0]
        terms["SS_w"] = e
        LOG(f"SS done ({time.time()-t0:.0f}s)")

        # ---- SD
        e1 = e2 = e3 = arb(0)
        for (i, A), s in sing.items():
            oi = self.olab[i]
            for k_ in range(no):
                ok = self.olab[k_]
                for C in V:
                    Y = T2(i, k_, A, C)
                    if Y is None:
                        continue
                    # f_kC = sum_j <k j||C j>
                    fv = None
                    for j in self.mf:
                        oj = self.olab[j]
                        for kk in ks(ok, oj, C, oj):
                            w = ang(kk, ok, oj, C, oj)
                            if w is not None:
                                m = w * self.one_free(kk, ("o", k_), ("f", C[0]), ("o", j), ("o", j))
                                fv = m if fv is None else fv + m
                        for kk in ks(ok, oj, oj, C):
                            w = ang(kk, ok, oj, oj, C)
                            if w is not None:
                                m = w * self.one_free(kk, ("o", k_), ("o", j), ("o", j), ("f", C[0]))
                                fv = -m if fv is None else fv - m
                    if fv is not None:
                        e1 += 2 * (s.transpose() * Y * fv)[0, 0]
                for C in V:
                    # -1/2 sum <kl||iC> t_kl^AC, here with the pair (k_, l)
                    for l_ in range(no):
                        Y2 = T2(k_, l_, A, C)
                        if Y2 is None:
                            continue
                        ol = self.olab[l_]
                        v = None
                        for kk in ks(ok, ol, oi, C):
                            w = ang(kk, ok, ol, oi, C)
                            if w is not None:
                                m = w * self.one_free(kk, ("o", k_), ("o", i), ("o", l_), ("f", C[0]))
                                v = m if v is None else v + m
                        for kk in ks(ok, ol, C, oi):
                            w = ang(kk, ok, ol, C, oi)
                            if w is not None:
                                m = w * self.one_free(kk, ("o", k_), ("f", C[0]), ("o", l_), ("o", i))
                                v = -m if v is None else v - m
                        if v is not None:
                            e3 -= (s.transpose() * Y2 * v)[0, 0]
                # +1/2 sum <A k||C D> t_ik^CD (x2)
                for C in V:
                    for D in V:
                        Y = T2(i, k_, C, D)
                        if Y is None:
                            continue
                        for kk in ks(A, ok, C, D):
                            w = ang(kk, A, ok, C, D)
                            if w is not None:
                                W = self.sd2_vec(kk, k_, A[0], C[0], D[0], Y, False)
                                e2 += w * (s.transpose() * W)[0, 0]
                        for kk in ks(A, ok, D, C):
                            w = ang(kk, A, ok, D, C)
                            if w is not None:
                                W = self.sd2_vec(kk, k_, A[0], C[0], D[0], Y, True)
                                e2 -= w * (s.transpose() * W)[0, 0]
        terms["SD_f"], terms["SD_vvv"], terms["SD_ooo"] = e1, e2, e3
        LOG(f"SD done ({time.time()-t0:.0f}s)")

        # ---- DD: f terms, hh, ring
        efv = efo = ehh = ering = arb(0)
        for i in range(no):
            for j in range(no):
                if i == j:
                    continue
                for A in V:
                    for Bl in V:
                        Y1 = T2(i, j, A, Bl)
                        if Y1 is None:
                            continue
                        for C in V:
                            Y2 = T2(i, j, A, C)
                            if Y2 is not None:
                                F = self.fvv(Bl, C)
                                if F is not None:
                                    efv += dot(Y1 * F, Y2) / 2
                        for k_ in range(no):
                            Y2 = T2(i, k_, A, Bl)
                            if Y2 is not None:
                                efo -= self.f_oo(k_, j) * dot(Y1, Y2) / 2
                            for l_ in range(no):
                                Y3 = T2(k_, l_, A, Bl)
                                if Y3 is not None:
                                    ehh += self.g_occ(k_, l_, i, j) * dot(Y1, Y3) / 8
                            # ring: - sum t_ij^AB <k B||j C> t_ik^AC
                            ok, oj = self.olab[k_], self.olab[j]
                            for C in V:
                                Y4 = T2(i, k_, A, C)
                                if Y4 is None:
                                    continue
                                for kk in ks(ok, Bl, oj, C):
                                    w = ang(kk, ok, Bl, oj, C)
                                    if w is not None:
                                        M = self.two_free(kk, ("o", k_), ("o", j), ("f", Bl[0]), ("f", C[0]))
                                        ering -= w * dot(Y1 * M, Y4)
                                for kk in ks(ok, Bl, C, oj):
                                    w = ang(kk, ok, Bl, C, oj)
                                    if w is not None:
                                        # <kB|Cj> = R(k C; B j): free order (C, B) -> transpose to [B, C]
                                        M = self.two_free(kk, ("o", k_), ("f", C[0]), ("f", Bl[0]), ("o", j))
                                        ering += w * dot(Y1 * M.transpose(), Y4)
        terms["DD_fvv"], terms["DD_foo"], terms["DD_hh"], terms["DD_ring"] = efv, efo, ehh, ering
        LOG(f"DD one-body, hh, ring done ({time.time()-t0:.0f}s)")

        # ---- DD pp ladder: 1/8 sum_{ij} sum t_ij^AB <AB||CD> t_ij^CD
        # group: for each (pair, A, B) accumulate Y2 combinations per (k, lc, ld)
        epp = arb(0)
        byl = defaultdict(lambda: arb(0))
        for (i, j, A, Bl), Y1 in dbl.items():
            acc = {}
            for (i2, j2, C, D), Y2 in dbl.items():
                if (i2, j2) != (i, j):
                    continue
                for kk in ks(A, Bl, C, D):
                    w = ang(kk, A, Bl, C, D)
                    if w is not None:
                        key = (kk, C[0], D[0])
                        acc[key] = w * Y2 if key not in acc else acc[key] + w * Y2
                for kk in ks(A, Bl, D, C):
                    w = ang(kk, A, Bl, D, C)
                    if w is not None:
                        key = (kk, D[0], C[0])
                        m = -w * Y2.transpose()
                        acc[key] = m if key not in acc else acc[key] + m
            for (kk, lc, ld), Y2 in acc.items():
                # both orderings (i,j) and (j,i) give the same: factor 2/8
                v = self.conv(Y1, A[0], Bl[0], Y2, lc, ld, kk) / 4
                epp += v
                byl[max(A[0], Bl[0], lc, ld)] += v
        terms["DD_pp"] = epp
        LOG(f"pp done ({time.time()-t0:.0f}s)")
        E3 = sum(terms.values(), arb(0))
        return E1, E2, E3, terms, byl


if __name__ == "__main__":
    a = sys.argv
    v = a[a.index("--val") + 1] if "--val" in a else "2s"
    val = None if v == "he" else (int(v[0]), "spdf".index(v[1]))
    N = int(a[a.index("--N") + 1]) if "--N" in a else 2
    L = int(a[a.index("--L") + 1]) if "--L" in a else 1
    rates = tuple(Fr(x) for x in (a[a.index("--rates") + 1] if "--rates" in a else "1,1/2,2").split(","))
    core = a[a.index("--core") + 1] if "--core" in a else "1s2"
    eng = Engine(val, N, L, rates, core)
    E1, E2, E3, terms, byl = eng.energies()
    print(v, "core", core, "N", N, "L", L, "rates", ",".join(map(str, rates)))
    print("E1", E1.str(25))
    print("E2", E2.str(25))
    print("E3", E3.str(25))
    for t, x in terms.items():
        print("  ", t, x.str(15))
