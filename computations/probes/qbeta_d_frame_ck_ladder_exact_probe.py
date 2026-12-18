#!/usr/bin/env python3
"""Exact D-frame c_k ladder of the scored Q_beta, with every rung beyond N = 0.

Bean ``qou-cds1`` (S1: re-derive the Q_beta c_k ladder under D), red-team
``docs/audits/2026-12-04-gg-derivation-chain-red-team.md`` item 9 / gap 8 and
``2026-12-04-gg-red-team/E-archimedean-qbeta.md`` row 15 ("c_k ladder TRUNCATED at
N = 0").  Audit: ``docs/audits/2026-12-04-qbeta-d-frame-ck-ladder-exact.md``.

What the scored D-frame chain is
--------------------------------
The dashboard scores (``per_observable_100x_status.py``, owner D1 = A, 2026-11-20)

    Q_beta = |eps_flavour(V^3)| * E0_tower,
    eps_flavour(V^3) = (q^2 - 1) P(q) / (q^4 (q^2 + 1)^3)     (FlavourWeightSplit.epsFlavour_V3_eq)
    P(q) = q^12 - 3q^10 + 3q^8 - 5q^6 + 3q^4 - 3q^2 + 1
    E0 = m_e (q^4 + 1) / (q^2 (q^2 - 1)) / (1 - hbar_q^2),  hbar_q = 1 - 1/q
    (canonical U-1 class unit, owner ruling 2026-12-04, ``qbeta_e0.canonical``).

Apart from the CAL-1 unit m_e, every factor is a rational function of q.  With
``x = hbar_q`` (so q = 1/(1 - x), a rational change of variable) the whole row is

    Q_beta / m_e = R(x) = Pt(x) ((1 - x)^4 + 1) / ((1 - x)^5 (1 + x) (x^2 - 2x + 2)^3),
    Pt(x) = -(1 - x)^12 P(1/(1 - x)),

an element of Z[1/2][[x]] with R(0) = 3/4.

What this probe derives (no target value is used anywhere)
----------------------------------------------------------
1. The rung decomposition  R(x) = (3/4) * prod_{k>=1} (1 + c_k x^k).  The c_k are
   the UNIQUE such coefficients, computed by the division-free recursion
   c_n = [x^n] ( (4/3) R(x) / prod_{k<n} (1 + c_k x^k) ).  No factorial and no 1/k
   enters (the log / Witt route divides by k; it is used only as a cross-check).
   All c_k are exact rationals with denominators dividing a power of 6.
2. The additive (Witt) exponents  (4/3) R = prod_k (1 - x^k)^(-a_k).  The ruled
   tower factor 1/(1 - x^2) is EXACTLY one Witt rung: a_2 += 1, nothing else.  So
   the flavour ladder and the tower rung separate cleanly.  (The tower factor itself
   is the mass-tower sibling's derivation, bean qou-y3bm; this probe only shows
   where it sits on the ladder.)
3. The one archimedean step: q0 enters as the located rational cut [lo, hi] of
   ``probes/q0-80dps-anchor-roundtrip.witness.json`` (width 1e-85).  Every partial
   product and the tail are evaluated on that cut in exact rationals, with a
   rigorous Lipschitz bound for the cut width.  Nothing after q0 is archimedean.
4. The tail after N rungs, T_N = R / ((3/4) prod_{k<=N}(1 + c_k x^k)) - 1, as a cut.
5. The growth rate of c_k, measured: |c_k|^(1/k) tends to 1/x*, x* = 0.3644... the
   smallest zero of R, which is the first q > 1 where eps_flavour(V^3) changes sign
   (q* = 1/(1 - x*) = 1.5733...).  This is a measurement, not a theorem.

What it does NOT claim
----------------------
* The full product IS the scored closed form, so the ladder cannot move Q_beta.
  The -55.3 % miss is C1 / E0 (red-team gaps 1 and 2), not truncation.
* Nothing here is the C-frame ladder ``cos(alpha - u/2)(1 - u^2) prod(...)``.  That
  ansatz is pruned under D (bean qou-cds1, PR #5210).  The D-frame scored form has
  no phase factor at all; rung 1 is c_1 = -1.
* The dashboard field ``ladder_on_admissible_base_exists`` means a ladder that
  CLOSES THE GAP on an admissible base.  That stays false.  This probe does not
  touch the dashboard.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction as Fr
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMPUTE = HERE.parent
sys.path.insert(0, str(COMPUTE))
import _path_bridge  # noqa: E402, F401

from _precision import set_compute_dps, fmt_datum  # noqa: E402
set_compute_dps(85)
from witness_base import WitnessBuilder  # noqa: E402
from codata_2022_source import M_E_MEV  # noqa: E402

N_RUNGS = 40          # exact rungs computed
N_SHOW = 14           # rungs listed in the witness as fractions
Q0_WITNESS = HERE / "q0-80dps-anchor-roundtrip.witness.json"
SCORED_WITNESS = COMPUTE / "per-observable-100x-status.witness.json"

# ---------------------------------------------------------------- polynomials
# A polynomial is a list of Fractions, index = power of x.


def padd(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n)]


def pmul(a, b):
    out = [Fr(0)] * (len(a) + len(b) - 1)
    for i, ai in enumerate(a):
        if ai:
            for j, bj in enumerate(b):
                out[i + j] += ai * bj
    return out


def ppow(a, n):
    out = [Fr(1)]
    for _ in range(n):
        out = pmul(out, a)
    return out


def peval(a, x):
    acc = Fr(0)
    for c in reversed(a):
        acc = acc * x + c
    return acc


def pderiv(a):
    return [i * a[i] for i in range(1, len(a))] or [Fr(0)]


def pabs_bound(a, xmax):
    """Upper bound for |a(x)| on |x| <= xmax: sum |a_i| xmax^i."""
    return sum(abs(c) * xmax ** i for i, c in enumerate(a))


def series_inv(a, n):
    """1/a mod x^n, a[0] != 0."""
    inv = [Fr(0)] * n
    inv[0] = 1 / Fr(a[0])
    for k in range(1, n):
        s = sum(a[j] * inv[k - j] for j in range(1, min(k, len(a) - 1) + 1))
        inv[k] = -s * inv[0]
    return inv


def trunc(a, n):
    return (a + [Fr(0)] * n)[:n]


# ------------------------------------------------------------ the scored form
P_Q = [Fr(c) for c in (1, 0, -3, 0, 3, 0, -5, 0, 3, 0, -3, 0, 1)]  # P(q), index = power of q


def numerator_den():
    """R(x) = NUM/DEN in x = hbar_q, built by exact substitution q = 1/(1 - x).

    Canonical E0 (owner ruling 2026-12-04, U-1 = m_e/f, ``qbeta_e0.canonical_scaled``):
    E0/m_e = (q^4 + 1) / (q^2 (q^2 - 1)) / (1 - x^2).  Times |eps_flavour(V^3)| the
    factor (q^2 - 1) cancels exactly:

        R = -P(q) (q^4 + 1) / (q^6 (q^2 + 1)^3 (1 - x^2))        (eps < 0 on the window)

    With q^j = (1 - x)^(-j) and Pt0(x) = (1 - x)^12 P(q) = sum p_j (1 - x)^(12 - j):
        NUM = -Pt0(x) ((1 - x)^4 + 1),   DEN = (1 - x)^5 (1 + x) (x^2 - 2x + 2)^3.
    """
    one_m_x = [Fr(1), Fr(-1)]
    pt0 = [Fr(0)]
    for j, pj in enumerate(P_Q):
        if pj:
            pt0 = padd(pt0, [pj * c for c in ppow(one_m_x, 12 - j)])
    num = [-c for c in pmul(pt0, padd(ppow(one_m_x, 4), [Fr(1)]))]
    den = pmul(ppow(one_m_x, 5), [Fr(1), Fr(1)])
    den = pmul(den, ppow([Fr(2), Fr(-2), Fr(1)], 3))
    return num, den


def check_against_q(num, den):
    """R(x) must equal |eps_flavour(V^3)| * qbeta_e0.canonical_scaled(1, q) at exact rational q.

    This ties the probe to the producer's E0: if the canonical scale changes, this fails.
    """
    from qbeta_e0 import canonical_scaled
    ok = True
    for q in (Fr(11, 10), Fr(23, 20), Fr(21, 20), Fr(111, 100)):
        x = 1 - 1 / q
        P = peval(P_Q, q)
        eps = (q * q - 1) * P / (q ** 4 * (q * q + 1) ** 3)
        r_q = abs(eps) * canonical_scaled(Fr(1), q)
        ok &= (peval(num, x) / peval(den, x) == r_q)
    return ok


# ------------------------------------------------------------------- the ladder
def product_ladder(f, n):
    """Unique c_1..c_n with f = prod (1 + c_k x^k) mod x^(n+1), f[0] = 1."""
    cs, cur = [], [Fr(1)]
    for k in range(1, n + 1):
        quot = trunc(pmul(trunc(f, k + 1), series_inv(cur, k + 1)), k + 1)
        ck = quot[k]
        cs.append(ck)
        cur = trunc(pmul(cur, [Fr(1)] + [Fr(0)] * (k - 1) + [ck]), n + 1)
    return cs


def witt_exponents(f, n):
    """a_k with f = prod (1 - x^k)^(-a_k) mod x^(n+1): ghost g = x f'/f, g_m = sum_{d|m} d a_d."""
    fp = pderiv(trunc(f, n + 2))
    logd = trunc(pmul(fp, series_inv(f, n + 1)), n)        # f'/f, coefficients of x^0..x^(n-1)
    ghost = [Fr(0)] + [logd[m - 1] for m in range(1, n + 1)]   # x f'/f
    a = [Fr(0)] * (n + 1)
    for m in range(1, n + 1):
        a[m] = (ghost[m] - sum(d * a[d] for d in range(1, m) if m % d == 0)) / m
    return a[1:]


