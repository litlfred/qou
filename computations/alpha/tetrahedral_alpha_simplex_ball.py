#!/usr/bin/env python3
"""Certified Arb-ball evaluation of the tetrahedral alpha-simplex binding (bean qou-sdx10).

Same formulas as `tetrahedral_alpha_simplex` (which stays the mpf reference; its paths are
unchanged). No working precision is set: every number is an Arb ball at the precision of the
caller's `flint.ctx.workprec`, and every comparison is a certified ball comparison.

Inputs, read as the exact values they are:
  * q0: the certified proton-pin ball `qou_substrate.exact.q0_ball` (the cut `q_at` solves);
  * m_e: the CODATA decimal (`qou_substrate.codata` value string), exact;
  * m_pi: the PDG rational 13957039/100000, exact;
  * Vol(4_1): `vol_4_1_ball` (Arb polylog, proved error bound);
  * alpha_EM (Form C; was Form B until 2026-12-27): the cubic's root by an interval Newton step that proves existence and
    uniqueness in the returned ball;
  * nucleon masses: the canonical formulas at the pin, m_p = 2(m_e Vol/hbar_q^2 F_Bor - 6 m_e)
    and m_n = m_p + Q_beta_scored(q, m_e) + m_e (the mpf path reads these from the
    m-p-substrate-identity witness, where they are printed to 23-25 digits);
  * AME bindings: the published decimals (`certified_cut.src`).
"""
from __future__ import annotations

import sys
from fractions import Fraction
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_COMP = _HERE.parent
for _p in (str(_COMP.parent / "tools" / "qou-substrate" / "python"), str(_COMP),
           str(_COMP / "substrate"), str(_COMP / "qbeta"), str(_HERE)):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
from flint import arb, ctx, fmpq  # noqa: E402

import certified_cut  # noqa: E402
import qbeta_e0  # noqa: E402
from codata_constants import ame_binding_mev  # noqa: E402
from qou_substrate import codata as _codata  # noqa: E402
from qou_substrate.exact import q0_ball, vol_4_1_ball  # noqa: E402
from tetrahedral_alpha_simplex import (  # noqa: E402
    DEFAULT_HANKEL_N_MAX,
    M_PI_CHARGED_MEV_DEN,
    M_PI_CHARGED_MEV_NUM,
    ground_state_su4_partition,
)


def _r(x) -> arb:
    """An exact rational (Fraction, int, decimal string) as a radius-0 ball."""
    f = Fraction(x)
    return arb(fmpq(f.numerator, f.denominator))


def _cbrt_int(n: int) -> arb:
    """n^(1/3), exact when n is a perfect cube (so max(0, .) at A = 8 is decided)."""
    r = round(n ** (1.0 / 3.0))  # float64-ok: integer guess only, checked exactly below
    for c in (r - 1, r, r + 1):
        if c >= 0 and c ** 3 == n:
            return arb(c)
    return arb(n).root(3)


def q_int(n: int, q: arb) -> arb:
    """Symmetric quantum integer [n]_q on a ball."""
    if n == 0:
        return arb(0)
    return (q ** n - q ** (-n)) / (q - 1 / q)


