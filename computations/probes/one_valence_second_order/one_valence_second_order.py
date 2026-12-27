#!/usr/bin/env python3
"""Second-order 1/Z term for one valence electron over 1s^2.

Preregistration: PREREGISTRATION.md beside this file (committed before this script).

Model (no measured value enters). Z = 1 scaled Hamiltonian H0 = sum of hydrogenic
one-electron operators, V = sum 1/r_ij. Reference determinant
|1s alpha, 1s beta, nl m0=0 alpha>. Rayleigh-Schrodinger second order:

    E2 = sum_{i<j, a<b} |<ab||ij>|^2 / (e_i+e_j-e_a-e_b) + sum_{ia} |F_ia|^2/(e_i-e_a),
    F_ia = sum_j <aj||ij>.

The 1/Z expansion of the energy is E = -B0 Z^2 + B1 Z + E2 + O(1/Z), so E2 is the
Z^0 coefficient B2. The valence term is DeltaE2(nl) = E2(1s^2 nl) - E2(1s^2).

Virtual space for each l: r^(l+1+p) e^(-zeta r), p < N, for each rate zeta in
RATES, with the occupied hydrogenic radials projected out; those radials are kept
as explicit virtual states in the spin-orbitals where they are unoccupied. All
one-electron and Slater integrals over these functions are exact rationals
(kernel of ../one_valence_route_z). Diagonalisation and sums: mpmath.

Partial waves: contributions are bucketed by L = max(l_a, l_b); the tail beyond
LMAX is extrapolated with the Schwartz law, increment(L) ~ (L+1/2)^-4.

Usage: python3 one_valence_second_order.py [--write] [--quick]
"""
import json, pathlib, sys, time
from fractions import Fraction as Fr
from functools import lru_cache

import mpmath as mpm

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "one_valence_route_z"))
from one_valence_route_z import (  # noqa: E402  exact rational kernel
    C_coeff, CORE_1s, L_LETTER, mul, integrate, observed, radial, slater, CODATA,
)
from sympy.physics.wigner import wigner_3j  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

mpm.mp.dps = 80
WITNESS = HERE / "one-valence-second-order.witness.json"
LOG = lambda *a: print(*a, file=sys.stderr, flush=True)  # noqa: E731

# literature (validation targets only; Turbiner et al. arXiv:1707.07547)
B2_HE = mpm.mpf("-0.15766642946915")
B2_LI_2S = mpm.mpf("-0.40816616526115")


def to_mpf(x):
    return mpm.mpf(x.numerator) / x.denominator


# ---------------------------------------------------------------- angular factors
@lru_cache(None)
def ck(k, l, m, lp, mp_):
    """Slater c^k(l m; l' m') = (-1)^m sqrt((2l+1)(2l'+1)) (l k l';000)(l k l';-m m-m' m')."""
    if (l + k + lp) % 2 or k < abs(l - lp) or k > l + lp or abs(m - mp_) > k:
        return mpm.mpf(0)
    a = wigner_3j(l, k, lp, 0, 0, 0) * wigner_3j(l, k, lp, -m, m - mp_, mp_)
    if a == 0:
        return mpm.mpf(0)
    s = mpm.sqrt(mpm.mpf((2 * l + 1) * (2 * lp + 1)))
    return (-1) ** (m % 2) * s * mpm.mpf(str(a.evalf(80)))


