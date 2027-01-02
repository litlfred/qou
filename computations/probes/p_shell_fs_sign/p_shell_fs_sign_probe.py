"""3P fine-structure ordering in p2 (C) and p4 (O) from the hole sign (bean qou-zf1c, check O3).

Exact rationals only. Preregistration: PREREGISTRATION.md in this directory (commit 3f8c109ed2).
zeta > 0 is taken from computations/probes/zeta_sign_dirac/ (conditional on H1' of PR 15896).
"""
import itertools
import json
import pathlib
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

from sympy import Rational, Symbol, simplify

HALF = Rational(1, 2)
ORBITALS = [(ml, ms) for ml in (1, 0, -1) for ms in (HALF, -HALF)]
zeta = Symbol("zeta", positive=True)


def stretched_A(n_el):
    """Return (A in units of zeta, number of determinants with M_L = 1, M_S = 1)."""
    dets = [d for d in itertools.combinations(ORBITALS, n_el)
            if sum(o[0] for o in d) == 1 and sum(o[1] for o in d) == 1]
    # Diagonal element of sum l_z s_z in the (single) determinant; L = S = 1, so A = <sum l_z s_z> / (L S).
    a_vals = [sum(o[0] * o[1] for o in d) for d in dets]
    return a_vals, len(dets)


def levels(A):
    L, S = 1, 1
    return {J: A * Rational(J * (J + 1) - L * (L + 1) - S * (S + 1), 2) for J in (0, 1, 2)}


out = {}
for name, n in (("C_2p2", 2), ("O_2p4", 4)):
    a_vals, ndet = stretched_A(n)
    assert ndet == 1, (name, ndet)
    A = a_vals[0] * zeta
    E = levels(A)
    lowest = min(E, key=lambda J: E[J].subs(zeta, 1))
    ratio = simplify((E[2] - E[1]) / (E[1] - E[0]))
    out[name] = {"n_electrons": n, "determinants_ML1_MS1": ndet, "A_over_zeta": str(a_vals[0]),
                 "E_J_over_zeta": {str(J): str(simplify(E[J] / zeta)) for J in E},
                 "lowest_J": lowest, "lande_ratio": str(ratio)}

nist = {"C_2p2": {"levels_cm": {0: Rational(0), 1: Rational("16.40"), 2: Rational("43.40")}, "lowest_J": 0},
        "O_2p4": {"levels_cm": {2: Rational(0), 1: Rational("158.265"), 0: Rational("226.977")}, "lowest_J": 2}}
checks = {}
checks["S1_ordering"] = all(out[k]["lowest_J"] == nist[k]["lowest_J"] for k in out)
checks["S2_particle_hole"] = (Rational(out["C_2p2"]["A_over_zeta"]) == HALF
                              and Rational(out["O_2p4"]["A_over_zeta"]) == -HALF)
s3 = {}
for k in out:
    lv = nist[k]["levels_cm"]
    meas = (lv[2] - lv[1]) / (lv[1] - lv[0])
    rel = (Rational(2) - meas) / meas
    from decimal import Decimal as _Dec
    _meas_d = _Dec(int(meas.p)) / _Dec(int(meas.q))
    _rel_d = _Dec(int(rel.p)) / _Dec(int(rel.q))
    s3[k] = {"measured_ratio": str(meas), "measured_ratio_float_display": f"{_meas_d:.4f}",
             "relative_residual_display": f"{_rel_d * 100:+.2f} %", "pass_25pct": bool(abs(rel) <= Rational(1, 4))}
checks["S3_lande_not_blind"] = s3

witness = {"probe": "p_shell_fs_sign_probe", "bean": "qou-zf1c", "preregistration_commit": "3f8c109ed2",
           "condition": "zeta > 0 from zeta_sign_dirac, conditional on H1' (PR 15896)",
           "results": out, "checks": checks,
           "comparison_data": "NIST ASD (SRD 78) C I and O I 2p ground-term levels; comparison only"}
path = pathlib.Path(__file__).with_name("p-shell-fs-sign.witness.json")
path.write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(witness, "independent",
    reason="reads no value of q0: exact symbolic rational spin-orbit matrix elements on p^n shells"), script_path=__file__, engine="sympy", q0_anchor=False), indent=2, default=str) + "\n")
print(json.dumps(witness, indent=2, default=str))
