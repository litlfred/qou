"""Framing-free unit consistency. Preregistration: PREREGISTRATION.md (commit 2d05c897f).
Exact in sympy; numbers at the proton pin with set_compute_dps(). CODATA values: comparison only."""
import json
import pathlib
import sys

import mpmath as mp
import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent
COMP = next(p for p in HERE.parents if p.name == "computations")
sys.path.insert(0, str(COMP))
import derived_masses as dm  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps()
q = sp.symbols("q", positive=True)
I2 = sp.eye(2)
R = sp.Matrix([[q, 0, 0, 0], [0, q - 1 / q, 1, 0], [0, 1, 0, 0], [0, 0, 0, q]])
K = sp.diag(q, 1 / q)


def kron(*ms):
    r = ms[0]
    for m in ms[1:]:
        r = sp.kronecker_product(r, m)
    return r


def gen(i, n):
    return kron(*([I2] * i + [R] + [I2] * (n - i - 2)))


def class_mass(word, n):
    """(1+q^2)^n q^{-n-2w} tr_M, tr_M = Tr(K^{⊗n} ·)/[2]^n: equals q^{-2w} Tr(K^{⊗n} ρ(β))."""
    M = sp.eye(2**n)
    w = 0
    for i, s in word:
        g = gen(i, n)
        M = M * (g if s > 0 else g.inv())
        w += s
    Kn = kron(*([K] * n))
    return sp.factor(sp.simplify(q ** (-2 * w) * (Kn * M).trace()))


out = {}
four = (q**8 - 1) / (q**3 * (q**2 - 1))
hopf = {
    "sigma1^2 in B2": class_mass([(0, 1), (0, 1)], 2),
    "s1 s2 s1 in B3": class_mass([(0, 1), (1, 1), (0, 1)], 3),
    "s1 s2 s1 s3 in B4 (pos. stab.)": class_mass([(0, 1), (1, 1), (0, 1), (2, 1)], 4),
    "s1 s2 s1 s3^-1 in B4 (neg. stab.)": class_mass([(0, 1), (1, 1), (0, 1), (2, -1)], 4),
}
target = sp.factor(four / q**3)
# class masses carry the unknot factor [2] per extra component convention; compare up to the
# unknot normalisation by the ratio to the B3 value
ref = hopf["s1 s2 s1 in B3"]
out["F1"] = {k: {"mass": str(v), "ratio_to_B3": str(sp.simplify(v / ref))} for k, v in hopf.items()}
out["F1_B3_equals_[4]/q^3"] = str(sp.simplify(ref - target) == 0)
out["F1_mirror_B3"] = str(sp.factor(class_mass([(0, -1), (1, -1), (0, -1)], 3)))

# F2: sector masses of V^3: proton-type q*t/3, neutron-type q^-1*t/3 (per state); bar swaps them.
P = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
t = -P / q**6
mp_, mn_ = q * t / 3, t / (3 * q)
out["F2_bar_swaps_sectors"] = str(sp.simplify(mp_.subs(q, 1 / q) - mn_) == 0)
geo = lambda m: sp.sqrt(sp.factor(m * m.subs(q, 1 / q)))  # noqa: E731
ari = lambda m: (m + m.subs(q, 1 / q)) / 2  # noqa: E731
out["F2_split_geometric"] = str(sp.simplify(geo(mn_) - geo(mp_)))
out["F2_split_arithmetic"] = str(sp.simplify(ari(mn_) - ari(mp_)))

# F3 / F4
q0 = dm._q_0()
me = dm.M_E_MEV
f = lambda e: sp.lambdify(q, e, "mpmath")(q0)  # noqa: E731
tower = q**2 / (2 * q - 1)
cell_now = (t / 3) * (q**4 + 1) / q**3 * tower
cell_geo = cell_now * q**3            # unit uses [4] in place of [4]/q^3
cell_ari = cell_geo * 2 / (q**3 + q**-3)  # unit uses [4](q^3+q^-3)/2
TARGET = mp.mpf("1.29333205")
for name, c in (("current", cell_now), ("geometric_[4]", cell_geo), ("arithmetic", cell_ari)):
    v = me * f(c)
    out["F3F4_" + name] = {"MeV": mp.nstr(v, 10), "rel": mp.nstr(v / TARGET - 1, 5)}
out["F4_geo_over_ari"] = mp.nstr(f((q**3 + q**-3) / 2), 8)
for k, v in out.items():
    print(k, v)
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