def den_pow6(fr):
    d = fr.denominator
    for p in (2, 3):
        while d % p == 0:
            d //= p
    return d == 1



# ------------------------------------------------- all-k closed form (Witt exponents)
def closed_form_ghost(nmax, dps=85):
    """Ghost components g_n of R from its reciprocal zeros and poles (all-k closed form).

    For A(x) = A(0) prod (1 - alpha x):  x A'/A = -sum_n p_n(A) x^n,  p_n = sum alpha^n.
    So g_n(R) = p_n(den) - p_n(num), and the Witt exponents of (4/3)R are
    a_n = (1/n) sum_{d | n} mu(n/d) g_d.

    den reciprocal roots: 1 (x5), -1, (1 +- i)/2 (x3 each)       -- exact
    num reciprocal roots: 1/(1 - z), z^4 = -1                      -- eighth roots of unity
                          q/(q - 1), P(q) = 0, where q^2 + q^-2 = 1 + 2cos((6j+1)pi/9)
                          (Lean Pq_eq_zero_of_phi18: the cubic s^3 - 3s^2 + 1, Phi_18)
    The cosines are the only archimedean evaluation, used to CHECK the closed form against
    the exact ghost series; the rungs themselves are exact rationals either way.
    """
    import mpmath as mp
    from qou_substrate.precision import set_compute_dps
    set_compute_dps(dps)
    den_roots = [mp.mpf(1)] * 5 + [mp.mpf(-1)] + [mp.mpc(1, 1) / 2] * 3 + [mp.mpc(1, -1) / 2] * 3
    num_roots = [1 / (1 - mp.exp(1j * mp.pi * (2 * j + 1) / 4)) for j in range(4)]
    qs_all = []
    for j in range(3):
        s_ = 1 + 2 * mp.cos((6 * j + 1) * mp.pi / 9)
        for sign in (1, -1):
            t = (s_ + sign * mp.sqrt(mp.mpc(s_ ** 2 - 4))) / 2
            for r in (mp.sqrt(t), -mp.sqrt(t)):
                qs_all.append(r)
    num_roots += [q_ / (q_ - 1) for q_ in qs_all]
    resid = max(abs(sum(c * q_ ** i for i, c in enumerate(P_Q))) for q_ in qs_all)
    g = [None] + [mp.re(sum(a ** n for a in den_roots) - sum(a ** n for a in num_roots))
                  for n in range(1, nmax + 1)]
    mods = sorted((abs(a) for a in num_roots + den_roots), reverse=True)
    return g, mods, resid, len(num_roots) + len(den_roots)


