#!/usr/bin/env python3
"""C5.4b of the certified H2+ chain (issue 14736): certificates that hold for EVERY R in a cell [R0, R1].

Exact rational arithmetic. On a cell with centre Rc and width h, write R = Rc + (h/2) t, t in [-1, 1].
  trial     psi(t) = sum_k t^k psi_k: the coefficient vectors of rational node trials (C5.1 inverse
            iteration, fixed exponent a, normalised to c_00 = 1) interpolated exactly in t; e(t) the
            interpolated Rayleigh quotients. Any trial family is valid; interpolation only chooses it.
  residual  R^2 (H - e) psi = e^{-a xi} M(t) / w with M polynomial in t (R^2 H is polynomial in R).
            In the Chebyshev basis M(t) = sum_k T_k(t) M_k, |T_k| <= 1, so for every t
                |R^2 (H - e) psi| <= sum_k |M_k|,   each |M_k|^2 one log integral (certified_logmoments).
            Likewise |psi(t)|^2 >= d_0 - sum_{k>=1} |d_k| from the Chebyshev coefficients d_k of the
            exact polynomial |psi(t)|^2. So v := |(H - e)psi|^2/|psi|^2 <= (sum |M_k|)^2 / (R0^4 nrm_lo).
  gap       f_ij is non-increasing in p and non-decreasing in R (the radial form carries +2R xi), and the
            level beta sits at p(R) = R sqrt(-beta/2) >= p0 := R0 sqrt(-beta/2) (rounded down). So
            f(p(R), R) <= f(p0, R1): one separation certificate at (p0, R1) covers the cell.
  closeness for every R in the cell, with eta the Rayleigh quotient, |eta - e| <= sqrt(v); the variance
            about eta is <= v, so t_gap = beta - e - sqrt(v) and the C5.1 bounds hold uniformly.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certify_c5_residual as C5  # noqa: E402
import certified_separated as CS  # noqa: E402
import certified_logmoments as LM  # noqa: E402
from certify_c5_expect import sqrt_up  # noqa: E402
from certify_c5_dboc import ii, h_apply, pmul, padd, sc, W, XI  # noqa: E402
from certified_ritz import xi_moment  # noqa: E402
import certified_exponent as AD  # noqa: E402  (exponent(R) only)

# cos((2m+1) pi / 16), m = 0..7, rounded: interpolation nodes (any distinct nodes are valid)
NODES = [F(98079, 100000), F(83147, 100000), F(55557, 100000), F(19509, 100000),
         F(-19509, 100000), F(-55557, 100000), F(-83147, 100000), F(-98079, 100000)]


def inv_w(P, a):
    """C5.1 inv_w with the closed-form log moments."""
    A, B = {}, {}
    for (p, r), v in P.items():
        if not v:
            continue
        k = r // 2
        A[p + 2 * k] = A.get(p + 2 * k, 0) + v
        for m in range(k):
            B[p + 2 * (k - 1 - m)] = B.get(p + 2 * (k - 1 - m), 0) - v * F(2, 2 * m + 1)
    Avec = [A.get(i, F(0)) for i in range(max(A) + 1)] if A else [F(0)]
    return LM.logint(Avec, 2 * a) + sum(v * xi_moment(p, a) for p, v in B.items())


def interp(ts, vals):
    """Exact Lagrange interpolation: monomial coefficients in t of the polynomial through (ts, vals)."""
    n = len(ts)
    out = [F(0)] * n
    for i, ti in enumerate(ts):
        basis = [F(1)]
        den = F(1)
        for j, tj in enumerate(ts):
            if j == i:
                continue
            basis = [F(0)] + basis
            for k in range(len(basis) - 1):
                basis[k] -= tj * basis[k + 1]
            den *= ti - tj
        for k in range(n):
            out[k] += vals[i] * basis[k] / den
    return out


def mono_to_cheb(c):
    """Monomial coefficients in t -> Chebyshev coefficients (works for scalar or dict-valued c)."""
    n = len(c)
    out = [None] * n

    def add(k, v):
        out[k] = v if out[k] is None else (padd(out[k], v) if isinstance(v, dict) else out[k] + v)

    for m, cm in enumerate(c):
        # t^m = 2^{1-m} sum_{k=0}^{floor(m/2)} C(m,k) T_{m-2k}, halving the T_0 term
        for k in range(m // 2 + 1):
            coef = F(LM._fact(m) // (LM._fact(k) * LM._fact(m - k)), 2 ** (m - 1)) if m else F(1)
            if m and m - 2 * k == 0:
                coef /= 2
            add(m - 2 * k, sc(cm, coef) if isinstance(cm, dict) else cm * coef)
    return [x if x is not None else ({} if isinstance(c[0], dict) else F(0)) for x in out]


class TPoly:
    """Polynomial in t with (xi, eta)-polynomial coefficients: list index = power of t."""

    def __init__(self, cs):
        self.c = list(cs)

    def __add__(s, o):
        n = max(len(s.c), len(o.c))
        return TPoly([padd(s.c[k] if k < len(s.c) else {}, o.c[k] if k < len(o.c) else {}) for k in range(n)])

    def __mul__(s, o):
        if isinstance(o, TPoly):
            out = [{} for _ in range(len(s.c) + len(o.c) - 1)]
            for i, x in enumerate(s.c):
                for j, y in enumerate(o.c):
                    out[i + j] = padd(out[i + j], pmul(x, y))
            return TPoly(out)
        return TPoly([pmul(x, o) for x in s.c])

    def scale_t(s, scal):
        """Multiply by a scalar polynomial in t given as a list of rationals."""
        out = [{} for _ in range(len(s.c) + len(scal) - 1)]
        for i, x in enumerate(s.c):
            for j, y in enumerate(scal):
                if y:
                    out[i + j] = padd(out[i + j], sc(x, y))
        return TPoly(out)

    def map(s, f):
        return TPoly([f(x) for x in s.c])


def node_shift(R):
    pts = _c2_points()
    Rn = min(pts, key=lambda r: abs(r - R))
    return F(pts[Rn]["U_lo"]) - 1 / Rn


@lru_cache(maxsize=None)
def _c2_points():
    out = {}
    for l in (HERE / "c2-points.jsonl").read_text().splitlines():
        if l.strip():
            d = json.loads(l)
            out[F(d["R"])] = d
    return out


def cell_trial(R0, R1, I_=13, J_=6):
    R0, R1 = F(R0), F(R1)
    Rc, hh = (R0 + R1) / 2, (R1 - R0) / 2
    a = AD.exponent(Rc)
    vecs, es = [], []
    for tm in NODES:
        R = Rc + hh * tm
        psi = C5.trial(R, a, I_, J_, node_shift(R))
        c00 = psi[(0, 0)]
        psi = {k: v / c00 for k, v in psi.items()}
        PW = pmul(pmul(psi, psi), W)
        nrm = ii(PW, a)
        rq = ii(pmul(psi, h_apply(R, a, psi)), a) / nrm
        vecs.append(psi)
        es.append(F(round(rq * 2 ** 80), 2 ** 80))
    keys = sorted(vecs[0])
    coef = {k: interp(NODES, [v[k] for v in vecs]) for k in keys}
    psi_t = TPoly([{k: coef[k][n] for k in keys} for n in range(len(NODES))])
    e_t = interp(NODES, es)
    return {"R0": R0, "R1": R1, "Rc": Rc, "hh": hh, "a": a, "psi": psi_t, "e": e_t}


def r2H_minus_e(C):
    """M(t) with R^2 (H - e) psi = e^{-a xi} M / w, R = Rc + hh t."""
    Rc, hh, a = C["Rc"], C["hh"], C["a"]
    Rt = [Rc, hh]
    R2 = [Rc * Rc, 2 * Rc * hh, hh * hh]
    # h_apply = -(2/R^2) K psi - (4/R) xi psi; R^2 h_apply = -2 K psi - 4 R xi psi
    kin = C["psi"].map(lambda P: sc(padd(h_apply(F(1), a, P), sc(pmul(XI, P), 4)), F(1)))   # at R = 1: -2K psi - 4 xi psi + 4 xi psi
    pot = C["psi"].map(lambda P: sc(pmul(XI, P), -4)).scale_t(Rt)
    e_part = C["psi"].map(lambda P: pmul(W, P)).scale_t([-x for x in _pmul_scalar(R2, C["e"])])
    return kin + pot + e_part


def _pmul_scalar(p, q):
    out = [F(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i + j] += x * y
    return out


def scalar_cheb_lower(c):
    d = mono_to_cheb(c)
    return d[0] - sum(abs(x) for x in d[1:])


def norm_lower(C):
    """Lower bound on |psi(t)|^2 (ii units) over the cell."""
    a = C["a"]
    P = C["psi"]
    n = len(P.c)
    q = [F(0)] * (2 * n - 1)
    for i in range(n):
        for j in range(n):
            q[i + j] += ii(pmul(pmul(P.c[i], P.c[j]), W), a)
    return scalar_cheb_lower(q), q


def gap_cell(R0, R1, beta, N_rad=14, N_ang=12):
    """Prove: for every R in [R0, R1], no excited Sigma_g level lies below beta."""
    R0, R1, beta = F(R0), F(R1), F(beta)
    # p0 <= R0 sqrt(-beta/2), rational, rounded down
    x = -beta / 2 * R0 * R0
    p0 = 1 / sqrt_up(1 / x)
    p0 = F((p0.numerator * 10 ** 12) // p0.denominator, 10 ** 12)
    assert p0 * p0 <= x
    Ma, Ga, Ka, ca = CS.angular(p0, N_ang)
    # b scaled to p0 first (what certifies for R >= 1), then fixed b for small R, where the
    # radial bound needs a faster weight than e^{-p0 t} (diagnosed 2026-12-20 on [0.6, 1]).
    bs = [max(F(1, 8), F(round(bfac * p0 * 8), 8)) for bfac in (F(1), F(4, 3), F(2, 3), F(1, 2))]
    bs += [b for b in (F(1), F(5, 4), F(3, 2), F(2)) if b not in bs]
    for b in bs:
        Mr, Gr, Kr, cr = CS.radial(R1, p0, b, N_rad)

        def ok(first_rad, first_ang):
            lo, hi = F(-400), F(400)
            test_ang = (lambda y: CS.top_below(Ma, Ga, Ka, ca, y)) if first_ang else (lambda y: C5.second_below(Ma, Ga, Ka, ca, y))
            test_rad = (lambda y: CS.top_below(Mr, Gr, Kr, cr, y)) if first_rad else (lambda y: C5.second_below(Mr, Gr, Kr, cr, y))
            m = CS._halve_upper(test_ang, lo, hi, 60)
            return test_ang(m) and test_rad(-m)
        if ok(True, False) and ok(False, True):
            return {"p0": str(p0), "b": str(b)}
    return None


def residual_cell(C):
    """Upper bound on v = |(H - e) psi|^2 / |psi|^2, uniformly over the cell; and the norm data."""
    M = r2H_minus_e(C)
    Mc = mono_to_cheb(M.c)
    norms = [sqrt_up(inv_w(pmul(m, m), C["a"]).hi) if m else F(0) for m in Mc]
    nrm_lo, nrm_poly = norm_lower(C)
    assert nrm_lo > 0
    v = (sum(norms)) ** 2 / (C["R0"] ** 4 * nrm_lo)
    return v, {"cheb_norms": norms, "nrm_lo": nrm_lo, "nrm_poly": nrm_poly}


if __name__ == "__main__":
    import time
    import mpmath as mp
    t0 = time.time()
    R0, R1, beta = F(sys.argv[1]), F(sys.argv[2]), F(sys.argv[3])
    C = cell_trial(R0, R1)
    print("trial", round(time.time() - t0), flush=True)
    v, info = residual_cell(C)
    q = lambda x: mp.nstr(mp.mpf(x.numerator) / x.denominator, 5)
    print("v <=", q(v), "cheb norms", [q(x) for x in info["cheb_norms"]], round(time.time() - t0), flush=True)
    g = gap_cell(R0, R1, beta)
    print("gap", g, round(time.time() - t0))