class BallHankel4RowPlancherel:
    """`ExactHankel4RowPlancherel` on Arb balls (same O(N^2) Cauchy-Binet/Andreief sums)."""

    def __init__(self, n_max: int, q0: arb) -> None:
        self.n_max = int(n_max)
        cap = self.n_max + 6
        qi = 1 / q0
        h0 = q0 - qi
        qint = [arb(0)] * (cap + 1)
        qfact = [arb(1)] * (cap + 1)
        qp, qip = arb(1), arb(1)
        for k in range(1, cap + 1):
            qp *= q0
            qip *= qi
            qint[k] = (qp - qip) / h0
            qfact[k] = qfact[k - 1] * qint[k]
        self.qint, self.qfact = qint, qfact
        inv_sq = [1 / (qfact[e] ** 2) for e in range(cap + 1)]
        f_vecs = []
        for m in range(7):
            qa = q0 ** (2 * m - 6)
            p, fm = arb(1), []
            for e in range(cap + 1):
                fm.append(p * inv_sq[e])
                p *= qa
            f_vecs.append(fm)
        pairs = [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]
        comp = {(0, 1): (2, 3), (0, 2): (1, 3), (0, 3): (1, 2),
                (1, 2): (0, 3), (1, 3): (0, 2), (2, 3): (0, 1)}
        self._signs = {(0, 1): 1, (0, 2): -1, (0, 3): 1, (1, 2): 1, (1, 3): -1, (2, 3): 1}
        needed = set()
        for a, b in pairs:
            c, d = comp[(a, b)]
            for x, y in ((a, b + 1), (b, a + 1), (c + 2, d + 3), (d + 2, c + 3)):
                needed.add((min(x, y), max(x, y)))
        prods = {}
        for r_, s_ in needed:
            ar, bs = f_vecs[r_], f_vecs[s_]
            out = [arb(0)] * (cap + 1)
            for i in range(cap + 1):
                ai = ar[i]
                for j in range(cap + 1 - i):
                    out[i + j] += ai * bs[j]
            prods[(r_, s_)] = out

        def key(x, y):
            return (min(x, y), max(x, y))

        self._pairs = pairs
        self._m01, self._m23 = {}, {}
        for ab in pairs:
            a, b = ab
            c, d = comp[ab]
            p01p, p01n = prods[key(a, b + 1)], prods[key(b, a + 1)]
            p23p, p23n = prods[key(c + 2, d + 3)], prods[key(d + 2, c + 3)]
            self._m01[ab] = [p01p[k] - p01n[k] for k in range(cap + 1)]
            self._m23[ab] = [p23p[k] - p23n[k] for k in range(cap + 1)]
        self._h12 = h0 ** 12
        self._cache: dict[int, arb] = {}

    def eval_Z4(self, n: int) -> arb:
        if n <= 0:
            return arb(1)
        if n in self._cache:
            return self._cache[n]
        if n > self.n_max:
            raise ValueError(f"Requested n={n} exceeds n_max={self.n_max}")
        ms = n + 6
        cm = arb(0)
        for ab in self._pairs:
            m01, m23 = self._m01[ab], self._m23[ab]
            dot = arb(0)
            for k in range(ms + 1):
                dot += m01[k] * m23[ms - k]
            cm += self._signs[ab] * dot
        val = self.qfact[n] * cm / self._h12
        self._cache[n] = val
        return val

    def eval_W_lambda(self, lam: tuple[int, ...]) -> arb:
        if not lam:
            return arb(1)
        pad = list(lam) + [0] * (4 - len(lam))
        l1, l2, l3, l4 = pad[0] + 3, pad[1] + 2, pad[2] + 1, pad[3]
        qi, qf = self.qint, self.qfact
        vand = (qi[l1 - l2] * qi[l1 - l3] * qi[l1 - l4]
                * qi[l2 - l3] * qi[l2 - l4] * qi[l3 - l4])
        den = qf[l1] * qf[l2] * qf[l3] * qf[l4]
        return qf[sum(lam)] * (vand / den) ** 2


def solve_alpha_form_c_ball(q: arb) -> arb:
    """Form C cubic root  (c_2 - H h^2) a^3 + H a^2 + T a - 1 = 0  as a certified ball,
    c_2 = H (zeta(3) - Li_3(q^-2)) / (8 pi). Form C (owner tap "Move them all to Form C",
    2026-12-27; Conditional on conj:alpha-em-two-loop-bloch-schwinger); Form B is c_2 = 0.

    Newton on the midpoint gives a candidate; one interval Newton step
    N(X) = m - f(m)/f'(X) with N(X) inside X proves a unique root in N(X)."""
    pi = arb.pi()
    h2 = (q - 1 / q) ** 2
    t_term = q * q_int(9, q) * q_int(10, q) + 2 / (3 * pi)
    h_term = q_int(2, q) / (8 * pi)
    from flint import acb
    c3 = h_term * (arb(3).zeta() - acb(q ** (-2)).polylog(3).real) / (8 * pi) - h_term * h2

    def f(a):
        return c3 * a ** 3 + h_term * a ** 2 + t_term * a - 1

    def fp(a):
        return 3 * c3 * a ** 2 + 2 * h_term * a + t_term

    a = (1 / t_term).mid()
    for _ in range(200):
        a_new = arb((a - f(arb(a)) / fp(arb(a))).mid())
        if a_new == a:
            break
        a = a_new
    eps = arb(2) ** (-(ctx.prec - 20))
    for _ in range(60):
        X = arb(a, eps * (1 + abs(arb(a))))
        m = arb(a)
        NX = m - f(m) / fp(X)
        if NX.rad() < X.rad() and X.contains(NX):
            return NX
        eps *= 4
    raise ArithmeticError("interval Newton did not certify the Form C root")