# ---------------------------------------------------------------- one-electron space
class Space:
    """Radial functions for one l: basis + occupied hydrogenic radials, and the
    projected pseudostate spectrum."""

    def __init__(self, l, hyd, N, rates):
        self.l = l
        self.funcs = [((Fr(1), l + 1 + p, z),) for z in rates for p in range(N)]
        nb = len(self.funcs)
        self.hyd = list(hyd)  # principal quantum numbers of hydrogenic radials kept
        norms = []
        for n in self.hyd:
            terms, n2 = radial(n, l)
            self.funcs.append(terms)
            norms.append(mpm.sqrt(to_mpf(n2)))
        M = len(self.funcs)
        # normalise the basis functions too (their raw norms span many decades)
        D = [1 / mpm.sqrt(to_mpf(integrate(mul(f, f)))) for f in self.funcs[:nb]] + norms
        self.D = D
        S = mpm.matrix(M, M)
        H = mpm.matrix(M, M)
        hf = [self.h(f) for f in self.funcs]
        for p in range(M):
            for q in range(p, M):
                s = to_mpf(integrate(mul(self.funcs[p], self.funcs[q]))) * D[p] * D[q]
                h = to_mpf(integrate(mul(self.funcs[p], hf[q]))) * D[p] * D[q]
                S[p, q] = S[q, p] = s
                H[p, q] = H[q, p] = h
        # project out the hydrogenic radials: u_p = e_p - sum_o <o|e_p> e_o
        U = mpm.matrix(M, nb)
        for p in range(nb):
            U[p, p] = 1
            for t in range(len(self.hyd)):
                o = nb + t
                U[o, p] -= S[o, p]
        Sp = U.T * S * U
        Hp = U.T * H * U
        ev, V = mpm.eigsy(Sp)
        thr = mpm.mpf(10) ** (-(mpm.mp.dps - 15))
        keep = [i for i in range(nb) if ev[i] > thr * max(ev)]
        X = mpm.matrix(nb, len(keep))
        for c, i in enumerate(keep):
            for r in range(nb):
                X[r, c] = V[r, i] / mpm.sqrt(ev[i])
        e, W = mpm.eigsy(X.T * Hp * X)
        C = U * X * W
        self.pseudo_e = [e[i] for i in range(len(keep))]
        self.pseudo_C = C  # columns: pseudostates over self.funcs (with D folded)
        self.dropped = nb - len(keep)

    def h(self, f):
        """Terms of h f, h = -1/2 d2/dr2 + l(l+1)/(2 r^2) - 1/r."""
        l, acc = self.l, {}
        for c, p, a in f:
            for cc, pp in [(-c * p * (p - 1) / 2 + c * Fr(l * (l + 1), 2), p - 2),
                           (c * a * p - c, p - 1), (-c * a * a / 2, p)]:
                acc[(pp, a)] = acc.get((pp, a), 0) + cc
        return [(c, p, a) for (p, a), c in acc.items() if c != 0]

    def hyd_vec(self, n):
        v = mpm.matrix(len(self.funcs), 1)
        v[len(self.funcs) - len(self.hyd) + self.hyd.index(n), 0] = 1
        return v


@lru_cache(None)
def R_exact(k, fa, fi, fb, fj):
    """Exact R^k(a i; b j) for term tuples."""
    return slater(k, mul(fa, fi), mul(fb, fj))


def hyd_terms(n, l):
    terms, n2 = radial(n, l)
    return terms, mpm.sqrt(to_mpf(n2))


