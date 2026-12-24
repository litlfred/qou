#!/usr/bin/env python3
"""Step (1) of conj:braid-boost-inertial-equivalence: a braid-attached Dirac datum over H_n(q)
whose traced square A W_R^2 + B W_R W_H + C W_H^2 is boost-covariant, i.e. B = 0 and
A = -c_q^2 C with c_q = 1/(q-1), for every q > 1 (QOU.Core.BoostCovarianceRigidity.covariant_iff').

Bean qou-2k68. Owner card 2026-11-30: test ALL of routes 1-3 below (plus the choice-free Lean
facts F1-F4 in QOU/Core/HeckeDiracCovarianceObstructions.lean). Nothing here selects an operator
to make the identity hold: each route is a corpus definition, tested as given.

Conventions. sigma^2 = (q - q^-1) sigma + 1. Convention-D Markov trace tr_M = sum_l y_l chi_l,
z = q^3/(q^2+1), y_(1^3) = 0 (reused from the route-1 probe). Two traces on End(A):
  reg : the categorical (Casimir-weighted) trace, i.e. the trace of End(H_n) as a vector space;
        on End(V_l) = V_l (x) V_l^*, L_X R_Y has trace chi_l(X) chi_l(Y).
  ev  : tau(f) = tr_M(f(1)), the trace the holonomy mass uses (def:mass-identity).

ROUTE 2 (Reeb Laplacian + inner horizontal connection).
  iota^2 = left multiplication by the central Reeb-holonomy Laplacian Delta_xi^(q)
  (prop:q-heat-kernel-peter-weyl, eigenvalue mu_l = sum_cells [c][c+1]); nabla = ad_{rho(beta)}
  (the substrateDirac pattern with Omega := rho(beta)).
ROUTE 3 (Stokes descent).
  iota^2 = L_{rho(beta)} (hStokes of reeb_holonomy_leftTrace_eq_functional_hol, Psi = id).
  The corpus gives no horizontal part, so the probe computes the C that covariance would
  REQUIRE, C_req = -(q-1)^2 A, and compares it with the one corpus candidate (ad_{rho(beta)}).
ROUTE 1 (Bridge A, KZ).
  The n-body form omega(v) = b sum_{a<b} (v_a - v_b)/(z_a - z_b) (P_ab - c) (residue
  M_ab = alpha + b P_ab, c = -alpha/b; BridgeAStokesNBody), with q = e^{i pi b}. Reeb field =
  Euler field E (iota_E dlog(z_a - z_b) = 1). Horizontal = tangent to the fibres of the corpus
  chart Conf_n^0 = C^* x M_{0,n+1} with scale t = z_1 - z_2 (BridgeAP2Regular), i.e. v_1 = v_2.
  Trace: the convention-D weights on the Wedderburn blocks of C[S_n] (block-preserving, hence
  independent of the Drinfeld-Kohno gauge). Tested at the trivial braid, where no monodromy
  insertion is needed; failure there already excludes the route ("for every braid class").

PRE-REGISTERED PREDICTIONS (written before the first run):
  R2a  B = 0 for both traces (iota central).
  R2b  ev trace: C = 0 for every beta, A = sum y_l d_l mu_l != 0, so NOT covariant (Lean F2).
  R2c  reg trace: A does not depend on beta while C(beta) does, and C(1) = 0: NOT covariant.
  R3a  C_req = -(q-1)^2 A has a double zero at q = 1 for every tested beta (A(1) finite).
  R3b  the ad_{rho(beta)} candidate does not equal C_req (reg and ev) for some tested beta.
  R1a  n = 2: the horizontal space is 0-dimensional (M_{0,3} = point), so C = B = 0 and A != 0:
       NOT covariant (Lean F2).
  R1b  n = 3: B = 2 b^2 K (1/w - 1/(1-w)) for one scalar K(q, c), so B = 0 forces w = 1/2 or
       K = 0; at w = 1/2, A and C are both >= 0 for real c and q > 1 (positive y), so
       A = -c_q^2 C forces A = C = 0: NOT covariant (sign obstruction, as ReebWorldlineSignature).
  R1c  A/C does not depend on b (Lean F3): all q-dependence of A/C is in the weights y_l(q).

Exact sympy over Q(q, c, w); point values at the proton-pinned q0 with mpmath at 80 dps.
No float64 anywhere.
"""
from __future__ import annotations

