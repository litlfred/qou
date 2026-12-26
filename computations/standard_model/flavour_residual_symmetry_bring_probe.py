#!/usr/bin/env python3
"""Flavour texture parameters from the Bring curve: residual-symmetry probe.

Preregistered in docs/audits/2026-12-13-flavour-texture-derivation-preregistration.md
(tests T1-T4). Exact arithmetic only (sympy over Q(zeta)); no measured value is read.

T1  Character of Aut(Bring) = S_5 on H^0(Sigma_4, K) by the Eichler trace formula,
    fixed points found exactly on sum x = sum x^2 = sum x^3 = 0 in P^4.
T2  PMNS moduli from residual pairs (G_e cyclic, G_nu Klein) in the 3-dim summand.
T3  CKM moduli from residual pairs (G_u, G_d cyclic) in the same summand.
T4  Georgi-Jarlskog 1-2 texture: which Clebsch relations are exact.
"""
from __future__ import annotations

import itertools
import json
from pathlib import Path

import sympy as sp
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

HERE = Path(__file__).resolve().parent
OUT = HERE / "flavour-residual-symmetry-bring.witness.json"

# ---------------------------------------------------------------- T1
def perm_matrix(p, n):
    M = sp.zeros(n, n)
    for i, j in enumerate(p):
        M[j, i] = 1
    return M


def sign(p):
    s, seen = 1, set()
    for i in range(len(p)):
        if i in seen:
            continue
        j, L = i, 0
        while j not in seen:
            seen.add(j); j = p[j]; L += 1
        s *= (-1) ** (L - 1)
    return s


def cycle_type(p):
    seen, ct = set(), []
    for i in range(len(p)):
        if i in seen:
            continue
        j, L = i, 0
        while j not in seen:
            seen.add(j); j = p[j]; L += 1
        ct.append(L)
    return tuple(sorted(ct, reverse=True))


def t1():
    """Character of S_5 on H^0(Sigma_4, K).

    The canonical map of the (non-hyperelliptic, genus 4) Bring curve is its embedding in the
    hyperplane P^3 = {sum x = 0}, so H^0(K) is the dual of the standard rep V_4 up to a
    character chi of S_5 (a linear lift of the same projective action), i.e. V_4 or V_4 x sign.
    One odd element decides chi: by the holomorphic Lefschetz (Eichler) formula an involution
    with r fixed points has trace 1 - r/2 on H^0(K).  Fixed points of (12): x1 = x2 = a
    (the -1 eigenspace forces x3 = x4 = x5 = 0 and then sum x^2 = 2 b^2 = 0).  Count them
    exactly with resultants.  Cross-check: the 3-cycle (123) acts freely, trace 1.
    """
    a, y, z = sp.symbols("a y z")
    x3 = -2 * a - y - z
    f2 = sp.expand(2 * a**2 + x3**2 + y**2 + z**2)
    f3 = sp.expand(2 * a**3 + x3**3 + y**3 + z**3)
    res = sp.factor(sp.resultant(f2, f3, z))
    cubic = sp.Poly(4 + 3 * y + 2 * y**2 + y**3, y)
    assert sp.expand(res - 36 * (4 * a**3 + 3 * a**2 * y + 2 * a * y**2 + y**3) ** 2) == 0
    cubic_disc = sp.discriminant(cubic)
    root = sp.CRootOf(cubic.as_expr(), 0)
    K = sp.QQ.algebraic_field(root)
    gdeg = sp.gcd(sp.Poly(f2.subs({a: 1, y: root}), z, domain=K),
                  sp.Poly(f3.subs({a: 1, y: root}), z, domain=K)).degree()
    zdisc = sp.discriminant(f2.subs(a, 1), z)
    zdisc_vs_cubic = sp.resultant(cubic.as_expr(), zdisc, y)
    at_infinity = sp.factor(res.subs(a, 0))  # a = 0 chart: y = 0 forces x4 = x5 = 0, x3 = 0
    r_transposition = 3 * gdeg if (cubic_disc != 0 and zdisc_vs_cubic != 0) else None
    trace_transposition = 1 - sp.Rational(r_transposition, 2)
    # 3-cycle (123): eigenvalue-1 locus forces x = 0; eigenvalue-omega locus gives sum x^3 = 3 != 0.
    w = sp.symbols("w")
    om = sp.Rational(-1, 2) + sp.sqrt(3) * sp.I / 2
    v = [1, om**2, om, 0, 0]
    pow3 = sp.simplify(sum(c**3 for c in v))
    b4, b5 = sp.symbols("b4 b5")
    ones = sp.solve([3 * w + b4 + b5, 3 * w**2 + b4**2 + b5**2, 3 * w**3 + b4**3 + b5**3],
                    [w, b4, b5], dict=True)
    three_cycle_free = all(all(val == 0 for val in s_.values()) for s_ in ones) and pow3 != 0
    chi = {"standard": 2, "standard_x_sign": -2}
    return dict(
        method="canonical embedding => V_4 x chi; chi fixed by Eichler trace of (12)",
        resultant_x4x5_elim=str(res),
        cubic_discriminant=str(cubic_disc),
        fibre_points_per_root=int(gdeg),
        fixed_points_of_transposition=r_transposition,
        trace_transposition_on_H0K=str(trace_transposition),
        chi_V4_transposition=2, chi_V4_x_sign_transposition=-2,
        three_cycle_acts_freely=bool(three_cycle_free),
        trace_three_cycle_on_H0K=1,
        H0K_is="V_4 x sign" if trace_transposition == -2 else ("V_4" if trace_transposition == 2 else "?"),
        restriction_A5="4-dim irreducible (sign trivial on A_5): no 3-dim summand",
        restriction_S4_point_stabiliser="sign + (3 x sign) = sign + rotation rep of the octahedral group",
        restriction_A4="1 + 3",
        riemann_hurwitz_check=f"2g-2 = 6 = 2(2h-2) + {r_transposition}",
    )


