#!/usr/bin/env python3
"""Screened (V^{N-1} Hartree-Fock) zeroth order for one valence electron.

Preregistration: PREREGISTRATION.md beside this file (committed before any
production run). Model: H0 = sum (h + U), h = -nabla^2/2 - Z/r, U the closed-core
Hartree-Fock potential (direct minus exchange), solved self-consistently in the
Slater-type basis r^(l+1+p) e^(-zeta r) of the bare 1/Z engine (Roothaan form).
V' = sum 1/r_ij - sum U. No measured value enters the model and nothing is fitted:
U is fixed by the variational principle on the core.

Work is in Z-scaled units (r -> Z r): h is the Z = 1 hydrogenic operator, every
electron-electron integral carries a factor lam = 1/Z, and physical energies are
Z^2 times the scaled ones. The many-body sums are those of
../third_order_1overz/li_third_order.py (checked there against a Slater-Condon
code to 25 digits) with three substitutions: orbitals and energies from the
Fock operator h + U; two-electron integrals times lam; and f_pq -> f_pq - U_pq,
which is the mean field of the valence spin-orbital alone (the `mf` hook).

Removal energy: IP = -eps_v - DeltaE2 - DeltaE3, DeltaEk = Ek(core + v) - Ek(core)
in the same basis (Koopmans: the zeroth plus first order difference is eps_v).

Radial integrals are exact rationals (fmpq); the SCF and diagonalisations are in
mpmath at 110 digits; the many-body sums in arb ball arithmetic. No float64.

Usage: python3 screened_mbpt.py --Z 11 --core ne --val 3s --N 3 --L 3
         [--rates 4,2,1,1/2,1/4,1/8,1/16] [--order 2|3] [--scf-only]
Prints eps (physical hartree), DeltaE2, DeltaE3 (physical hartree) and the
smallest |denominator| met in the second-order sums.
"""
import os
import sys
import time
from fractions import Fraction as Fr
from functools import lru_cache

import mpmath as mpm
from flint import arb, arb_mat, fmpq

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "third_order_1overz"))
import li_third_order as lt  # noqa: E402
from he_third_order import K, fact, threej_sq  # noqa: E402

mpm.mp.dps = 110
LOG = lt.LOG

CORES = {
    "ne": [(1, 0), (2, 0), (2, 1)],
    "ar": [(1, 0), (2, 0), (2, 1), (3, 0), (3, 1)],
}


def mpq(x):
    return mpm.mpf(int(x.p)) / int(x.q) if isinstance(x, fmpq) else mpm.mpf(x.numerator) / x.denominator


@lru_cache(None)
def Kmp(k, P1, Z1, P2, Z2):
    return mpq(K(k, P1, Z1, P2, Z2))


def one_body(l, f):
    """Overlap S and bare hydrogenic h (Z = 1) in the monomial basis, mpmath."""
    M = len(f)
    S, H = mpm.matrix(M, M), mpm.matrix(M, M)
    for i, (pi, zi) in enumerate(f):
        for j, (pj, zj) in enumerate(f):
            P, Z = pi + pj, zi + zj

            def I(p):
                return Fr(int(fact(p)), 1) / Z ** (p + 1)
            hv = (-Fr(pj * (pj - 1), 2) + Fr(l * (l + 1), 2)) * I(P - 2) \
                + (zj * pj - 1) * I(P - 1) - zj * zj / 2 * I(P)
            S[i, j] = mpq(I(P))
            H[i, j] = mpq(hv)
    return S, H


def geneig(H, S):
    Lc = mpm.cholesky(S)
    Li = mpm.inverse(Lc)
    e, W = mpm.eigsy(Li * H * Li.T)
    C = Li.T * W
    order = sorted(range(len(e)), key=lambda i: e[i])
    M = len(e)
    Cs = mpm.matrix(M, M)
    for jj, i in enumerate(order):
        for u in range(M):
            Cs[u, jj] = C[u, i]
    return [e[i] for i in order], Cs