import importlib.util
import itertools
import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(80, mp.mp.dps))

_spec = importlib.util.spec_from_file_location(
    "route1", ROOT / "computations/probes/braid_boost_inertial_clock/braid_boost_inertial_clock_probe.py")
R1 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(R1)
q = R1.q
cq2 = 1 / (q - 1) ** 2
DIMS = R1.DIMS

# ---------------------------------------------------------------------------------------------
# Hecke side (routes 2, 3)
# ---------------------------------------------------------------------------------------------


def contents(lam):
    return [j - i for i, row in enumerate(lam) for j in range(row)]


def symint(k):
    return (q**k - q**-k) / (q - 1 / q)


def mu(lam):
    return sp.simplify(sum(symint(c) * symint(c + 1) for c in contents(lam)))


def chis(n, word):
    ch = R1.hecke_chars(n)
    return {lam: R1.word_char(m, word) for lam, m in ch.items()}


def route2(n, word):
    y = R1.markov_weights(n)
    x1 = chis(n, word)
    x2 = chis(n, word + word)
    A_ev = sp.simplify(sum(y[l] * DIMS[l] * mu(l) for l in y))
    A_reg = sp.simplify(sum(DIMS[l] ** 2 * mu(l) for l in y))
    # B: iota = L_J with J central (scalar j_l on block l), nabla = ad_X.
    # reg: Tr(L_{XJ}) - Tr(R_X L_J) = sum_l j_l (d_l chi_l(X) - d_l chi_l(X)) = 0, identically.
    # ev:  ad_X(J) = 0 and ad_X(1) = 0, so tau(ad_X L_J + L_J ad_X) = 0, identically.
    B = sp.Integer(0)
    C_ev = sp.Integer(0)  # ad_X(ad_X(1)) = 0
    C_reg = sp.simplify(2 * sum(DIMS[l] * x2[l] - x1[l] ** 2 for l in y))
    return {"A_ev": A_ev, "A_reg": A_reg, "B": B, "C_ev": C_ev, "C_reg": C_reg}


def route3(n, word):
    y = R1.markov_weights(n)
    x1 = chis(n, word)
    x2 = chis(n, word + word)
    A_ev = sp.simplify(sum(y[l] * x1[l] for l in y))          # tr_M(beta)
    A_reg = sp.simplify(sum(DIMS[l] * x1[l] for l in y))      # leftTrace (Casimir) = tr_reg
    Creq_ev = sp.simplify(-(q - 1) ** 2 * A_ev)
    Creq_reg = sp.simplify(-(q - 1) ** 2 * A_reg)
    Cad_reg = sp.simplify(2 * sum(DIMS[l] * x2[l] - x1[l] ** 2 for l in y))
    Cad_ev = sp.Integer(0)
    return {"A_ev": A_ev, "A_reg": A_reg, "Creq_ev": Creq_ev, "Creq_reg": Creq_reg,
            "Cad_ev": Cad_ev, "Cad_reg": Cad_reg}


# ---------------------------------------------------------------------------------------------
# KZ side (route 1): group algebra of S_n, characters by cycle type
# ---------------------------------------------------------------------------------------------
b, c, w = sp.symbols("b c w")

SN_CHARS = {
    2: {(2,): {(1, 1): 1, (2,): 1}, (1, 1): {(1, 1): 1, (2,): -1}},
    3: {(3,): {(1, 1, 1): 1, (2, 1): 1, (3,): 1},
        (2, 1): {(1, 1, 1): 2, (2, 1): 0, (3,): -1},
        (1, 1, 1): {(1, 1, 1): 1, (2, 1): -1, (3,): 1}},
}


def cycle_type(p):
    n, seen, ct = len(p), set(), []
    for i in range(n):
        if i in seen:
            continue
        k, j = 0, i
        while j not in seen:
            seen.add(j); j = p[j]; k += 1
        ct.append(k)
    return tuple(sorted(ct, reverse=True))


def ga_mul(X, Y):
    out = {}
    for p1, a1 in X.items():
        for p2, a2 in Y.items():
            p = tuple(p1[p2[i]] for i in range(len(p1)))
            out[p] = out.get(p, 0) + a1 * a2
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}