def mobius(n):
    res, m, p = 1, n, 2
    while p * p <= m:
        if m % p == 0:
            m //= p
            if m % p == 0:
                return 0
            res = -res
        p += 1
    return -res if m > 1 else res


# ------------------------------------------------------------ the h = q - 1/q frame
def q_series_in_h(n):
    """q(h) with q^2 - h q - 1 = 0, q(0) = 1, as an exact series to x^(n-1) (variable h).

    Coefficientwise: q = 1 + h/2 + h^2/8 - h^4/128 + ...  (q = (h + sqrt(h^2 + 4))/2).
    """
    qs = [Fr(1)] + [Fr(0)] * (n - 1)
    for k in range(1, n):
        # coefficient k of q^2 - h q - 1 must vanish: 2 q_k + sum_{0<i<k} q_i q_(k-i) - q_(k-1) = 0
        conv = sum(qs[i] * qs[k - i] for i in range(1, k))
        qs[k] = (qs[k - 1] - conv) / 2
    return qs


def compose(poly_in_q, qs, n):
    """poly(q(h)) mod h^n, poly given by coefficients in q."""
    out, powq = [Fr(0)] * n, [Fr(1)] + [Fr(0)] * (n - 1)
    for c in poly_in_q:
        out = [o + c * pq for o, pq in zip(out, powq)]
        powq = trunc(pmul(powq, qs), n)
    return out