class HF:
    """Closed-core Roothaan Hartree-Fock in Z-scaled units with coupling lam."""

    def __init__(self, Z, core, N, L, rates, tol=mpm.mpf(10) ** -35, maxit=400):
        self.lam = mpm.mpf(1) / Z
        self.Z = Z
        self._ker = {}
        self.core = CORES[core]
        self.N, self.L, self.rates = N, L, rates
        self.f = [[(l + 1 + p, z) for z in rates for p in range(N)] for l in range(L + 1)]
        self.S, self.h = zip(*[one_body(l, self.f[l]) for l in range(L + 1)])
        lc_set = sorted({l for _, l in self.core})
        # initial guess: bare hydrogenic orbitals
        coef = {}
        for l in lc_set:
            e, C = geneig(self.h[l], self.S[l])
            coef[l] = C
        t0 = time.time()
        prev = None
        Uold = None
        beta = mpm.mpf(3) / 10  # potential mixing: the plain iteration oscillates (ratio about -0.4)
        for it in range(maxit):
            U = self.potential(coef, lc_set)
            if Uold is not None:
                U = {l: (1 - beta) * U[l] + beta * Uold[l] for l in lc_set}
            Uold = U
            eps, newc = {}, {}
            for l in lc_set:
                e, C = geneig(self.h[l] + U[l], self.S[l])
                eps[l], newc[l] = e, C
            core_e = [eps[l][n - l - 1] for n, l in self.core]
            if prev is not None:
                d = max(abs(a - b) for a, b in zip(core_e, prev))
                if d < tol:
                    coef = newc
                    break
            prev = core_e
            LOG(f'  it {it}: d ' + (mpm.nstr(d, 3) if it else '-') + ' core eps ' + ' '.join(mpm.nstr(Z*Z*x, 14) for x in core_e))
            # simple damping on the density is not needed for these closed shells;
            # plain iteration converges linearly
            coef = newc
        else:
            raise SystemExit("SCF did not converge")
        self.iterations = it
        LOG(f"SCF converged in {it} iterations ({time.time()-t0:.0f}s); core eps "
            + ", ".join(f"{n}{'spdf'[l]} {mpm.nstr(Z*Z*eps[l][n-l-1], 12)}" for n, l in self.core))
        self.coef = coef
        Ufull = self.potential(coef, range(L + 1))
        self.e, self.C = [], []
        for l in range(L + 1):
            e, C = geneig(self.h[l] + Ufull[l], self.S[l])
            self.e.append(e)
            self.C.append(C)

    def kernels(self, l):
        """Fixed integral tables for channel l: for each core l_c, the direct table
        D[(u,v),(a,b)] = R^0 and the exchange table sum_k 3j^2 R^k, as arb_mat."""
        if l in self._ker:
            return self._ker[l]
        fl = self.f[l]
        M = len(fl)
        out = {}
        for lc in sorted({x for _, x in self.core}):
            fc = self.f[lc]
            Mc = len(fc)
            Dm = arb_mat(M * M, Mc * Mc)
            Xm = arb_mat(M * M, Mc * Mc)
            kws = [(k, threej_sq(l, k, lc)) for k in range(abs(l - lc), l + lc + 1)]
            kws = [(k, arb(fmpq(t.numerator, t.denominator))) for k, t in kws if t != 0]
            for u, (pu, zu) in enumerate(fl):
                for v, (pv, zv) in enumerate(fl):
                    row = u * M + v
                    for a_, (pa, za) in enumerate(fc):
                        for b_, (pb, zb) in enumerate(fc):
                            col = a_ * Mc + b_
                            Dm[row, col] = lt_arb(K(0, pu + pv, zu + zv, pa + pb, za + zb))
                            x = arb(0)
                            for k, w in kws:
                                x += w * lt_arb(K(k, pu + pa, zu + za, pv + pb, zv + zb))
                            Xm[row, col] = x
            out[lc] = (Dm, Xm)
        self._ker[l] = out
        return out

    def potential(self, coef, ls):
        """U_l = lam * sum_core [(4lc+2) J - (2lc+1) sum_k 3j^2 Kx^k], per channel l."""
        lam = arb(fmpq(1, self.Z))
        out = {}
        for l in ls:
            M = len(self.f[l])
            ker = self.kernels(l)
            acc = arb_mat(M * M, 1)
            for n, lc in self.core:
                r = n - lc - 1
                Mc = len(self.f[lc])
                c = [lt.to_arb(coef[lc][a_, r]) for a_ in range(Mc)]
                cc = arb_mat(Mc * Mc, 1)
                for a_ in range(Mc):
                    for b_ in range(Mc):
                        cc[a_ * Mc + b_, 0] = c[a_] * c[b_]
                Dm, Xm = ker[lc]
                acc += (4 * lc + 2) * (Dm * cc) - (2 * lc + 1) * (Xm * cc)
            U = mpm.matrix(M, M)
            for u in range(M):
                for v in range(M):
                    x = lam * acc[u * M + v, 0]
                    U[u, v] = mpm.mpf(x.mid().str(115, radius=False))
            out[l] = U
        return out


@lru_cache(None)
def lt_arb(q):
    return arb(q)


class HFBasis:
    """Duck-typed replacement for li_third_order.Basis, from the Fock operator."""

    def __init__(self, hf):
        self.N, self.L, self.rates = hf.N, hf.L, hf.rates
        self.f = hf.f
        self.M = [len(x) for x in hf.f]
        self.C = [arb_mat([[lt.to_arb(c[i, j]) for j in range(c.cols)] for i in range(c.rows)]) for c in hf.C]
        self.e = [[lt.to_arb(x) for x in e] for e in hf.e]
        self.e_mp = hf.e


