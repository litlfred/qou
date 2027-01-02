"""N43 C1: the photon's chiral vertex sigma0 sigma1^-1 as a vector-channel term (see PREREGISTRATION.md).

Exact sympy, symbolic q, never reads q0. The (2,1) representation rho of H_3(q) on the multiplicity
space M of V_{1/2} in V^{(x)3} (quantum Schur-Weyl, Jimbo). Hecke relation s^2 = h s + 1.
Vector part of X on M = (1/2) tr X (PR 14212, G3), independent of the Gamma reading.
"""
import json
from pathlib import Path
import sympy as sp
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB

q = sp.symbols('q', positive=True)
h = q - 1 / q
br = q + 1 / q
H = Path(__file__).resolve().parent
I2 = sp.eye(2)

# (2,1) rep: s0 diagonal in the seminormal basis, s1 solved from the Hecke and braid relations.
s0 = sp.diag(q, -1 / q)
x, w, z = sp.symbols('x w z')
s1g = sp.Matrix([[x, 1], [z, w]])
eqs = list((s1g * s1g - h * s1g - I2).applyfunc(sp.expand)) + list((s0 * s1g * s0 - s1g * s0 * s1g).applyfunc(sp.expand))
sols = [s for s in sp.solve(eqs, [x, w, z], dict=True)
        if sp.simplify(s1g.subs(s) - s0) != sp.zeros(2, 2) and sp.simplify(s1g.subs(s) + s0 - h * I2) != sp.zeros(2, 2)]
s1 = s1g.subs(sols[0]).applyfunc(sp.simplify)
assert sp.simplify(s1 * s1 - h * s1 - I2) == sp.zeros(2, 2)
assert sp.simplify(s0 * s1 * s0 - s1 * s0 * s1) == sp.zeros(2, 2)


def tr_half(X):
    return sp.simplify(X.trace() / 2)


res = {"rho_sigma0": str(s0), "rho_sigma1": str(s1)}
V = s0 * s1.inv()
Vm = s0.inv() * s1
chi_s0 = sp.simplify(s0.trace())
chi_s0s1 = sp.simplify((s0 * s1).trace())
vec = tr_half(V)
res["V1"] = {"chi_sigma0": str(chi_s0), "chi_sigma0sigma1": str(chi_s0s1), "vector_part": str(vec),
             "holds": bool(sp.simplify(vec + (1 + h**2) / 2) == 0 and sp.simplify(chi_s0s1 + 1) == 0
                           and sp.simplify(chi_s0 - h) == 0)}

vec_m = tr_half(Vm)
vec_bar = sp.simplify(vec.subs(q, 1 / q))  # bar: q -> 1/q together with sigma -> sigma^-1 (the mirror)
vec_mbar = sp.simplify(vec_m.subs(q, 1 / q))
res["V2"] = {"vector_part_mirror": str(vec_m), "vector_part_bar_of_mirror": str(vec_mbar),
             "mirror_even": bool(sp.simplify(vec_m - vec) == 0),
             "bar_even": bool(sp.simplify(vec_mbar - vec) == 0)}
res["V2"]["holds"] = res["V2"]["mirror_even"] and res["V2"]["bar_even"]

p0, p1, p01 = sp.symbols('phi0 phi1 phi01')
gam = I2 + p0 * s0 + p1 * s1 + p01 * V
gtr = tr_half(gam)
res["V3"] = {"half_trace_photon": str(sp.expand(gtr)),
             "holds": bool(sp.simplify(gtr - (1 + h * (p0 + p1) / 2 - p01 * (1 + h**2) / 2)) == 0)}

# V4: two Gamma readings on M (sign of sigma0, sign of sigma1); split X = V 1 + S Gamma + odd.
def split(X, G):
    even = (X + G * X * G) / 2
    return sp.simplify(even.trace() / 2), sp.simplify((G * even).trace() / 2)


G0 = ((2 * s0 - h * I2) / br).applyfunc(sp.simplify)
G1 = ((2 * s1 - h * I2) / br).applyfunc(sp.simplify)
assert sp.simplify(G0 * G0 - I2) == sp.zeros(2, 2) and sp.simplify(G1 * G1 - I2) == sp.zeros(2, 2)
v0, sc0 = split(V, G0)
v1, sc1 = split(V, G1)
res["V4"] = {"reading_sign_sigma0": {"vector": str(v0), "scalar": str(sp.factor(sc0))},
             "reading_sign_sigma1": {"vector": str(v1), "scalar": str(sp.factor(sc1))},
             "vector_reading_independent": bool(sp.simplify(v0 - v1) == 0 and sp.simplify(v0 - vec) == 0),
             "scalar_differs": bool(sp.simplify(sc0 - sc1) != 0)}
res["V4"]["holds"] = res["V4"]["vector_reading_independent"] and res["V4"]["scalar_differs"]
# mirror parity of the scalar parts (does the C-odd part sit in the Gamma channel?)
v0m, sc0m = split(Vm, G0)
v1m, sc1m = split(Vm, G1)
res["V4"]["scalar_mirror"] = {"reading_sign_sigma0": str(sp.factor(sc0m)), "reading_sign_sigma1": str(sp.factor(sc1m))}

res["all_hold"] = all(res[k]["holds"] for k in ("V1", "V2", "V3", "V4"))
print(json.dumps(res, indent=1))
(H / "n43-chiral-vertex-vector.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(
    {"description": "N43 C1: chiral vertex vector channel; exact sympy, symbolic q; preregistered V1-V4", **res},
    'proton'), script_path=__file__, engine="sympy", q0_anchor="proton"), indent=1) + "\n")