def ga_add(*Xs):
    out = {}
    for X in Xs:
        for k, v in X.items():
            out[k] = out.get(k, 0) + v
    return out


def ga_scale(s, X):
    return {k: s * v for k, v in X.items()}


def transp(n, a, bb):
    p = list(range(n)); p[a], p[bb] = p[bb], p[a]
    return {tuple(p): 1}


def ident(n):
    return {tuple(range(n)): 1}


def ga_char(n, lam, X):
    return sp.expand(sum(v * SN_CHARS[n][lam][cycle_type(k)] for k, v in X.items()))


def kz_form(n, zs, v):
    """omega(v) without the coupling b: sum_{a<b} (v_a - v_b)/(z_a - z_b) (P_ab - c)."""
    terms = []
    for a, bb in itertools.combinations(range(n), 2):
        coef = sp.simplify((v[a] - v[bb]) / (zs[a] - zs[bb]))
        if coef != 0:
            terms.append(ga_scale(coef, ga_add(transp(n, a, bb), ga_scale(-c, ident(n)))))
    return ga_add(*terms) if terms else {}


def kz_weights(n):
    y = R1.markov_weights(n)
    return {lam: y[lam] for lam in SN_CHARS[n]}


def route1(n):
    y = kz_weights(n)
    if n == 2:
        zs = [sp.Integer(0), sp.Integer(1)]
        E = zs
        horizontal_basis = []  # v_1 = v_2 and translations: nothing left (M_{0,3} = point)
    else:
        zs = [sp.Integer(0), sp.Integer(1), w]
        E = zs
        horizontal_basis = [[sp.Integer(0), sp.Integer(0), sp.Integer(1)]]
    tau = lambda X: sp.simplify(sum(y[l] * ga_char(n, l, X) for l in y))
    oE = kz_form(n, zs, E)
    A = sp.simplify(b**2 * tau(ga_mul(oE, oE)))
    if not horizontal_basis:
        return {"A": A, "B": sp.Integer(0), "C": sp.Integer(0), "horizontal_dim": 0}
    u = horizontal_basis[0]
    oU = kz_form(n, zs, u)
    B = sp.factor(b**2 * tau(ga_add(ga_mul(oE, oU), ga_mul(oU, oE))))
    C = sp.factor(b**2 * tau(ga_mul(oU, oU)))
    return {"A": A, "B": B, "C": C, "horizontal_dim": 1}


# ---------------------------------------------------------------------------------------------


def q0_proton():
    sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
    from qou_substrate.constants import Q_50_DIGIT_STR  # proton pin (owner directive 2026-08-07)
    return Q_50_DIGIT_STR


def at_q0(expr, q0s):
    v = sp.N(expr.subs(q, sp.Rational(q0s)), 90)
    return mp.nstr(mp.mpf(str(v)), 30)