class Screened(lt.Engine):
    def __init__(self, hf, core, val):
        self.B = B = HFBasis(hf)
        self.occ = []
        for n, l in CORES[core]:
            self.occ += [(l, n - l - 1, m, s) for m in range(-l, l + 1) for s in (0, 1)]
        ncore = len(self.occ)
        if val is not None:
            n, l = val
            r = n - l - 1  # orbitals of one l are ordered by energy; the core fills the lowest
            self.occ.append((l, r, 0, 0))
        self.olab = [(o[0], o[2], o[3]) for o in self.occ]
        self.oeps = [B.e[o[0]][o[1]] for o in self.occ]
        self.vlab = [(l, m, s) for l in range(B.L + 1) for m in range(-l, l + 1) for s in (0, 1)]
        self.cache = {}
        self.mf = list(range(ncore, len(self.occ)))  # f - U = mean field of the valence electron


def main():
    a = sys.argv

    def arg(name, default):
        return a[a.index(name) + 1] if name in a else default
    Z = int(arg("--Z", "11"))
    core = arg("--core", "ne")
    vals = [(int(x[0]), "spdf".index(x[1])) for x in arg("--val", "3s").split(",")]
    N = int(arg("--N", "3"))
    L = int(arg("--L", "3"))
    rates = tuple(Fr(x) for x in arg("--rates", "4,2,1,1/2,1/4,1/8,1/16").split(","))
    order = int(arg("--order", "2"))
    lam = fmpq(1, Z)
    Z2 = mpm.mpf(Z) ** 2

    t0 = time.time()
    hf = HF(Z, core, N, L, rates)
    print("Z", Z, "core", core, "val", arg("--val", "3s"), "N", N, "L", L, "rates", ",".join(map(str, rates)))
    nc = {l: sum(1 for _, lc in CORES[core] if lc == l) for l in range(L + 1)}
    for l in range(L + 1):
        ev = [mpm.nstr(Z2 * x, 15) for x in hf.e[l][nc[l]:nc[l] + 3]]
        print(f"eps l={l} lowest unoccupied (hartree):", " ".join(ev))
    if "--scf-only" in a:
        return

    # two-electron integrals carry lam = 1/Z in scaled units
    @lru_cache(None)
    def Ka(k, P1, Z1, P2, Z2_):
        return arb(K(k, P1, Z1, P2, Z2_)) * arb(lam)
    lt.Ka = Ka

    def run(val):
        eng = Screened(hf, core, val)
        if order == 2:
            return second_order(eng)
        E1, E2, E3, terms, byl = eng.energies()
        return (E2, E3)
    rc = run(None)
    LOG(f"core done ({time.time()-t0:.0f}s)")
    for val in vals:
        rv = run(val)
        n, l = val
        tag = f"{n}{'spdf'[l]}"
        LOG(f"{tag} done ({time.time()-t0:.0f}s)")
        print(tag, "eps_v", mpm.nstr(Z2 * hf.e[l][n - l - 1], 20))
        print(tag, "DeltaE2", ((rv[0] - rc[0]) * arb(Z * Z)).str(20))
        if order == 3:
            print(tag, "DeltaE3", ((rv[1] - rc[1]) * arb(Z * Z)).str(20))
        else:
            print(tag, "min_abs_denominator", mpm.nstr(Z2 * rv[1], 10))
        sys.stdout.flush()


def second_order(eng):
    """E2 alone (singles + doubles), and the smallest |denominator| that occurs
    among terms with a non-negligible numerator (physical units outside)."""
    no = len(eng.occ)
    V = eng.vlab
    B = eng.B
    E2 = arb(0)
    dmin = mpm.inf
    for i in range(no):
        for A in V:
            s = eng.t1(i, A)
            if s is not None:
                f = eng.fvec_occ(A, i)
                E2 += sum((s[r, 0] * f[r, 0] for r in range(s.nrows())), arb(0))
                mk = eng.mask(A)
                for r in range(s.nrows()):
                    if r not in mk:
                        dmin = min(dmin, abs(B.e_mp[A[0]][r] - B.e_mp[eng.olab[i][0]][eng.occ[i][1]]))
    for i in range(no):
        for j in range(i + 1, no):
            for A in V:
                for Bl in V:
                    lst = eng.t2(i, j, A, Bl)
                    if not lst:
                        continue
                    Y = None
                    num = None
                    for c, gk in lst:
                        m = c * eng.Gval(gk)
                        Y = m if Y is None else Y + m
                        _, ii, jj, la, lb, k, ma, mb = gk
                        R = c * eng.two_free(k, ("f", la), ("o", ii), ("f", lb), ("o", jj))
                        num = R if num is None else num + R
                    E2 += sum((Y[x, y] * num[x, y] for x in range(Y.nrows()) for y in range(Y.ncols())), arb(0)) / 2
                    ei = B.e_mp[eng.occ[i][0]][eng.occ[i][1]] + B.e_mp[eng.occ[j][0]][eng.occ[j][1]]
                    ma, mb = eng.mask(A), eng.mask(Bl)
                    for x in range(Y.nrows()):
                        if x in ma:
                            continue
                        for y in range(Y.ncols()):
                            if y in mb:
                                continue
                            dmin = min(dmin, abs(ei - B.e_mp[A[0]][x] - B.e_mp[Bl[0]][y]))
    return E2, dmin


if __name__ == "__main__":
    main()