def h_frame_ladder(n):
    """Rungs of the scored R in h = q - 1/q (bean qou-cwin frame).  R in q:
    R = -P(q) (q^4+1) / (q^6 (q^2+1)^3 (1 - hbar^2)),  1 - hbar^2 = (2q - 1)/q^2,
    so R = -P(q) (q^4+1) / (q^4 (q^2+1)^3 (2q - 1)).
    """
    qs = q_series_in_h(n)
    num_q = [-c for c in pmul(P_Q, [Fr(1), 0, 0, 0, Fr(1)])]
    den_q = pmul(pmul([0, 0, 0, 0, Fr(1)], ppow([Fr(1), 0, Fr(1)], 3)), [Fr(-1), Fr(2)])
    Rh = trunc(pmul(compose(num_q, qs, n), series_inv(compose(den_q, qs, n), n)), n)
    lead = Rh[0]
    return lead, product_ladder([c / lead for c in Rh], n - 1)


# ------------------------------------------------------------------------ main
def main() -> int:
    num, den = numerator_den()
    form_ok = check_against_q(num, den)
    n_ser = N_RUNGS + 2
    R = trunc(pmul(num, series_inv(den, n_ser)), n_ser)
    lead = R[0]
    f = [c / lead for c in R]
    cs = product_ladder(f, N_RUNGS)
    a_total = witt_exponents(f, N_RUNGS)
    # flavour-only ladder: multiply back by (1 - x^2)
    f_flav = trunc(pmul(f, [Fr(1), Fr(0), Fr(-1)]), n_ser)
    a_flav = witt_exponents(f_flav, N_RUNGS)
    tower_is_one_witt_rung = all(
        a_total[k - 1] - a_flav[k - 1] == (1 if k == 2 else 0) for k in range(1, N_RUNGS + 1))
    all_den_pow6 = all(den_pow6(c) for c in cs)

    # growth rate: smallest positive real zero of num on (0, 1), by exact bisection
    lo_r, hi_r = Fr(36, 100), Fr(37, 100)
    assert peval(num, lo_r) * peval(num, hi_r) < 0
    for _ in range(80):
        mid = (lo_r + hi_r) / 2
        if peval(num, lo_r) * peval(num, mid) <= 0:
            hi_r = mid
        else:
            lo_r = mid
    x_star = (lo_r + hi_r) / 2
    q_star = 1 / (1 - x_star)
    growth = [float(abs(cs[k - 1])) ** (1.0 / k) for k in (10, 20, 30, 40)]

    # --- the one archimedean step: q0 cut -> x0 cut
    q0w = json.loads(Q0_WITNESS.read_text())
    cut = q0w["data"]["q0_one_term"]["cut"]

    def parse(s):
        n_, p = s.split("/10^")
        return Fr(int(n_), 10 ** int(p))
    q_lo, q_hi = parse(cut["lo"]), parse(cut["hi"])
    x_lo, x_hi = 1 - 1 / q_lo, 1 - 1 / q_hi           # hbar increasing in q
    width = x_hi - x_lo
    # Lipschitz bound for R on [0, 1/8] (x0 ~ 0.099): |den| >= (7/8)^5 * 1 * 1
    XM = Fr(1, 8)
    assert x_hi < XM
    den_min = Fr(7, 8) ** 5
    dnum, dden = pderiv(num), pderiv(den)
    lip_R = (pabs_bound(dnum, XM) * pabs_bound(den, XM)
             + pabs_bound(num, XM) * pabs_bound(dden, XM)) / den_min ** 2

    def cut_of(poly_num, poly_den, lip):
        v = peval(poly_num, x_lo) / peval(poly_den, x_lo)
        return v - lip * width, v + lip * width

    R_lo, R_hi = cut_of(num, den, lip_R)
    me = Fr(str(M_E_MEV)) if not isinstance(M_E_MEV, str) else Fr(M_E_MEV)
    Q_lo, Q_hi = R_lo * me, R_hi * me

    # partial products and tails on the cut
    rows = []
    partial = [lead]
    for N in range(0, N_RUNGS + 1):
        if N > 0:
            partial = pmul(partial, [Fr(1)] + [Fr(0)] * (N - 1) + [cs[N - 1]])
        # tail T_N = R / partial - 1 = (num - partial*den) / (partial*den)
        tnum = padd(num, [-c for c in pmul(partial, den)])
        tden = pmul(partial, den)
        # Lipschitz bound for T_N on the cut: derivative bounds over [0, XM] (which contains
        # the cut), and a cut-local lower bound for |tden| from its value at x_lo.
        lip_tden = pabs_bound(pderiv(tden), XM)
        tden_min = abs(peval(tden, x_lo)) - lip_tden * width
        assert tden_min > 0
        lip_T = (pabs_bound(pderiv(tnum), XM) * pabs_bound(tden, XM)
                 + pabs_bound(tnum, XM) * lip_tden) / tden_min ** 2
        t_mid = peval(tnum, x_lo) / peval(tden, x_lo)
        if N in (0, 1, 2, 3, 4, 5, 6, 8, 10, 14, 20, 30, 40):
            rows.append({
                "N": N,
                "Q_beta_partial_MeV_at_x_lo": f"{float(peval(partial, x_lo) * me):.15g}",
                "tail_T_N_at_x_lo": f"{float(t_mid):.6e}",
                "tail_cut_halfwidth": f"{float(lip_T * width):.3e}",
            })
    # monotone from N = 3 on (N = 2 -> 3 grows: c_3 = +1/2 has the wrong sign for the tail)
    from3 = [r for r in rows if r["N"] >= 3]
    tail_decreasing = all(abs(float(from3[i + 1]["tail_T_N_at_x_lo"])) <=
                          abs(float(from3[i]["tail_T_N_at_x_lo"]))
                          for i in range(len(from3) - 1))
    last_tail = abs(float(rows[-1]["tail_T_N_at_x_lo"]))

    # agreement with the scored dashboard value
    scored = None
    if SCORED_WITNESS.exists():
        sw = json.loads(SCORED_WITNESS.read_text())

        def walk(o):
            if isinstance(o, dict):
                if o.get("obs") == "Q_beta" and "pred_MeV" in o:
                    return o["pred_MeV"]
                for v in o.values():
                    r = walk(v)
                    if r:
                        return r
            elif isinstance(o, list):
                for v in o:
                    r = walk(v)
                    if r:
                        return r
            return None
        scored = walk(sw)
    q_mid = float((Q_lo + Q_hi) / 2)
    matches_scored = scored is not None and abs(float(scored) - q_mid) < 1e-11

    print("R(x) = Q_beta/m_e in x = hbar_q; form check vs q-form:", form_ok)
    print("lead R(0) =", lead)
    print("c_1..c_8 =", [str(c) for c in cs[:8]])
    print("Witt a_1..a_8 =", [str(c) for c in a_total[:8]])
    print("tower factor is exactly one Witt rung (a_2 += 1):", tower_is_one_witt_rung)
    print("all c_k in Z[1/6]:", all_den_pow6)
    print("x* =", float(x_star), " q* =", float(q_star), " 1/x* =", float(1 / x_star))
    print("|c_k|^(1/k) at k=10,20,30,40:", [round(g, 5) for g in growth])
    print("x0 cut width:", float(width), " Lipschitz(R):", float(lip_R))
    print("Q_beta cut [MeV]:", f"{float(Q_lo):.17g}", f"{float(Q_hi):.17g}", " scored:", scored)
    for r in rows:
        print(r)

    # h-frame (q - 1/q): same function, rational in q, algebraic change of variable
    lead_h, cs_h = h_frame_ladder(N_RUNGS + 1)
    q0f = (q_lo + q_hi) / 2
    h0 = q0f - 1 / q0f
    h_star = q_star - 1 / q_star
    h_same_lead = lead_h == lead
    odd_rungs_h = {str(k): str(cs_h[k - 1]) for k in range(1, 22, 2)}
    odd_den_pow2 = all(cs_h[k - 1].denominator & (cs_h[k - 1].denominator - 1) == 0
                       and cs_h[k - 1].numerator % 2 != 0 for k in range(3, N_RUNGS + 1, 2))
    print("h-frame lead:", lead_h, " c_1..c_8:", [str(c) for c in cs_h[:8]])
    print("h0 =", float(h0), " h* =", float(h_star), " ratio", float(h0 / h_star))
    print("odd h-rungs (k>=3) have odd numerator over a power of 2:", odd_den_pow2)

    # all-k closed form: Witt exponents from the cyclotomic zeros, checked against exact series
    import mpmath as mp
    g_cf, mods, root_resid, n_roots = closed_form_ghost(N_RUNGS)
    fp_ = pderiv(trunc(f, N_RUNGS + 2))
    logd_ = trunc(pmul(fp_, series_inv(f, N_RUNGS + 1)), N_RUNGS)
    g_exact = [None] + [logd_[n - 1] for n in range(1, N_RUNGS + 1)]
    ghost_err = max(abs(g_cf[n] - mp.mpf(g_exact[n].numerator) / g_exact[n].denominator)
                    for n in range(1, N_RUNGS + 1))
    a_cf = [sum(mobius(n // d) * g_cf[d] for d in range(1, n + 1) if n % d == 0) / n
            for n in range(1, N_RUNGS + 1)]
    witt_err = max(abs(a_cf[n - 1] - mp.mpf(a_total[n - 1].numerator) / a_total[n - 1].denominator)
                   for n in range(1, N_RUNGS + 1))
    closed_form_ok = ghost_err < mp.mpf(10) ** -40 and witt_err < mp.mpf(10) ** -40
    # radius: the largest reciprocal root is 1/x* (real zero of eps_flavour at q*); the next one
    rho_up = 1 / lo_r                              # rigorous: x* > lo_r (exact bisection)
    second = mods[1]
    rho_is_unique_max = abs(mods[0] - 1 / mp.mpf(float(x_star))) < 1e-12 and second < mods[0] - 0.5
    # all-N error cut for the Witt-truncated ladder at the q0 cut (upper end x_hi):
    #   |log((4/3)R) - sum_{k<=N} -a_k log(1 - x^k)| <= C (rho x)^(N+1) / ((N+1)(1-x)(1-rho x)),
    #   C = n_roots * rho/(rho - 1),  from |a_k| <= (1/k) sum_{d|k} |g_d| and |g_d| <= n_roots rho^d.
    C_ = n_roots * rho_up / (rho_up - 1)
    rx = rho_up * x_hi
    assert rx < 1
    witt_tail_rows = []
    x0m = mp.mpf(x_lo.numerator) / x_lo.denominator
    logf0 = mp.log(mp.mpf((4 * peval(num, x_lo) / (3 * peval(den, x_lo))).numerator)
                   / (4 * peval(num, x_lo) / (3 * peval(den, x_lo))).denominator)
    bound_holds = True
    for N in (1, 2, 4, 6, 10, 20, 30, 40):
        bound = C_ * rx ** (N + 1) / ((N + 1) * (1 - x_hi) * (1 - rx))
        actual = logf0 - sum(-a_cf[k - 1] * mp.log(1 - x0m ** k) for k in range(1, N + 1))
        bound_holds &= abs(actual) <= float(bound)
        witt_tail_rows.append({"N": N, "log_remainder": mp.nstr(actual, 6),
                               "rigorous_bound": f"{float(bound):.3e}"})
    print("closed form: ghost err", mp.nstr(ghost_err, 3), " Witt err", mp.nstr(witt_err, 3),
          " P-root residual", mp.nstr(root_resid, 3))
    print("reciprocal-root moduli (top 4):", [mp.nstr(m_, 8) for m_ in mods[:4]])
    for r in witt_tail_rows:
        print(r)

    w = WitnessBuilder("qbeta-d-frame-ck-ladder-exact", engine="fractions")
    w.set_description(
        "Exact D-frame c_k ladder of the scored Q_beta (bean qou-cds1): in x = hbar_q the "
        "scored row is (m_e times) a rational function R(x) with R(0) = 3/4, and "
        "R = (3/4) prod_k (1 + c_k x^k) with exact rational rungs.  q0 is the one "
        "archimedean step, entered as its located rational cut.")
    w.set_audit_only("docs/audits/2026-12-04-qbeta-d-frame-ck-ladder-exact.md")
    w.add_parameter("n_rungs", N_RUNGS)
    w.add_parameter("variable", "x = hbar_q = 1 - 1/q")
    w.add_parameter("q0_cut_source", "probes/q0-80dps-anchor-roundtrip.witness.json")
    w.add_parameter("m_e_MeV_CAL1", fmt_datum(M_E_MEV, 11))
    w.add_data("closed_form", {
        "R_numerator_coeffs_ascending": [str(c) for c in num],
        "R_denominator_coeffs_ascending": [str(c) for c in den],
        "R_factored": "Pt(x) ((1-x)^4 + 1) / ((1-x)^5 (1+x) (x^2-2x+2)^3), "
                      "Pt(x) = -(1-x)^12 P(1/(1-x))",
        "E0": "canonical U-1 class unit m_e (q^4+1)/(q^2(q^2-1)) / (1 - hbar_q^2)",
        "lead_R0": str(lead),
    })
    w.add_data("rungs", {
        "c_k": {str(k): str(cs[k - 1]) for k in range(1, N_SHOW + 1)},
        "c_k_float_15_to_40": {str(k): f"{float(cs[k - 1]):.10e}"
                               for k in range(N_SHOW + 1, N_RUNGS + 1)},
        "witt_a_k_total": {str(k): str(a_total[k - 1]) for k in range(1, N_SHOW + 1)},
        "witt_a_k_flavour_only": {str(k): str(a_flav[k - 1]) for k in range(1, N_SHOW + 1)},
        "all_c_k_in_Z_1_6": all_den_pow6,
        "tower_factor_is_exactly_witt_rung_2": tower_is_one_witt_rung,
    })
    w.add_data("growth_measured", {
        "x_star_smallest_zero_of_R": f"{float(x_star):.15g}",
        "q_star_eps_flavour_sign_change": f"{float(q_star):.15g}",
        "one_over_x_star": f"{float(1 / x_star):.10g}",
        "abs_c_k_pow_1_over_k_at_10_20_30_40": [f"{g:.6f}" for g in growth],
        "status": "measurement, not a theorem",
    })
    w.add_data("archimedean_step", {
        "q0_cut": {"lo": cut["lo"], "hi": cut["hi"]},
        "x0_cut_width": f"{float(width):.3e}",
        "lipschitz_bound_R_on_0_1_8": f"{float(lip_R):.6g}",
        "Q_beta_cut_MeV": [f"{float(Q_lo):.20g}", f"{float(Q_hi):.20g}"],
        "scored_dashboard_Q_beta_MeV": scored,
        "matches_scored_dashboard_12_digits": matches_scored,
        "q0_cut_caveat": "the q0 cut itself is a two-precision numerical certificate (see its witness)",
    })
    w.add_data("tails", rows)
    w.add_data("all_k_closed_form", {
        "formula": "a_n = (1/n) sum_{d|n} mu(n/d) g_d;  g_d = p_d(den) - p_d(num), p_d = sum of d-th "
                   "powers of reciprocal roots",
        "den_reciprocal_roots": "1 (x5), -1, (1+i)/2 (x3), (1-i)/2 (x3)",
        "num_reciprocal_roots": "1/(1-z) for z^4 = -1;  q/(q-1) for P(q) = 0, "
                                "q^2 + q^-2 = 1 + 2cos((6j+1)pi/9), j = 0,1,2 (Phi_18; Lean Pq_eq_zero_of_phi18)",
        "max_abs_err_vs_exact_ghost_n_le_40": mp.nstr(ghost_err, 3),
        "max_abs_err_vs_exact_witt_n_le_40": mp.nstr(witt_err, 3),
        "P_root_residual": mp.nstr(root_resid, 3),
        "reciprocal_root_moduli_top4": [mp.nstr(m_, 12) for m_ in mods[:4]],
        "rho_equals_1_over_x_star_unique_max": bool(rho_is_unique_max),
        "rho_upper_bound_rational": str(rho_up)[:40] + "...",
        "all_N_witt_tail_cut": witt_tail_rows,
        "bound": "C (rho x)^(N+1)/((N+1)(1-x)(1-rho x)), C = 26 rho/(rho-1), x = upper end of the q0 cut",
        "certificate_note": "the closed form is checked against the exact series to 1e-40; the "
                            "ordering of root moduli (only the real root reaches rho) is a 60-dps "
                            "numerical certificate, not interval arithmetic",
    })
    w.add_data("h_frame", {
        "variable": "h = q - 1/q (bean qou-cwin); q = (h + sqrt(h^2+4))/2 expanded exactly over Q",
        "lead": str(lead_h),
        "c_k": {str(k): str(cs_h[k - 1]) for k in range(1, N_SHOW + 1)},
        "odd_rungs_1_to_21": odd_rungs_h,
        "odd_rungs_k_ge_3_are_odd_over_power_of_2": odd_den_pow2,
        "h0": f"{float(h0):.15g}",
        "h_star_eps_flavour_sign_flip": f"{float(h_star):.15g}",
        "h0_over_h_star": f"{float(h0 / h_star):.6f}",
        "note": "same function as the hbar frame; the per-rung gain at q0 is h0/h* ~ 0.22 vs "
                "x0/x* ~ 0.27, and the odd-h rungs (bar-odd part) are 2-adically small",
    })
    w.add_assertion("closed_form_matches_q_form_exactly", str(int(form_ok)), "1", "0")
    w.add_assertion("lead_is_three_quarters", str(lead), "3/4", "0")
    w.add_assertion("c1_is_minus_one", str(cs[0]), "-1", "0")
    w.add_assertion("c2_is_three_halves", str(cs[1]), "3/2", "0")
    w.add_assertion("c3_is_one_half", str(cs[2]), "1/2", "0")
    w.add_assertion("c4_is_minus_15", str(cs[3]), "-15", "0")
    w.add_assertion("all_c_k_in_Z_1_6", str(int(all_den_pow6)), "1", "0")
    w.add_assertion("tower_is_exactly_witt_rung_2", str(int(tower_is_one_witt_rung)), "1", "0")
    w.add_assertion("tails_decrease_in_N_from_3", str(int(tail_decreasing)), "1", "0")
    w.add_assertion("tail_N40_below_1e-20", f"{last_tail:.3e}", "0", "1e-20")
    w.add_assertion("all_k_closed_form_matches_exact_to_1e-40", str(int(closed_form_ok)), "1", "0")
    w.add_assertion("rho_is_1_over_x_star_unique", str(int(rho_is_unique_max)), "1", "0")
    w.add_assertion("all_N_witt_tail_bound_holds", str(int(bound_holds)), "1", "0")
    w.add_assertion("h_frame_same_lead", str(int(h_same_lead)), "1", "0")
    w.add_assertion("h_frame_odd_rungs_odd_over_power_of_2", str(int(odd_den_pow2)), "1", "0")
    w.add_assertion("ladder_resums_to_scored_value", str(int(matches_scored)), "1", "0")
    w.add_caveat("The full ladder equals the scored closed form, so it cannot move Q_beta: the "
                 "-55.3 % miss is C1 / E0, not truncation.")
    w.add_caveat("The growth rate 1/x* is measured on k <= 40, not proved.")
    w.add_caveat("The tower factor 1/(1 - hbar_q^2) is ruled, not derived here (bean qou-y3bm); "
                 "the probe only shows it is exactly Witt rung 2.")
    w.save({"q0Anchor": "proton",
            "q0AnchorReason": "uses the canonical one-term proton pin cut of the q0 witness"})
    ok = (form_ok and lead == Fr(3, 4) and all_den_pow6 and tower_is_one_witt_rung
          and tail_decreasing and last_tail < 1e-20 and matches_scored and h_same_lead
          and odd_den_pow2 and closed_form_ok and rho_is_unique_max
          and bound_holds)
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
