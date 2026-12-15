#!/usr/bin/env python3
"""C3 lower bounds for the certified H2+ chain (issue 14736): Kato-Temple with an exactly solvable gap bound.

Exact rational arithmetic. Proved here, for N = 0, 1, 2 and v = 0, 1, 2:  lo_{N,v} <= lambda_{N,v} <= up_{N,v}
for the Born-Oppenheimer radial operator H = -1/(2mu) d^2/dR^2 + U(R) + N(N+1)/(2 mu R^2) on (0, inf), Dirichlet at 0.

1. Comparison: U >= U~, where U~ = U_lo (C2 envelope) on the certified range [R_first, R_last];
   U~ = 1/R - 2 for R < R_first (E_el >= -2: split the kinetic energy in halves, each half with one Coulomb
   centre is a hydrogen problem with ground energy -1);
   U~ = E_el,lo(R_last) for R > R_last (E_el(R) is non-decreasing in R: Lieb and Simon, J. Phys. B 11 (1978)
   L537, cited; and 1/R > 0).  So lambda_k(H) >= lambda_k(H~), H~ = T + U~ + rotational term.
2. Gap: a Morse potential M(R) = c + D (1 - exp(-a (R - Re)))^2 with M <= U~ on (0, inf) is checked cell by cell
   (exp bounded by Taylor polynomials with remainder). Extending to the whole line by M on (-inf, 0] only
   lowers the levels, so lambda_k(H~) >= E_k(Morse) = c + (a^2/(2mu)) (2 L (k+1/2) - (k+1/2)^2), with
   D = L^2 a^2/(2 mu); a, L rational make E_k rational. The rotational term is >= 0, so this holds for every N.
3. Kato-Temple: for a trial chi in the domain (C1, chi'' piecewise polynomial, support [a, b]) with
   eta = <chi,H~chi>/<chi,chi>, var = <H~chi,H~chi>/<chi,chi> - eta^2, alpha >= lambda_{k-1} (C3 upper bound),
   beta <= lambda_{k+1} (Morse), and [eta - s, eta + s] inside (alpha, beta) for s^2 >= var, the one eigenvalue
   in (alpha, beta) is lambda_k and lambda_k >= eta - var/(beta - eta).  Every quantity is an exact rational
   because chi = R^2 phi makes chi U_lo, chi U_lo^2 ... polynomials on each cell.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certify_c3_levels as C3  # noqa: E402
import certify_c2_envelope as ENV  # noqa: E402

MU = C3.MU
# Morse comparison parameters (any rational choice is valid if the cell check passes)
M_RE, M_A, M_L = F(99, 50), F(9, 10), F(25, 2)
M_D = M_L ** 2 * M_A ** 2 / (2 * MU)
M_C = F(-60350, 100000)
RND = 2 ** 128


def rdown(x):
    return F((x.numerator * RND) // x.denominator, RND)


def rup(x):
    return F(-((-x.numerator * RND) // x.denominator), RND)


def _taylor(y, K=40):
    s, t = F(0), F(1)
    for n in range(K + 1):
        s += t
        t = t * y / (n + 1)
    return s, t                     # partial sum S_K and the next term y^(K+1)/(K+1)!


_E = None


def exp_bounds(x):
    """Rational lo <= e^x <= hi."""
    global _E
    if _E is None:
        s, t = _taylor(F(1))
        _E = (rdown(s), rup(s + 3 * t))
    if x < 0:
        lo, hi = exp_bounds(-x)
        return rdown(1 / hi), rup(1 / lo)
    n = x.numerator // x.denominator
    f = x - n
    s, t = _taylor(f)
    lo, hi = s, s + 3 * t           # e^f <= S_K + f^(K+1) e^f/(K+1)!, f < 1, e < 3
    return rdown(lo * _E[0] ** n), rup(hi * _E[1] ** n)


def morse_hi(R):
    """Upper bound of M(R)."""
    zl, zh = exp_bounds(-M_A * (R - M_RE))
    w = max((1 - zl) ** 2, (1 - zh) ** 2) if not zl <= 1 <= zh else max((1 - zl) ** 2, (1 - zh) ** 2)
    return M_C + M_D * w


def morse_levels(n):
    return [M_C + M_A ** 2 / (2 * MU) * (2 * M_L * (k + F(1, 2)) - (k + F(1, 2)) ** 2) for k in range(n)]


def qmin(a, b, x0, x1):
    """Exact minimum of a x^2 + b x on [x0, x1]."""
    cand = [x0, x1]
    if a > 0 and x0 < -b / (2 * a) < x1:
        cand.append(-b / (2 * a))
    return min(a * x * x + b * x for x in cand)


def check_morse():
    """M <= U~ on (0, inf), cell by cell. M is monotone on each side of Re, so its max on a cell is at an end."""
    pts = ENV.load()                                   # (R, (h_lo, h_hi)) with h = R^2 E_el
    Rs = [R for R, _ in pts]
    # contiguous certified range
    cs = ENV.cells(pts)
    R_first, R_last = Rs[0], Rs[-1]
    worst = None
    for R0, R1, (A, B), _ in cs:
        ulo = qmin(A, B + 1, 1 / R1, 1 / R0)             # U_lo = A x^2 + (B+1) x with x = 1/R
        m = max(morse_hi(R0), morse_hi(R1))
        gap = ulo - m
        if worst is None or gap < worst[0]:
            worst = (gap, R0, R1)
        if gap <= 0:
            return False, worst, R_first, R_last
    # R < R_first: U >= 1/R - 2. Cells of width 1/100 down to 1/5; below 1/5, 1/R - 2 >= 3 >= M(0).
    x = F(1, 5)
    m0 = M_C + M_D * (exp_bounds(M_A * M_RE)[1] - 1) ** 2
    ok = 3 >= m0
    while x < R_first:
        x1 = min(x + F(1, 100), R_first)
        ok = ok and (1 / x1 - 2 > max(morse_hi(x), morse_hi(x1)))
        x = x1
    # R > R_last: U >= E_el,lo(R_last) (Lieb-Simon), and M < c + D
    e_last = pts[-1][1][0] / (R_last * R_last)
    ok = ok and e_last > M_C + M_D
    return ok, worst, R_first, R_last


# ---------- Kato-Temple -------------------------------------------------------------------------------------
GRID = 2 ** 160


def _g(x):
    """Round to the 2^-160 grid: the factorisation below only chooses trial vectors, so it need not be exact."""
    return F(round(x * GRID), GRID)


def ldl(H, S, n, sigma):
    """Banded LDL^T of H - sigma S on a 2^-160 grid (rows of dicts, upper part); returns (L, D).
    Used only for inverse iteration; the inertia certificate is the exact C3.negatives."""
    W = [dict() for _ in range(n)]
    for i in range(n):
        for j in set(H[i]) | set(S[i]):
            W[i][j] = _g(H[i].get(j, 0) - sigma * S[i].get(j, 0))
    L = [dict() for _ in range(n)]                 # L[i][k] for k < i
    D = [None] * n
    for k in range(n):
        d = W[k][k]
        D[k] = d
        row = {j: v for j, v in W[k].items() if j > k}
        for i, vi in row.items():
            L[i][k] = _g(vi / d)
            for j, vj in row.items():
                if j >= i:
                    W[i][j] = _g(W[i].get(j, 0) - L[i][k] * vj)
    return L, D


def ldl_solve(L, D, n, rhs):
    y = list(rhs)
    for i in range(n):
        y[i] -= sum(l * y[k] for k, l in L[i].items())
    x = [_g(y[i] / D[i]) for i in range(n)]
    up = [dict() for _ in range(n)]
    for i in range(n):
        for k, l in L[i].items():
            up[k][i] = l
    for i in reversed(range(n)):
        x[i] -= sum(l * x[j] for j, l in up[i].items())
    return x


def smul(S, n, x):
    y = [F(0)] * n
    for i in range(n):
        for j, v in S[i].items():
            y[i] += v * x[j]
            if j != i:
                y[j] += v * x[i]
    return y


def inverse_iteration(H, S, n, shift, iters=6):
    """Trial vector near the shift by exact inverse iteration, each iterate rounded to a 2^-64 grid
    (any trial vector is valid; rounding only keeps the numbers short)."""
    L, D = ldl(H, S, n, shift)
    x = [F(1)] * n
    for _ in range(iters):
        x = ldl_solve(L, D, n, smul(S, n, x))
        m = max(abs(t) for t in x)
        x = [F(round(t / m * 2 ** 64), 2 ** 64) for t in x]
    return x


def ritz_vectors(N, shifts, which="lo"):
    cells = C3.envelope(which)
    H, S, n = C3.assemble(cells, N)
    emap = C3.assemble.emap
    vecs = [inverse_iteration(H, S, n, sh) for sh in shifts]
    return cells, emap, vecs, (H, S, n)


def P(p):
    return list(p)


def antider(p):
    return [F(0)] + [a / (i + 1) for i, a in enumerate(p)]


def peval(p, t):
    s = F(0)
    for a in reversed(p):
        s = s * t + a
    return s


def temple_moments(cells, emap, vec, N):
    """Exact <chi,chi>, <chi,H chi>, <H chi,H chi> for chi = R^2 phi, phi = sum vec_i * basis_i, with U = U_lo."""
    rot = F(N * (N + 1)) / (2 * MU)
    nrm = num = sq = F(0)
    ci = 0
    for e0, funcs, red in emap:
        h = C3.HE
        phi = [F(0)]
        for f, r in zip(funcs, red):
            if r is not None and vec[r]:
                phi = C3.padd(phi, C3.pscale(f, vec[r]))
        Rt = [e0, h]
        R2 = C3.pmul(Rt, Rt)
        chi = C3.pmul(R2, phi)
        d2 = C3.pscale(C3.pder(C3.pder(chi)), 1 / (h * h))
        g = C3.padd(C3.padd(C3.pscale(d2, -1 / (2 * MU)), C3.pscale(phi, rot)), C3.pmul(Rt, phi))
        # on a cell: H chi = g + A phi + B R phi  (since chi U_lo = (A + B R) phi + R phi)
        Rphi = C3.pmul(Rt, phi)
        prods = {"cc": C3.pmul(chi, chi), "cg": C3.pmul(chi, g), "cp": C3.pmul(chi, phi), "cr": C3.pmul(chi, Rphi),
                 "gg": C3.pmul(g, g), "gp": C3.pmul(g, phi), "gr": C3.pmul(g, Rphi), "pp": C3.pmul(phi, phi),
                 "pr": C3.pmul(phi, Rphi), "rr": C3.pmul(Rphi, Rphi)}
        anti = {k: antider(v) for k, v in prods.items()}
        while ci < len(cells) and cells[ci][1] <= e0 + h:
            R0, R1, A, B = cells[ci]
            t0, t1 = (R0 - e0) / h, (R1 - e0) / h
            I = {k: h * (peval(v, t1) - peval(v, t0)) for k, v in anti.items()}
            nrm += I["cc"]
            num += I["cg"] + A * I["cp"] + B * I["cr"]
            sq += I["gg"] + 2 * A * I["gp"] + 2 * B * I["gr"] + A * A * I["pp"] + 2 * A * B * I["pr"] + B * B * I["rr"]
            ci += 1
    return nrm, num, sq


def sqrt_up(x):
    """Rational s with s^2 >= x >= 0."""
    if x <= 0:
        return F(0)
    s = F(str(mp.nstr(mp.sqrt(mp.mpf(x.numerator) / x.denominator), 20))) * F(1001, 1000)
    assert s * s >= x
    return s


def lower_bounds(N, ups, beta_list, shifts):
    cells, emap, vecs, _ = ritz_vectors(N, shifts)
    out = []
    for k, v in enumerate(vecs):
        nrm, num, sq = temple_moments(cells, emap, v, N)
        eta = num / nrm
        var = sq / nrm - eta * eta
        assert var >= 0
        beta = beta_list[k + 1]
        alpha = ups[k - 1] if k else None
        s = sqrt_up(var)
        assert eta + s < beta, (N, k, "beta")
        if alpha is not None:
            assert alpha < eta - s, (N, k, "alpha")
        lo = eta - var / (beta - eta)
        out.append({"lo": rdown(lo), "eta": eta, "var": var})
    return out


if __name__ == "__main__":
    sys.set_int_max_str_digits(0)
    t0 = time.time()
    ok, worst, Rf, Rl = check_morse()
    q = lambda x: mp.nstr(mp.mpf(x.numerator) / x.denominator, 6)
    print("morse", ok, q(worst[0]), q(worst[1]), "range", q(Rf), q(Rl), flush=True)