class System:
    def __init__(self, val, N, rates, LMAX):
        """val = (n, l) valence, or None for the bare 1s^2 core."""
        self.val, self.LMAX = val, LMAX
        occ = [((1, 0), 0, "a"), ((1, 0), 0, "b")]
        if val:
            occ.append((val, 0, "a"))
        self.occ = occ
        self.eps = {o: mpm.mpf(-1) / (2 * o[0][0] ** 2) for o in occ}
        lmax_space = LMAX
        self.spaces = {}
        for l in range(lmax_space + 1):
            hyd = [1] if l == 0 else []
            if val and val[1] == l:
                hyd.append(val[0])
            self.spaces[l] = Space(l, hyd, N, rates)
        self.cache = {}

    # virtual radial sets for a given (l, m, spin)
    def virtuals(self, l, m, s):
        key = ("v", l, m, s)
        if key in self.cache:
            return self.cache[key]
        sp = self.spaces[l]
        cols = [sp.pseudo_C[:, c] for c in range(sp.pseudo_C.cols)]
        es = list(sp.pseudo_e)
        for n in sp.hyd:
            occupied = (n == 1 and l == 0) or (self.val == (n, l) and m == 0 and s == "a")
            if not occupied:
                cols.append(sp.hyd_vec(n))
                es.append(mpm.mpf(-1) / (2 * n * n))
        C = mpm.matrix(len(sp.funcs), len(cols))
        for c, col in enumerate(cols):
            for r in range(len(sp.funcs)):
                C[r, c] = col[r]
        self.cache[key] = (C, es)
        return C, es

    def Rmat(self, k, la, i, lb, j):
        """Matrix R^k(a i; b j) over basis funcs of spaces la, lb (D folded in), i, j occupied (n,l)."""
        key = ("R", k, la, i, lb, j)
        if key in self.cache:
            return self.cache[key]
        A, B = self.spaces[la], self.spaces[lb]
        ti, ni = hyd_terms(*i)
        tj, nj = hyd_terms(*j)
        M = mpm.matrix(len(A.funcs), len(B.funcs))
        for p, fp in enumerate(A.funcs):
            for q, fq in enumerate(B.funcs):
                M[p, q] = to_mpf(R_exact(k, fp, ti, fq, tj)) * A.D[p] * B.D[q] * ni * nj
        self.cache[key] = M
        return M

    def Rpseudo(self, k, la, ma, sa, i, lb, mb, sb, j):
        key = ("RP", k, la, ma, sa, i, lb, mb, sb, j)
        if key in self.cache:
            return self.cache[key]
        Ca, _ = self.virtuals(la, ma, sa)
        Cb, _ = self.virtuals(lb, mb, sb)
        out = Ca.T * self.Rmat(k, la, i, lb, j) * Cb
        self.cache[key] = out
        return out

    def amp(self, la, ma, sa, lb, mb, sb, oi, oj):
        """<ab|ij> as a matrix over the radial virtual sets of (la ma sa) and (lb mb sb)."""
        (i, mi, si), (j, mj, sj) = oi, oj
        Ca, _ = self.virtuals(la, ma, sa)
        Cb, _ = self.virtuals(lb, mb, sb)
        out = mpm.matrix(Ca.cols, Cb.cols)
        if sa != si or sb != sj or ma + mb != mi + mj:
            return out, False
        any_ = False
        for k in range(0, max(la, lb, i[1], j[1]) * 2 + 2):
            g = ck(k, la, ma, i[1], mi) * ck(k, j[1], mj, lb, mb)
            if g == 0:
                continue
            out += g * self.Rpseudo(k, la, ma, sa, i, lb, mb, sb, j)
            any_ = True
        return out, any_

    def E2(self):
        occ = self.occ
        byL = {}
        doubles_by_pair = {}
        # doubles: ordered (a, b) blocks; factor 1/2 for a<b
        for x in range(len(occ)):
            for y in range(x + 1, len(occ)):
                oi, oj = occ[x], occ[y]
                ei = self.eps[oi] + self.eps[oj]
                tot = mpm.mpf(0)
                for la in range(self.LMAX + 1):
                    for lb in range(self.LMAX + 1):
                        for ma in range(-la, la + 1):
                            mb = oi[1] + oj[1] - ma
                            if abs(mb) > lb:
                                continue
                            for sa in "ab":
                                for sb in "ab":
                                    d, d_ = self.amp(la, ma, sa, lb, mb, sb, oi, oj)
                                    e, e_ = self.amp(la, ma, sa, lb, mb, sb, oj, oi)
                                    if not (d_ or e_):
                                        continue
                                    A = d - e
                                    _, ea = self.virtuals(la, ma, sa)
                                    _, eb = self.virtuals(lb, mb, sb)
                                    s = mpm.mpf(0)
                                    for p in range(A.rows):
                                        for q in range(A.cols):
                                            if A[p, q] != 0:
                                                s += A[p, q] ** 2 / (ei - ea[p] - eb[q])
                                    s /= 2
                                    L = max(la, lb)
                                    byL[L] = byL.get(L, 0) + s
                                    tot += s
                doubles_by_pair[f"{x}{y}"] = tot
        # singles
        singles = mpm.mpf(0)
        for oi in occ:
            (i, mi, si) = oi
            for la in range(self.LMAX + 1):
                for ma in range(-la, la + 1):
                    Ca, ea = self.virtuals(la, ma, si)
                    Fv = mpm.matrix(Ca.cols, 1)
                    hit = False
                    for oj in occ:
                        if oj == oi:
                            continue
                        (j, mj, sj) = oj
                        f = self._single(la, ma, si, oi, oj)
                        if f is not None:
                            Fv += f
                            hit = True
                    if not hit:
                        continue
                    for p in range(Ca.cols):
                        # |F| below 1e-50 is a structural zero left as rounding noise
                        # (e.g. 3s -> 3p over a closed core); its term is < 1e-90
                        if abs(Fv[p]) > mpm.mpf(10) ** -50:
                            den = self.eps[oi] - ea[p]
                            assert abs(den) > mpm.mpf(10) ** -30, "degenerate single"
                            singles += Fv[p] ** 2 / den
        return byL, singles, doubles_by_pair

    def _single(self, la, ma, sa, oi, oj):
        """<a j||i j> vector over a's virtual radials."""
        (i, mi, si), (j, mj, sj) = oi, oj
        Ca, _ = self.virtuals(la, ma, sa)
        out = mpm.matrix(Ca.cols, 1)
        hit = False
        tj, nj = hyd_terms(*j)
        # direct <a j|i j>: spins sa = si (given), j with j
        if sa == si and ma == mi:
            for k in range(0, 2 * max(la, i[1], j[1]) + 2):
                g = ck(k, la, ma, i[1], mi) * ck(k, j[1], mj, j[1], mj)
                if g != 0:
                    out += g * (Ca.T * self._Rvec(k, la, i, j, j))
                    hit = True
        # exchange <a j|j i> = sum_k c^k(la ma; lj mj) c^k(li mi; lj mj) R^k(a j; j i)
        if sa == sj == si and ma == mi:
            for k in range(0, 2 * max(la, i[1], j[1]) + 2):
                g = ck(k, la, ma, j[1], mj) * ck(k, i[1], mi, j[1], mj)
                if g != 0:
                    out -= g * (Ca.T * self._Rvec(k, la, j, j, i))
                    hit = True
        return out if hit else None

    def _Rvec(self, k, la, x, y, z):
        """vector over basis of space la: R^k(phi_p x; y z) = int int phi_p x (1) y z (2)."""
        key = ("Rv", k, la, x, y, z)
        if key in self.cache:
            return self.cache[key]
        A = self.spaces[la]
        tx, nx = hyd_terms(*x)
        ty, ny = hyd_terms(*y)
        tz, nz = hyd_terms(*z)
        v = mpm.matrix(len(A.funcs), 1)
        fyz = mul(ty, tz)
        for p, fp in enumerate(A.funcs):
            v[p] = to_mpf(slater(k, mul(fp, tx), fyz)) * A.D[p] * nx * ny * nz
        self.cache[key] = v
        return v