def _h12_alpha_quartet(q: arb) -> tuple[arb, arb, int]:
    qf = [arb(1)]
    for k in range(1, 20):
        qf.append(qf[-1] * q_int(k, q))

    def w4(lam):
        l1, l2, l3, l4 = lam[0] + 3, lam[1] + 2, lam[2] + 1, lam[3]
        vand = (q_int(l1 - l2, q) * q_int(l1 - l3, q) * q_int(l1 - l4, q)
                * q_int(l2 - l3, q) * q_int(l2 - l4, q) * q_int(l3 - l4, q))
        return qf[12] * (vand / (qf[l1] * qf[l2] * qf[l3] * qf[l4])) ** 2

    z4, count = arb(0), 0
    for lam4 in range(4):
        rem3 = 12 - 4 * lam4
        for d3 in range(rem3 // 3 + 1):
            lam3 = lam4 + d3
            rem2 = rem3 - 3 * d3
            for d2 in range(rem2 // 2 + 1):
                lam2 = lam3 + d2
                z4 += w4((12 - lam2 - lam3 - lam4, lam2, lam3, lam4))
                count += 1
    return w4((3, 3, 3, 3)) / z4, z4, count


_CACHE: dict = {}


def scales_ball() -> dict[str, Any]:
    """`get_tetrahedral_simplex_scales` on balls, plus the nucleon baseline and the Hankel."""
    key = ("scales", ctx.prec)
    if key in _CACHE:
        return _CACHE[key]
    from m_p_substrate_identity_50dps import F_Bor
    from derived_masses import q_beta_scored_mev
    q0 = +q0_ball(ctx.prec)
    me = _r(_codata.codata("electron mass energy equivalent in MeV").value_str)
    m_pi = _r(Fraction(M_PI_CHARGED_MEV_NUM, M_PI_CHARGED_MEV_DEN))
    pi = arb.pi()
    hbar_q = 1 - 1 / q0
    h0 = q0 - 1 / q0
    vol41 = vol_4_1_ball(ctx.prec)
    m_mu = me * vol41 / hbar_q ** 2
    tr_bor = abs((4 + h0 ** 2 - 3 * h0 ** 4 - h0 ** 6) / (h0 ** 2 + 4))
    f_bor = tr_bor * q_int(2, q0) * q_int(3, q0) / q0 ** 3
    m_p_pred = 2 * m_mu * f_bor - 12 * me
    e0 = qbeta_e0.canonical_scaled(me, q0)
    phi1 = (1 / q_int(2, q0)) * e0
    phi2 = (1 + q0 ** 2 / (q0 ** 4 + q0 ** 2 + 1)) * e0
    phi3 = (2 + 1 / q_int(4, q0)) * e0
    alpha = solve_alpha_form_c_ball(q0)
    p4a, z4_12, n12 = _h12_alpha_quartet(q0)
    b4_net = -e0 * p4a.log()
    fcc = (4 * pi * arb(2).sqrt() / 3).root(3)
    c_coul = (arb(2) / 5) * fcc * alpha * m_pi
    ec_he4 = c_coul * 2 / _cbrt_int(4)
    eps_f = (arb(2) / 9) * (9 * pi ** 4 / 2).root(3) * m_pi ** 2 / m_p_pred
    # nucleon baseline (canonical formulas at the pin; QED all_pairs connected = 0 exactly)
    m_p = 2 * (me / hbar_q ** 2 * F_Bor(q0) * vol41 - 6 * me)
    m_n = m_p + q_beta_scored_mev(q0, me) + me
    out = {
        "q0": q0, "h0": h0, "m_e_MeV": me, "m_pi_MeV": m_pi, "m_p_pred_MeV": m_p_pred,
        "alpha_em_form_c": alpha, "e0_tower_MeV": e0,
        "phi1_wenzl_MeV": phi1, "phi2_wenzl_MeV": phi2, "phi3_wenzl_MeV": phi3,
        "p4_su4_h12": p4a, "z4_su4_h12": z4_12, "n_partitions_su4_h12": n12,
        "b4_hankel_net_MeV": b4_net, "b4_hankel_strong_MeV": b4_net + ec_he4,
        "ec_he4_fcc_MeV": ec_he4, "c_coul_coeff_MeV": c_coul,
        "eps_fermi_MeV": eps_f, "a_sym_pauli_quad_MeV": eps_f / 3,
        "m_p_MeV": m_p, "m_n_two_term_MeV": m_n,
        "hankel": BallHankel4RowPlancherel(DEFAULT_HANKEL_N_MAX, q0),
    }
    _CACHE[key] = out
    return out


def _pos(x: arb) -> arb:
    """max(0, x), decided on the ball."""
    if x >= 0:
        return x
    if x <= 0:
        return arb(0)
    raise ArithmeticError(f"sign of {x} not certified")


def tetrahedral_simplex_binding_ball(z_prot: int, n_neut: int) -> dict[str, Any]:
    """`tetrahedral_simplex_binding` (A >= 2) on balls."""
    sc = scales_ball()
    a_mass = z_prot + n_neut
    if a_mass < 2:
        raise ValueError("A >= 2 only")
    hk = sc["hankel"]
    lam = ground_state_su4_partition(z_prot, n_neut)
    w = hk.eval_W_lambda(lam)
    z4 = hk.eval_Z4(3 * a_mass)
    p4 = w / z4
    surpr = -sc["e0_tower_MeV"] * p4.log()
    ec = arb(0) if z_prot < 2 else sc["c_coul_coeff_MeV"] * (z_prot * (z_prot - 1)) / _cbrt_int(a_mass)
    phi1, phi2 = sc["phi1_wenzl_MeV"], sc["phi2_wenzl_MeV"]
    if a_mass == 2:
        b_strong = phi1 if (z_prot == 1 and n_neut == 1) else arb(0)
        e_pauli = arb(0)
    elif a_mass == 3:
        b_strong = (phi1 + phi2) if (z_prot >= 1 and n_neut >= 1) else arb(0)
        e_pauli = arb(0)
    else:
        A = arb(a_mass)
        c3 = _cbrt_int(a_mass)
        w_iso = _r(Fraction(4 * z_prot * n_neut, a_mass * a_mass))
        e_intra = (A / 4) * sc["b4_hankel_strong_MeV"] * w_iso
        m_face = _pos(A * 3 / 2 - 3 * c3 ** 2)
        e_inter = m_face * phi2 * w_iso
        tz = z_prot * _r(Fraction(2 * z_prot, a_mass)).root(3) ** 2 if z_prot > 0 else arb(0)
        tn = n_neut * _r(Fraction(2 * n_neut, a_mass)).root(3) ** 2 if n_neut > 0 else arb(0)
        e_pauli = (arb(3) / 5) * sc["eps_fermi_MeV"] * (tz + tn - A)
        pair = arb(0)
        if a_mass > 4:
            s = (A / 4).sqrt()
            if z_prot % 2 == 0 and n_neut % 2 == 0:
                pair = phi1 / s
            elif z_prot % 2 == 1 and n_neut % 2 == 1:
                pair = -phi1 / s
        b_strong = e_intra + e_inter + pair
    b_pred = b_strong - e_pauli - ec
    m_nuc = z_prot * sc["m_p_MeV"] + n_neut * sc["m_n_two_term_MeV"] - b_pred
    out = {
        "Z": z_prot, "N": n_neut, "A": a_mass, "B_pred_MeV": b_pred,
        "B_strong_3d_MeV": b_strong, "E_pauli_sym_MeV": e_pauli, "E_C_MeV": ec,
        "su4_partition": lam, "W_su4_gs": w, "Z4_su4_3A": z4, "P4_su4_gs": p4,
        "E_hankel4_surprisal_MeV": surpr, "m_p_MeV": sc["m_p_MeV"],
        "m_n_two_term_MeV": sc["m_n_two_term_MeV"], "M_nuclear_2term_MeV": m_nuc,
        "M_atom_2term_MeV": m_nuc + z_prot * sc["m_e_MeV"],
    }
    b_ame = _r(certified_cut.src(ame_binding_mev(z_prot, a_mass)))
    out["B_AME_MeV"] = b_ame
    return out