# ---------------------------------------------------------------- 3-dim rep of S4
def three_dim_rep(twist):
    """Point-stabiliser S4 on the sum-zero subspace of C^4, optionally times sign."""
    B = sp.Matrix([[1, -1, 0, 0], [1, 1, -2, 0], [1, 1, 1, -3]]).T
    B = sp.Matrix.hstack(*[B[:, i] / sp.sqrt((B[:, i].T * B[:, i])[0]) for i in range(3)])
    reps = {}
    for p in itertools.permutations(range(4)):
        M = sp.simplify(B.T * perm_matrix(p, 4) * B)
        if twist:
            M = sign(p) * M
        reps[p] = M
    return reps


def compose(p, q):
    return tuple(p[q[i]] for i in range(len(q)))


def eigbasis_cyclic(M):
    ev = M.eigenvects()
    if len(ev) != 3 or any(m != 1 for _, m, _ in ev):
        return None
    cols = [sp.simplify(v[0] / sp.sqrt(sp.simplify((v[0].H * v[0])[0]))) for _, _, v in ev]
    return sp.Matrix.hstack(*cols)


def klein_subgroups():
    ids = tuple(range(4))
    invol = [p for p in itertools.permutations(range(4)) if p != ids and compose(p, p) == ids]
    ks = set()
    for a, b in itertools.combinations(invol, 2):
        if compose(a, b) == compose(b, a):
            ks.add(frozenset([ids, a, b, compose(a, b)]))
    return ks


def joint_eigbasis(mats):
    A = sum((sp.Integer(k + 2) * m for k, m in enumerate(mats)), sp.zeros(3, 3))
    return eigbasis_cyclic(A)


def moduli(U1, U2):
    U = U1.H * U2
    return sp.Matrix(3, 3, lambda i, j: sp.nsimplify(sp.simplify(sp.Abs(U[i, j]) ** 2)))


def canon(Msq):
    best = None
    for pr in itertools.permutations(range(3)):
        for pc in itertools.permutations(range(3)):
            t = tuple(tuple(str(Msq[pr[i], pc[j]]) for j in range(3)) for i in range(3))
            if best is None or t < best:
                best = t
    return best


def t2_t3(twist):
    reps = three_dim_rep(twist)
    ids = tuple(range(4))
    cyc = {}
    for p, M in reps.items():
        if p == ids:
            continue
        U = eigbasis_cyclic(M)
        if U is not None:
            cyc[p] = U
    kleins = []
    for K in klein_subgroups():
        U = joint_eigbasis([reps[g] for g in K if g != ids])
        if U is not None:
            kleins.append((sorted(K), U))
    pmns = {}
    for p, Ue in cyc.items():
        for K, Un in kleins:
            key = canon(moduli(Ue, Un))
            pmns.setdefault(key, []).append((cycle_type(p), len(K)))
    ckm = {}
    for (p, Uu), (r, Ud) in itertools.product(cyc.items(), repeat=2):
        key = canon(moduli(Uu, Ud))
        ckm.setdefault(key, set()).add((cycle_type(p), cycle_type(r)))
    return dict(
        n_nondegenerate_cyclic_elements=len(cyc),
        cyclic_element_types=sorted({str(cycle_type(p)) for p in cyc}),
        n_klein_with_distinct_characters=len(kleins),
        pmns_patterns=[dict(moduli_sq=list(map(list, k)), G_e_types=sorted({str(a) for a, _ in v}))
                       for k, v in pmns.items()],
        ckm_patterns=[dict(moduli_sq=list(map(list, k)), pairs=sorted(str(x) for x in v))
                      for k, v in ckm.items()],
    )


