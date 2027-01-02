#!/usr/bin/env python3
"""Both flavour models side by side (owner choice 2026-12-03: keep both, compute both).

(a) Jimbo R-check on V = span(p, n): charge symmetric, a representation of B_3.
(b) Label-dependent alphabet: sigma + d(labels), d_pp = 0, d_pn = d_np = -h/2, d_nn = -h,
    i.e. the transfer matrices T(1, d) of appendix-mass-binding-algorithms applied per crossing.
Preregistration: PREREGISTRATION.md, addendum E7-E10. Exact sympy; no float, nothing fitted.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json
from pathlib import Path

import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q
two = q + 1 / q
out = {"checks": {}, "csb": {}}


def S(x):
    return sp.factor(sp.simplify(sp.together(x)))


def zero(A):
    return all(sp.simplify(sp.together(e)) == 0 for e in sp.Matrix(A))


def check(name, ok, detail=""):
    out["checks"][name] = {"pass": bool(ok), "detail": str(detail)}
    print(("PASS " if ok else "FAIL ") + name + ("  " + str(detail) if detail else ""))


I2 = sp.eye(2)
A = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])  # basis pp, pn, np, nn
D = sp.diag(0, -h / 2, -h / 2, -h)
models = {"a_jimbo": A, "b_label": A + D}

# E7: Hecke relation per sector for (b)
B = models["b_label"]
mixed = B[1:3, 1:3]
ev_mixed = [S(e) for e in mixed.eigenvals()]
check("E7.b_pp_eigen_q", S(B[0, 0] - q) == 0)
check("E7.b_nn_eigen_1_over_q", S(B[3, 3] - 1 / q) == 0, "nn crossing acts as T_pp^-1")
check("E7.b_mixed_eigen_pm_half_2", set(ev_mixed) == {S(two / 2), S(-two / 2)}, ev_mixed)
check("E7.b_not_hecke", not zero(B * B - h * B - sp.eye(4)))
check("E7.a_hecke", zero(A * A - h * A - sp.eye(4)))

# E8, E9
e = sp.Matrix([[0, 1], [0, 0]])
k = sp.diag(q, 1 / q)
kp = lambda a, b, c: sp.kronecker_product(sp.kronecker_product(a, b), c)
DE2 = sp.kronecker_product(e, k) + sp.kronecker_product(I2, e)
DE3 = kp(e, k, k) + kp(I2, e, k) + kp(I2, I2, e)
for nm, R in models.items():
    R1, R2 = sp.kronecker_product(R, I2), sp.kronecker_product(I2, R)
    models[nm] = (R, R1, R2)
    br = zero(R1 * R2 * R1 - R2 * R1 * R2)
    com2 = zero(DE2 * R - R * DE2)
    com3 = zero(DE3 * R1 - R1 * DE3) and zero(DE3 * R2 - R2 * DE3)
    check(f"E8.{nm}.braid", br if nm == "a_jimbo" else not br, f"braid relation holds: {br}")
    check(f"E9.{nm}.isospin_commutes", com2 and com3 if nm == "a_jimbo" else not (com2 or com3),
          f"commutes with Delta(E): {com2 and com3}")
R1b, R2b = models["b_label"][1], models["b_label"][2]
bdiff = (R1b * R2b * R1b - R2b * R1b * R2b).applyfunc(S)
out["b_braid_defect_nonzero_entries"] = int(sum(1 for x in bdiff if x != 0))

# E10: charge-symmetry breaking per T_z sector
# sector of a basis state = (#p - #n)/2 ; mirror p<->n is T_z -> -T_z
def tz(idx, n):
    bits = [(idx >> (n - 1 - i)) & 1 for i in range(n)]  # 0 = p, 1 = n
    return sp.Rational(sum(1 if b == 0 else -1 for b in bits), 2)


def sector_trace(Mx, n, t, K=None):
    return S(sum((K[i, i] if K is not None else 1) * Mx[i, i] for i in range(2**n) if tz(i, n) == t))


K2 = sp.kronecker_product(k, k).inv()
K3 = kp(k, k, k).inv()
for nm in ("a_jimbo", "b_label"):
    R, R1, R2 = models[nm]
    res = {}
    # two strands, one crossing: chi_pp vs chi_nn (the hcs hypothesis chi_pp = chi_nn)
    for wn, Mx in (("sigma", R), ("sigma^-1", R.inv())):
        pp, nn = sector_trace(Mx, 2, 1), sector_trace(Mx, 2, -1)
        res[f"2strand.{wn}"] = {"pp": str(pp), "nn": str(nn), "pp-nn": str(S(pp - nn)),
                                "pp-nn (K^-1 weighted)": str(S(sector_trace(Mx, 2, 1, K2) - sector_trace(Mx, 2, -1, K2)))}
    words = {"sigma0 sigma1": R1 * R2, "photon vertex s0 s1^-1": R1 * R2.inv(),
             "proton core (s0 s1^-1)^3": (R1 * R2.inv()) ** 3, "electron s0 s1 s0": R1 * R2 * R1,
             "trefoil s0^3": R1 ** 3}
    for wn, Mx in words.items():
        up, dn = sector_trace(Mx, 3, sp.Rational(1, 2)), sector_trace(Mx, 3, -sp.Rational(1, 2))
        res[f"3strand.{wn}"] = {"Tz=+1/2 (ppn)": str(up), "Tz=-1/2 (pnn)": str(dn), "mirror difference": str(S(up - dn)),
                                "mirror difference (K^-1 weighted)": str(S(sector_trace(Mx, 3, sp.Rational(1, 2), K3)
                                                                         - sector_trace(Mx, 3, -sp.Rational(1, 2), K3)))}
    out["csb"][nm] = res

a, b = out["csb"]["a_jimbo"], out["csb"]["b_label"]
check("E10.a_hcs_exact", all(S(sp.sympify(v["pp-nn"])) == 0 for kk, v in a.items() if kk.startswith("2strand")),
      "Jimbo: chi_pp = chi_nn exactly (plain sector trace)")
check("E10.a_mirror_exact", all(S(sp.sympify(v["mirror difference"])) == 0 for kk, v in a.items() if kk.startswith("3strand")),
      "Jimbo: every 3-strand word has equal ppn and pnn sector traces")
check("E10.b_one_crossing_csb_is_h", S(sp.sympify(b["2strand.sigma"]["pp-nn"], locals={"q": q}) - h) == 0, b["2strand.sigma"]["pp-nn"])
nz = [kk for kk, v in b.items() if kk.startswith("3strand") and S(sp.sympify(v["mirror difference"])) != 0]
check("E10.b_mirror_broken", len(nz) > 0, f"nonzero for: {nz}")
for kk, v in a.items():
    print("a", kk, v)
for kk, v in b.items():
    print("b", kk, v)

n_pass = sum(c["pass"] for c in out["checks"].values())
print(f"\n{n_pass}/{len(out['checks'])} checks pass")
out["q0Anchor"] = "independent"
out["q0AnchorReason"] = "exact symbolic computation in sympy over Q(q); reads no numerical q0"
Path(__file__).with_name("two-flavour-models.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor=False), indent=1))