def schwartz(byL, LMAX, power=4):
    last = byL[LMAX]
    tail = last * mpm.zeta(power, LMAX + mpm.mpf(3) / 2) * (LMAX + mpm.mpf(1) / 2) ** power
    return tail


def run(val, N, rates, LMAX):
    t = time.time()
    S = System(val, N, rates, LMAX)
    byL, singles, pairs = S.E2()
    trunc = sum(byL.values()) + singles
    tail = schwartz(byL, LMAX)
    LOG(f"  val={val} N={N} rates={rates} LMAX={LMAX}: trunc={mpm.nstr(trunc, 12)} "
        f"tail={mpm.nstr(tail, 6)} ({time.time()-t:.0f}s)")
    return {
        "val": val, "N": N, "rates": [str(r) for r in rates], "LMAX": LMAX,
        "byL": {L: byL[L] for L in sorted(byL)}, "singles": singles, "pairs": pairs,
        "truncated": trunc, "tail": tail, "extrapolated": trunc + tail,
        "dropped": {l: S.spaces[l].dropped for l in S.spaces},
    }


LEVELS = [(2, 0), (2, 1), (3, 0), (3, 1), (3, 2), (4, 0), (4, 1), (4, 2), (4, 3)]
SEQUENCE = [("Li I", "Li_I", 3), ("Be II", "Be_II", 4), ("B III", "B_III", 5), ("C IV", "C_IV", 6),
            ("N V", "N_V", 7), ("O VI", "O_VI", 8), ("F VII", "F_VII", 9), ("Ne VIII", "Ne_VIII", 10)]


def rates_for(n):
    return sorted({Fr(2), Fr(1, 2), Fr(1, n)}, reverse=True)


def delta_e2(args):
    val, N, L = args
    rates = rates_for(val[0])
    core = run(None, N, rates, L)
    v = run(val, N, rates, L)
    return val, N, L, core, v


def s(x, d=15):
    return mpm.nstr(x, d)