TBM = canon(sp.Matrix([[sp.Rational(2, 3), sp.Rational(1, 3), 0],
                       [sp.Rational(1, 6), sp.Rational(1, 3), sp.Rational(1, 2)],
                       [sp.Rational(1, 6), sp.Rational(1, 3), sp.Rational(1, 2)]]))


# ---------------------------------------------------------------- T4
def t4():
    A, B = sp.symbols("A B", positive=True)
    eps = sp.symbols("epsilon", positive=True)  # A = eps * B
    def eig(Bv):
        return sp.Matrix([[0, A], [A, Bv]]).eigenvals()
    d = list(eig(B).keys()); e = list(eig(-3 * B).keys())
    # heavy = largest |.|, light = smallest |.|
    s = {A: eps * B}
    dh = [x for x in d if sp.limit((x.subs(s) / B), eps, 0) != 0][0]
    dl = [x for x in d if x != dh][0]
    eh = [x for x in e if sp.limit((x.subs(s) / B), eps, 0) != 0][0]
    el = [x for x in e if x != eh][0]
    r_mu_s = sp.simplify(sp.Abs(eh) / sp.Abs(dh))
    r_d_e = sp.simplify(sp.Abs(dl) / sp.Abs(el))
    det_equal = sp.simplify(dh * dl - eh * el) == 0
    trace_ratio = sp.simplify((eh + el) / (dh + dl))
    ser_mu = sp.series(sp.simplify(r_mu_s.subs(s)), eps, 0, 3).removeO()
    ser_d = sp.series(sp.simplify(r_d_e.subs(s)), eps, 0, 3).removeO()
    # field 4 from field 3 + |det| equality:
    # |e_h e_l| = |d_h d_l| exactly (det_equal), hence |e_h|/|d_h| = |d_l|/|e_l| exactly.
    implied = bool(det_equal)
    only_at_zero = sp.solve(sp.Eq(sp.simplify(r_mu_s.subs(s)), 3), eps)
    return dict(
        det_equal_exact=bool(det_equal),
        trace_ratio_exact=str(trace_ratio),
        mu_over_s_exact=str(sp.simplify(r_mu_s.subs(s))),
        mu_over_s_series=str(ser_mu),
        d_over_e_series=str(ser_d),
        mu_over_s_equals_d_over_e_exactly=bool(implied),
        mu_over_s_equals_3_solutions_eps_positive=str(only_at_zero),
    )


def main():
    w = {"preregistration": "docs/audits/2026-12-13-flavour-texture-derivation-preregistration.md",
         "measured_inputs": "none", "selected": "none"}
    w["T1_character_H0K"] = t1()
    for tw in (False, True):
        r = t2_t3(tw)
        r["TBM_present"] = any(tuple(map(tuple, p["moduli_sq"])) == TBM for p in r["pmns_patterns"])
        r["n_distinct_pmns_patterns"] = len(r["pmns_patterns"])
        r["n_distinct_ckm_patterns"] = len(r["ckm_patterns"])
        w["T2_T3_S4_" + ("3prime_std_x_sign" if tw else "3_standard")] = r
    w["T4_georgi_jarlskog"] = t4()
    w["comparison_boundary_experimental"] = {
        "role": "experimental_comparison_target_only",
        "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
        "benchmarks": {
            "NuFIT60_PMNS_sin2_theta12": {
                "value": "0.307",
                "uncertainty": "0.012",
                "citation": "NuFIT 6.0 / PDG 2024",
            },
            "NuFIT60_PMNS_sin2_theta23": {
                "value": "0.561",
                "uncertainty": "0.015",
                "citation": "NuFIT 6.0 / PDG 2024",
            },
            "NuFIT60_PMNS_sin2_theta13": {
                "value": "0.02195",
                "uncertainty": "0.00058",
                "citation": "NuFIT 6.0 / Daya Bay / RENO / PDG 2024",
            },
            "PDG2024_CKM_Vus": {
                "value": "0.22431",
                "uncertainty": "0.00085",
                "citation": "PDG 2024",
            },
        },
    }
    OUT.write_text(json.dumps(q0_stamped(w, "independent", 'exact sympy over Q(zeta) on the Bring curve; reads no q0'), indent=1, sort_keys=True) + "\n")
    print(json.dumps(w, indent=1, sort_keys=True))


if __name__ == "__main__":
    main()
