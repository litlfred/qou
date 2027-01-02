"""N43: which channel the brane's own U(1)s feed (see PREREGISTRATION.md).

Exact sympy, symbolic q, never reads q0. Spinor module S = F1 (+) F(-1) on the Podles sphere; the
weights of the torus characters come from corpus Lean (PodlesSpinorModule.lean: torus_F,
torus_spinor_plus/minus, spinor_total_weight_zero). Channel parts of diag(w+, w-): vector
(w+ + w-)/2, scalar (w+ - w-)/2. Claims H1-H4.
"""
import json
from pathlib import Path
import sympy as sp
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB

q = sp.symbols('q', positive=True)
H = Path(__file__).resolve().parent
G = sp.diag(1, -1)


def parts(M):
    return sp.simplify(M.trace() / 2), sp.simplify((G * M).trace() / 2)


res = {}
orb = sp.diag(1, -1)          # right translation by chi_u acts on F n by u^n: n = +1, -1
spin = sp.diag(-1, 1)         # spin weight added in S3 so that the total weight is zero
V, S = parts(orb)
res["H1"] = {"orbital_generator": str(list(orb.diagonal())), "equals_Gamma": orb == G,
             "vector": str(V), "scalar": str(S), "holds": orb == G and V == 0}
tot = orb + spin
V, S = parts(tot)
res["H2"] = {"total_generator": str(list(tot.diagonal())), "vector": str(V), "scalar": str(S),
             "holds": V == 0 and S == 0}
a, b = sp.symbols('a b')
V, S = parts(a * orb + b * spin)
c = sp.symbols('c')
Vg, Sg = parts(a * orb + b * spin + c * sp.eye(2))     # adjoin a global phase c
res["H3"] = {"lattice_vector_part": str(V), "lattice_scalar_part": str(S),
             "with_global_phase_vector_part": str(Vg),
             "holds": V == 0 and sp.simplify(Vg - c) == 0}


def qint(n):
    return sp.cancel((q**n - q**(-n)) / (q - 1 / q))


def gens(l2):
    d = l2 + 1
    ms = [sp.Rational(-l2, 2) + i for i in range(d)]
    l = sp.Rational(l2, 2)
    K = sp.diag(*[q**(2 * m) for m in ms])
    E, F = sp.zeros(d, d), sp.zeros(d, d)
    for i, m in enumerate(ms):
        if i + 1 < d:
            E[i + 1, i] = qint(l - m)
        if i - 1 >= 0:
            F[i - 1, i] = qint(l + m)
    return K, E, F


def casimir(K, E, F):
    return F * E + (q * K + K.inv() / q) / (q - 1 / q)**2


h4 = {}
for l2 in (1, 2, 3):
    K, E, F = gens(l2)
    d = l2 + 1
    assert sp.simplify(E * F - F * E - (K - K.inv()) / (q - 1 / q)) == sp.zeros(d, d)
    C = sp.simplify(casimir(K, E, F))
    scalar = sp.simplify(C - C[0, 0] * sp.eye(d)) == sp.zeros(d, d)
    # dual rep via the antipode of Delta(E) = E(x)K + 1(x)E, Delta(F) = F(x)1 + K^-1(x)F:
    # S(K) = K^-1, S(E) = -E K^-1, S(F) = -K F;  rho*(X) = rho(S(X))^T
    Kd, Ed, Fd = K.inv().T, (-E * K.inv()).T, (-K * F).T
    rel = sp.simplify(Ed * Fd - Fd * Ed - (Kd - Kd.inv()) / (q - 1 / q)) == sp.zeros(d, d)
    Cd = sp.simplify(casimir(Kd, Ed, Fd))
    dual_scalar = sp.simplify(Cd - Cd[0, 0] * sp.eye(d)) == sp.zeros(d, d)
    same = sp.simplify(Cd[0, 0] - C[0, 0]) == 0
    Ss = sp.kronecker_product(C, sp.eye(2))
    sup = sp.simplify((sp.kronecker_product(sp.eye(d), G) * Ss).trace())
    h4[str(l2)] = {"casimir_value": str(sp.factor(C[0, 0])), "scalar_on_V_l": bool(scalar),
                   "dual_is_rep": bool(rel), "dual_scalar": bool(dual_scalar),
                   "same_value_on_dual (C-even)": bool(same), "supertrace_on_S_l": str(sup)}
res["H4"] = {"by_2l": h4, "holds": all(v["scalar_on_V_l"] and v["dual_is_rep"] and v["dual_scalar"]
                                        and v["same_value_on_dual (C-even)"] and v["supertrace_on_S_l"] == "0"
                                        for v in h4.values())}
res["all_hold"] = all(res[k]["holds"] for k in ("H1", "H2", "H3", "H4"))
res["verdict"] = ("The brane U(1)s feed the scalar (Gamma) channel or nothing; the Casimir is trace-channel "
                  "but C-even and a function of l, not a field. The only corpus U(1) with a vector part "
                  "is the global phase = strand gl(1) = writhe phase (excluded by F3). Scope (a).")
print(json.dumps(res, indent=1))
(H / "n43-brane-u1-channels.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(
    {"description": "N43 brane U(1) channels: exact sympy, symbolic q; preregistered claims H1-H4", **res},
    'proton'), script_path=__file__, engine="sympy", q0_anchor="proton"), indent=1) + "\n")
