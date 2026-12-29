#!/usr/bin/env python3
"""Premise sources for the Higgs / v_weak Conditional rows. See PREREGISTRATION.md.
Exact sympy identities; mpmath 60 dps for the one comparison (EM tree), which uses a measured value."""
import json, os
import sympy as sp
from mpmath import mp, mpf
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)

q = sp.symbols("q", positive=True)
qi = 1 / q
qint = lambda n: sp.simplify((q**n - q**-n) / (q - qi))
out = {}

# P1: sigma on V(x)V, Hecke normalisation sigma = q on Sym^2, -q^-1 on Lambda^2
eig_sym, eig_alt = q**8, (-qi)**8
out["P1"] = {
    "sigma8_eigen_sym": str(eig_sym), "sigma8_eigen_alt": str(eig_alt),
    "qdim_sym": str(sp.expand(sp.simplify(qint(3)))), "qdim_alt": "1",
    "sym_dominant_for_q_gt_1": bool(sp.simplify(eig_sym - eig_alt).subs(q, sp.Rational(11, 10)) > 0),
    "note": "dominant channel of every positive 2-strand word sigma^(2k), k>=1, is Sym^2 = V1",
}
# P2 (a) Iwahori T = q sigma
T_eigs = [q * q, q * (-qi)]
mean_abs = sp.simplify((T_eigs[0] + 1) / 2)
tree_pref = sp.simplify(q * qint(2) / 2)
zD = q**3 / (q**2 + 1)
out["P2"] = {
    "T_eigenvalues": [str(e) for e in T_eigs],
    "a_mean_abs_eq_q[2]/2": sp.simplify(mean_abs - tree_pref) == 0,
    "b_zD_[2]_eq_q2": sp.simplify(zD * qint(2) - q**2) == 0,
    "b_q[2]/2_eq_q3/(2zD)": sp.simplify(tree_pref - q**3 / (2 * zD)) == 0,
}
# consistency: same rule on the EM tree q[9][10] -> q[2]/2 [9][10]
with mp.workdps(60):
    q0 = q_at(mp.dps)
    qn = lambda n: (q0**n - q0**-n) / (q0 - 1 / q0)
    em_published = q0 * qn(9) * qn(10)
    em_with_rule = q0 * qn(2) / 2 * qn(9) * qn(10)
    ainv = mpf("137.035999177")   # CODATA 2022, comparison only
    out["P2"]["EM_check"] = {
        "q[9][10]": mp.nstr(em_published, 15), "q[2]/2[9][10]": mp.nstr(em_with_rule, 15),
        "alpha_inv_CODATA2022": "137.035999177",
        "rel_dev_published_tree": mp.nstr((em_published - ainv) / ainv, 6),
        "rel_dev_rule_applied": mp.nstr((em_with_rule - ainv) / ainv, 6),
        "rule_consistent_within_1e-4": bool(abs((em_with_rule - ainv) / ainv) < mpf("1e-4")),
    }
path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "probe.out.json")
json.dump(out, open(path, "w"), indent=1, sort_keys=True, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
