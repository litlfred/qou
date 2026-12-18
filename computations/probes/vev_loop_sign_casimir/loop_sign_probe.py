"""Vev loop sign from the full-twist Casimir: exact check of the preregistered rules.

All arithmetic is exact (sympy). For each channel the full-twist scalar is q^(2k);
we expand q^(2k) - 1 in h = q - 1/q and read the h-linear coefficient and its sign.
"""
import json
from pathlib import Path
import sympy as sp

q, h = sp.symbols("q h", positive=True)


def h_linear(k):
    """Coefficient of h in q^(2k) - 1, with q = (h + sqrt(h^2+4))/2."""
    qh = (h + sp.sqrt(h**2 + 4)) / 2
    return sp.series(qh ** (2 * k) - 1, h, 0, 2).removeO().coeff(h, 1)


def content_sum(shape):
    return sum(j - i for i, row in enumerate(shape) for j in range(row))


channels = {
    "SU2_singlet_Lambda2V": content_sum((1, 1)),       # axiom 5: Lambda^2 V = 1
    "SU2_triplet_Sym2V": content_sum((2,)),
    "U1_particle_antiparticle": sp.Integer(-1),        # e * (-e), e = 1
    "U1_same_sign_pair": sp.Integer(1),
}
lin = {k: sp.simplify(h_linear(v)) for k, v in channels.items()}
assert all(lin[k] == channels[k] for k in channels), lin

observed = {"EM": 1, "vev": -1}
sgn = lambda x: int(sp.sign(x))
rules = {
    "C1_vertex_pair": {"EM": sgn(lin["U1_particle_antiparticle"]),
                       "vev": sgn(lin["SU2_singlet_Lambda2V"])},
    "C2_adjoint_casimir": {"EM": 0, "vev": -sgn(2)},   # C_A(U1)=0, C_A(SU2)=2
}
# C3: b0 with SM matter (recorded, excluded from passing: imports matter content)
b0 = {"U1Y": sp.Rational(-41, 6), "SU2": sp.Rational(19, 6)}
rules["C3_beta_sm_matter_EXCLUDED"] = {"EM": -sgn(b0["U1Y"]), "vev": -sgn(b0["SU2"])}

results = {
    "h_linear_coeff": {k: str(v) for k, v in lin.items()},
    "observed_sign": observed,
    "rules": {r: {**p, "matches_both": p == observed} for r, p in rules.items()},
}
passing = [r for r, p in rules.items() if p == observed and "EXCLUDED" not in r]
results["passing_casimir_rules"] = passing
results["verdict"] = ("scope (a) negative: no corpus-fixed Casimir channel gives both signs"
                      if not passing else "candidate rule found")
Path(__file__).with_name("loop_sign_results.json").write_text(json.dumps(results, indent=2) + "\n")
print(json.dumps(results, indent=2))