def main():
    from multiprocessing import Pool
    quick = "--quick" in sys.argv
    settings = [(10, 4), (14, 6)] if quick else [(12, 6), (16, 8)]
    jobs = [(v, N, L) for v in LEVELS for (N, L) in settings]
    with Pool(4) as pool:
        res = pool.map(delta_e2, jobs)
    table = {}
    for val, N, L, core, v in res:
        table.setdefault(val, {})[(N, L)] = (core, v)
    w = {
        "preregistration": "computations/probes/one_valence_second_order/PREREGISTRATION.md",
        "measured_inputs_in_model": "none",
        "method": "RS second order on |1s a 1s b nl0 a>, Z=1 hydrogenic H0; virtuals "
                  "r^(l+1+p) e^(-zeta r), zeta in {2, 1/2, 1/n}, occupied radials projected; "
                  "exact rational integrals; mpmath 80 dps; Schwartz (L+1/2)^-4 tail on max(l_a,l_b)",
        "settings": [{"N_per_rate": N, "LMAX": L} for N, L in settings],
        "validation": {},
        "delta_E2": {},
    }
    best = settings[-1]
    for val in LEVELS:
        lab = f"{val[0]}{L_LETTER[val[1]]}"
        row = {}
        for (N, L) in settings:
            core, v = table[val][(N, L)]
            row[f"N{N}_L{L}"] = {
                "E2_core_extrap": s(core["extrapolated"]), "E2_val_extrap": s(v["extrapolated"]),
                "delta_E2_truncated": s(v["truncated"] - core["truncated"]),
                "delta_E2_extrapolated": s(v["extrapolated"] - core["extrapolated"]),
                "rates": v["rates"],
            }
        c1, v1 = table[val][settings[0]]
        c2, v2 = table[val][best]
        d1 = v1["extrapolated"] - c1["extrapolated"]
        d2 = v2["extrapolated"] - c2["extrapolated"]
        row["value"] = s(d2)
        row["spread_between_settings"] = s(abs(d2 - d1), 3)
        w["delta_E2"][lab] = row
    c, v = table[(2, 0)][best]
    w["validation"] = {
        "He_like_B2": {"computed": s(c["extrapolated"]), "cited": s(B2_HE),
                       "diff": s(c["extrapolated"] - B2_HE, 3)},
        "delta_E2_2s": {"computed": s(v["extrapolated"] - c["extrapolated"]),
                        "cited": s(B2_LI_2S - B2_HE),
                        "diff": s(v["extrapolated"] - c["extrapolated"] - (B2_LI_2S - B2_HE), 3)},
        "source": "Turbiner, Lopez Vieyra, Olivares-Pilon, arXiv:1707.07547 (citation only)",
    }
    gate = all(abs(mpm.mpf(x["diff"])) < mpm.mpf("1e-4") for x in
               (w["validation"]["He_like_B2"], w["validation"]["delta_E2_2s"]))
    w["validation"]["gate_passed"] = gate
    # comparison (boundary only)
    hartree_cm = mpm.mpf(json.load(open(CODATA))["hartree-inverse-meter-relationship"]["value"]) / 100
    w["comparison"] = []
    if gate:
        for name, stem, Z in SEQUENCE:
            limit, obs = observed(stem, "1s2")
            rows = []
            for val in LEVELS:
                if val not in obs:
                    continue
                n, l = val
                C = C_coeff(CORE_1s, val)
                ip1 = -to_mpf(Fr(-Z * Z, 2 * n * n) + Z * C)
                d2 = mpm.mpf(w["delta_E2"][f"{n}{L_LETTER[l]}"]["value"])
                ip2 = ip1 - d2
                ipo = to_mpf(limit - obs[val]) / hartree_cm
                zion = Z - 2
                rows.append({
                    "level": f"{n}{L_LETTER[l]}", "IP_obs": s(ipo, 10),
                    "IP_first_order": s(ip1, 10), "IP_second_order": s(ip2, 10),
                    "residual_after_second": s(ipo - ip2, 6),
                    "rel_error_first_pct": s(100 * (ip1 - ipo) / ipo, 5),
                    "rel_error_second_pct": s(100 * (ip2 - ipo) / ipo, 5),
                    "Z_times_residual": s(Z * (ipo - ip2), 6),
                    "delta_obs": s(n - zion / mpm.sqrt(2 * ipo), 5),
                    "delta_second_order": s(n - zion / mpm.sqrt(2 * ip2), 5),
                })
            w["comparison"].append({"spectrum": name, "Z": Z, "levels": rows})
    print(json.dumps(w, indent=1, default=_mpf_strict_json_default))
    if "--write" in sys.argv:
        WITNESS.write_text(json.dumps(q0_stamped(w, "independent", "atomic problem at classical coupling; the producer never reads q0"), indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
