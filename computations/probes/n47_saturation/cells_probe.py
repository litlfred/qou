#!/usr/bin/env python3
# polynomial_q_not_applicable: comparison probe (scope a). Calibration inputs
#   (Cal_pi, nucleon mass) enter as labelled values from the corpus tables.
"""N47 saturation probe 2: the full production cell energy against the Pauli pressure.

Preregistered in PREREGISTRATION-cells.md beside this file (commits 194ab6fde6a and
24576bb59f8, pushed before this file existed). Model, readings and predictions are fixed there.

e(x) = T(a)/x^2 - b_pair * sum_c S_c (g(x)/g(x*))^{m_c},  g(x) = e^{-x}/x,  x = d/a.
Because every cell is normalised at the self-consistent stationary point, e'(x*) = 0 and
e''(x*) only involve h = g/g(x*) and its log-derivative -(1 + 1/x) at x*, so everything is
algebraic.  With M = sum S_c m_c, M2 = sum S_c m_c^2, S = sum S_c:
  stationarity  x^3 + x^2 = 2 T(a) / (b_pair M)
  curvature     e''(x*) x*^2 / b_pair = 3 M (x*+1) - M - M2 (x*+1)^2
  energy        e(x*) / b_pair = M (x*+1)/2 - S
Reading A is m_c = 1 for every cell, reading B is m = (1, 3, 6, 11) for bond, face,
tetrahedron, hinge.  The cubic's positive root is a certified rational bracket; the signs
are evaluated on the bracket ends.  The bulk weights S_c come from the production evaluator's
own complex and caps, per nucleon, at N = Z.  Output: cells.out.txt.
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))

import _path_bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402

WORK_DPS = 60
A_LIST = (40, 100, 200)
M_B = {"bond": 1, "face": 3, "tet": 6, "hinge": 11}


def rat(x) -> sp.Rational:
    return sp.Rational(str(x))


def bulk_weights(ev: TetrahedralSimplicialEvaluator, a_val: int) -> dict:
    """Per-nucleon cell weights in units of b_pair, production placement and caps, N = Z."""
    comp = ev.complex_for_a(a_val)
    z_val = a_val // 2
    is_p = [False] * a_val
    for idx in (comp["p_pref"][:z_val] if z_val <= len(comp["p_pref"])
                else comp["p_pref"] + comp["n_pref"][: z_val - len(comp["p_pref"])]):
        is_p[idx] = True
    rho, eta, wl = ev.rho_q1, ev.eta_tv, ev.w_like_ratio
    bond = sum((1 if is_p[u] != is_p[v] else wl) * c for u, v, c in comp["edge_caps"])
    face = rho * sum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    tet = rho ** 2 * sum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    hinge = rho ** 2 * eta * sum(c for _u, _v, t1, t2, c in comp["hinge_caps"]
                                 if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    return {k: rat(v) / a_val for k, v in (("bond", bond), ("face", face), ("tet", tet), ("hinge", hinge))}


def analyse(T_a, b, S: dict, m: dict, x) -> dict:
    M = sum(S[c] * m[c] for c in S)
    M2 = sum(S[c] * m[c] ** 2 for c in S)
    St = sum(S.values())
    K = T_a * 2 / (b * M)
    Kv = sp.Rational(str(sp.N(K, 60)))
    tol = sp.Rational(1, 10 ** 40)
    ends = []
    for Kb in (Kv - tol, Kv + tol):
        p = sp.Poly(x ** 3 + x ** 2 - Kb, x)
        roots = [r for r in sp.real_roots(p) if r.is_positive]
        assert len(roots) == 1, roots
        t = sp.Rational(1, 10 ** 12)
        mid = roots[0].eval_rational(dx=t)
        assert p.eval(mid - t) * p.eval(mid + t) < 0
        ends.append((mid - t, mid + t))
    lo, hi = ends[0][0], ends[1][1]
    curv = [3 * M * (xx + 1) - M - M2 * (xx + 1) ** 2 for xx in (lo, hi)]
    en = [M * (xx + 1) / 2 - St for xx in (lo, hi)]
    return dict(M=M, M2=M2, S=St, K=Kv, lo=lo, hi=hi,
                minimum=all(c > 0 for c in curv), maximum=all(c < 0 for c in curv),
                bound=all(e < 0 for e in en), e_over_b=en[0])


def main() -> int:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    m_p, m_n = proton_neutron_mass_mev()
    ev = TetrahedralSimplicialEvaluator(q0, M_E_MEV, m_p)
    b = rat(ev.b_pair_mev)
    m_pi = rat(M_PI_PM_MEV_VALIDATION)
    m_N = (rat(m_p) + rat(m_n)) / 2
    T_a = sp.Rational(6, 5) * (3 * sp.pi ** 2 / sp.sqrt(2)) ** sp.Rational(2, 3) * m_pi ** 2 / m_N
    x = sp.symbols("x", positive=True)
    phi = (1 + sp.sqrt(5)) / 2

    lines = [f"b_pair = {sp.N(b, 12)} MeV, T(a) = {sp.N(T_a, 12)} MeV", ""]
    # C1: symbolic check of reading A
    xs, Ss, bs = sp.symbols("x S b", positive=True)
    curvA = sp.factor(3 * Ss * (xs + 1) - Ss - Ss * (xs + 1) ** 2)
    enA = sp.factor(Ss * (xs + 1) / 2 - Ss)
    lines.append(f"C1 reading A: e''(x*) x*^2/b = {curvA}  (>0 iff x* < phi);  e(x*)/b = {enA}  (<0 iff x* < 1)")
    lines.append("")
    weights = {}
    for a_val in A_LIST:
        t0 = time.time()
        S = bulk_weights(ev, a_val)
        weights[a_val] = S
        lines.append(f"A = {a_val} (N = Z): S_bond = {sp.N(S['bond'], 8)}, S_face = {sp.N(S['face'], 8)}, "
                     f"S_tet = {sp.N(S['tet'], 8)}, S_hinge = {sp.N(S['hinge'], 8)}, S = {sp.N(sum(S.values()), 8)}"
                     f"   [{time.time() - t0:.0f}s]")
    lines.append("")
    verdict = {}
    for a_val in A_LIST:
        S = weights[a_val]
        for label, m in (("A", {c: 1 for c in S}), ("B", M_B)):
            r = analyse(T_a, b, S, m, x)
            kind = "minimum" if r["minimum"] else ("maximum" if r["maximum"] else "undetermined")
            lines.append(f"A = {a_val}, reading {label}: x* in [{sp.N(r['lo'], 10)}, {sp.N(r['hi'], 10)}], "
                         f"{kind}, e(x*) = {sp.N(r['e_over_b'] * b, 8)} MeV ({'bound' if r['bound'] else 'unbound'}), "
                         f"x* < phi: {r['hi'] < phi}")
            verdict[(a_val, label)] = (r, kind)
    rA, _ = verdict[(A_LIST[-1], "A")]
    rB, kB = verdict[(A_LIST[-1], "B")]
    c2 = rA["lo"] > phi
    c3 = kB == "minimum" and rB["bound"] and rB["lo"] > sp.Rational(1, 2) and rB["hi"] < 6
    c4 = (sp.Rational(5, 2) <= rB["lo"] and rB["hi"] <= sp.Rational(7, 2)) if c3 else None
    lines += ["", f"bulk proxy A = {A_LIST[-1]}:",
              "C1 (reading A exact): holds (factored forms above)",
              f"C2 (reading A, x* > phi, no saturation): {'holds' if c2 else 'FAILS'}",
              f"C3 (reading B, bound minimum in (0.5, 6)): {'holds' if c3 else 'FAILS'}",
              f"C4 (reading B, minimum in [2.5, 3.5]): {'not scored' if c4 is None else ('holds' if c4 else 'FAILS')}"]
    out = "\n".join(lines) + "\n"
    print(out)
    (HERE / "cells.out.txt").write_text(out)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