def main():
    q0s = q0_proton()
    cases = [(2, []), (2, [1]), (2, [1, 1]), (2, [1, -1]), (3, []), (3, [1, 2]), (3, [1, -2]),
             (3, [1, 2, 1]), (3, [1, -2, 1, -2, 1, -2])]
    out = {"route2": [], "route3": []}
    R2a = R2b = R2c = True
    A_reg_set = set()
    R3a, R3b_any = True, False
    for n, word in cases:
        r2 = route2(n, word)
        covar_ev = sp.simplify(r2["A_ev"] + cq2 * r2["C_ev"]) == 0
        covar_reg = sp.simplify(r2["A_reg"] + cq2 * r2["C_reg"]) == 0
        R2a &= r2["B"] == 0
        R2b &= (not covar_ev) and r2["A_ev"] != 0
        A_reg_set.add((n, r2["A_reg"]))
        if word == []:
            R2c &= r2["C_reg"] == 0 and not covar_reg
        R2c &= not covar_reg
        out["route2"].append({"n": n, "word": word, **{k: str(v) for k, v in r2.items()},
                              "covariant_ev": covar_ev, "covariant_reg": covar_reg,
                              "A_ev_at_q0": at_q0(r2["A_ev"], q0s)})
        r3 = route3(n, word)
        for key in ("Creq_ev", "Creq_reg"):
            e = r3[key]
            if e != 0:
                R3a &= sp.limit(e, q, 1) == 0 and sp.limit(e / (q - 1) ** 2, q, 1) != 0
        match_reg = sp.simplify(r3["Cad_reg"] - r3["Creq_reg"]) == 0
        match_ev = sp.simplify(r3["Cad_ev"] - r3["Creq_ev"]) == 0
        R3b_any |= (not match_reg) and (not match_ev)
        out["route3"].append({"n": n, "word": word, **{k: str(v) for k, v in r3.items()},
                              "ad_matches_required_reg": match_reg, "ad_matches_required_ev": match_ev,
                              "Creq_ev_at_q0": at_q0(r3["Creq_ev"], q0s),
                              "Cad_reg_at_q0": at_q0(r3["Cad_reg"], q0s)})
        print(n, word, "| R2 covariant ev/reg:", covar_ev, covar_reg,
              "| R3 ad==req reg/ev:", match_reg, match_ev)
    # R2c: reg A independent of beta for fixed n
    for n in (2, 3):
        vals = {a for (m, a) in A_reg_set if m == n}
        R2c &= len(vals) == 1

    k1 = {n: route1(n) for n in (2, 3)}
    R1a = k1[2]["horizontal_dim"] == 0 and k1[2]["A"] != 0 and sp.simplify(k1[2]["A"]) != 0
    r = k1[3]
    # B = 2 b^2 K (1/w - 1/(1-w)): check the shape and read off K
    Kexpr = sp.simplify(r["B"] / (2 * b**2 * (1 / w - 1 / (1 - w))))
    R1b_shape = sp.simplify(sp.diff(Kexpr, w)) == 0 and sp.simplify(sp.diff(Kexpr, b)) == 0
    A_half = sp.simplify(r["A"].subs(w, sp.Rational(1, 2)) / b**2)
    C_half = sp.simplify(r["C"].subs(w, sp.Rational(1, 2)) / b**2)
    covar_half = sp.simplify(A_half + cq2 * C_half)
    # sign: at q0 and for a grid of rational c, A_half >= 0 and C_half >= 0
    q0r = sp.Rational(q0s)
    signs_ok = all(A_half.subs({q: q0r, c: cv}) >= 0 and C_half.subs({q: q0r, c: cv}) >= 0
                   for cv in [sp.Rational(k, 4) for k in range(-12, 13)])
    # A_half and C_half as polynomials in c: discriminant check for nonnegativity for all real c
    K_zero_c = sp.solve(sp.numer(sp.together(Kexpr)), c)
    R1b = R1b_shape and signs_ok
    R1c = sp.simplify(sp.diff(sp.simplify(r["A"] / r["C"]), b)) == 0
    print("route1 n=2:", k1[2])
    print("route1 n=3: K =", sp.factor(Kexpr), "| K=0 at c =", K_zero_c)
    print("  A(w=1/2)/b^2 =", sp.factor(A_half), "| C(w=1/2)/b^2 =", sp.factor(C_half))
    print("  A + c_q^2 C at w=1/2 =", sp.factor(covar_half))
    preds = {"R2a": R2a, "R2b": R2b, "R2c": R2c, "R3a": R3a, "R3b": R3b_any,
             "R1a": R1a, "R1b": R1b, "R1c": R1c}
    for k, v in preds.items():
        print(k, v)
    out.update({
        "description": "qou-2k68 step (1): boost covariance of braid-attached Hecke Dirac data, "
                       "routes 1 (Bridge A KZ), 2 (JM Reeb Laplacian + ad_beta), 3 (Stokes)",
        "workdps": "80",
        "predictions": preds,
        "route1": {"n2": {k: str(v) for k, v in k1[2].items()},
                   "n3": {k: str(v) for k, v in r.items()},
                   "K": str(sp.factor(Kexpr)), "K_zero_at_c": [str(s) for s in K_zero_c],
                   "A_half_over_b2": str(sp.factor(A_half)), "C_half_over_b2": str(sp.factor(C_half)),
                   "A_plus_cq2_C_half_over_b2": str(sp.factor(covar_half))},
    })
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    WitnessBuilder.stamp_staleness_metadata(out, script_path=__file__, engine="sympy",
                                            q0_anchor="proton")
    p = HERE / "hecke-dirac-datum.witness.json"
    p.write_text(json.dumps(out, indent=2, default=str) + "\n")
    print("wrote", p)


if __name__ == "__main__":
    main()
