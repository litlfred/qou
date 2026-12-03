#!/usr/bin/env python3
"""Spelling invariance of a label-dependent crossing (owner request 2026-12-03).

The label-dependent alphabet (model b: sigma + d(labels)) fails the braid relation, so its
values depend on how a braid is spelled. We solve the braid relation on the label-diagonal
ansatz and find the label-dependent crossings that pass it.
Preregistration: PREREGISTRATION.md, addendum E11-E14. Exact sympy; no float, nothing fitted.
"""
import json
from pathlib import Path

import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q
two = q + 1 / q
out = {"checks": {}}


def S(x):
    return sp.factor(sp.simplify(sp.together(x)))


def zero(A):
    return all(sp.simplify(sp.together(x)) == 0 for x in sp.Matrix(A))


def check(name, ok, detail=""):
    out["checks"][name] = {"pass": bool(ok), "detail": str(detail)}
    print(("PASS " if ok else "FAIL ") + name + ("  " + str(detail) if detail else ""))


I2 = sp.eye(2)


def R12(R):
    return sp.kronecker_product(R, I2), sp.kronecker_product(I2, R)


def braid_ok(R):
    R1, R2 = R12(R)
    return zero(R1 * R2 * R1 - R2 * R1 * R2)


# general solve on the ansatz (basis pp, pn, np, nn)
a, b, c, d, e, f = sp.symbols("a b c d e f")
Rg = sp.Matrix([[a, 0, 0, 0], [0, e, b, 0], [0, c, f, 0], [0, 0, 0, d]])
R1g, R2g = R12(Rg)
eqs = list({sp.factor(x) for x in (R1g * R2g * R1g - R2g * R1g * R2g) if x != 0})
sols = sp.solve(eqs, [a, b, c, d, e, f], dict=True)
out["ybe_equations"] = [str(x) for x in eqs]
out["ybe_solutions"] = [str(s) for s in sols]
check("E11.ef_forced_zero", all(sp.simplify(s.get(e, e) * s.get(f, f)) == 0 for s in sols),
      "every solution has e*f = 0 (as preregistered)")
bad = [str(s_) for s_ in sols if sp.simplify(s_.get(e, e) * s_.get(f, f)) != 0]
check("E11.corrected.ef_zero_when_bc_nonzero",
      all(sp.simplify(s_.get(b, b) * s_.get(c, c)) == 0 for s_ in sols
          if sp.simplify(s_.get(e, e) * s_.get(f, f)) != 0),
      f"not preregistered: the solutions with e*f != 0 all have b = c = 0, i.e. the crossing does "
      f"not exchange p and n: {bad}")

A = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])
Rb = A + sp.diag(0, -h / 2, -h / 2, -h)
t = sp.symbols("t", nonzero=True)
g = sp.diag(1, t)
G = sp.kronecker_product(g, g)
check("E11.b_not_gauge_repairable", not braid_ok(G * Rb * G.inv()) and Rb[1, 1] != 0 and Rb[2, 2] != 0,
      "e = -h/2, f = h/2; diagonal gauge g(x)g keeps e, f")

Ri = sp.Matrix([[q, 0, 0, 0], [0, 0, two / 2, 0], [0, two / 2, 0, 0], [0, 0, 0, 1 / q]])
Rii = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, -1, two, 0], [0, 0, 0, 1 / q]])
models = {"a_jimbo": A, "b_label": Rb, "i_exchange": Ri, "ii_quadratic": Rii}
for nm, R in models.items():
    out.setdefault("braid", {})[nm] = braid_ok(R)
check("E12.i_braid", braid_ok(Ri))
check("E12.ii_braid", braid_ok(Rii))
check("E12.b_braid_fails", not braid_ok(Rb))
spec = lambda M: sorted([S(x) for x in M.eigenvals()], key=str)
check("E12.i_same_spectrum_as_b", spec(Ri[1:3, 1:3]) == spec(Rb[1:3, 1:3]) and Ri[0, 0] == Rb[0, 0]
      and S(Ri[3, 3] - Rb[3, 3]) == 0, f"mixed {spec(Ri[1:3,1:3])}")
check("E12.ii_quadratic", zero((Rii - q * sp.eye(4)) * (Rii - sp.eye(4) / q)), "(sigma - q)(sigma - 1/q) = 0")
check("E12.i_cubic", zero((Ri - q * sp.eye(4)) * (Ri - sp.eye(4) / q) * (Ri * Ri - two**2 / 4 * sp.eye(4)))
      and not zero((Ri - q * sp.eye(4)) * (Ri - sp.eye(4) / q)), "eigenvalues q, 1/q, +-[2]/2")


# sector traces
def tz(idx, n):
    bits = [(idx >> (n - 1 - k)) & 1 for k in range(n)]
    return sp.Rational(sum(1 if bb == 0 else -1 for bb in bits), 2)


def sec(M, n, tt):
    return S(sum(M[k, k] for k in range(2**n) if tz(k, n) == tt))


half = sp.Rational(1, 2)
res = {}
for nm, R in models.items():
    R1, R2 = R12(R)
    Ri1, Ri2 = R1.inv(), R2.inv()
    sp_a, sp_b = R1 * R2 * R1, R2 * R1 * R2
    words = {"sigma0 sigma1": R1 * R2, "photon vertex s0 s1^-1": R1 * Ri2,
             "proton core (s0 s1^-1)^3": (R1 * Ri2) ** 3, "electron s0 s1 s0": sp_a, "trefoil s0^3": R1 ** 3}
    r = {"2strand pp-nn": str(S(R[0, 0] - R[3, 3])),
         "spelling s0s1s0 vs s1s0s1, Tz=+1/2": str(S(sec(sp_a, 3, half) - sec(sp_b, 3, half))),
         "spelling s0s1s0 vs s1s0s1, Tz=-1/2": str(S(sec(sp_a, 3, -half) - sec(sp_b, 3, -half)))}
    for wn, M in words.items():
        up, dn = sec(M, 3, half), sec(M, 3, -half)
        r[wn] = {"ppn": str(up), "pnn": str(dn), "mirror ppn-pnn": str(S(up - dn)),
                 "pnn equals ppn at 1/q": bool(S(dn - up.subs(q, 1 / q)) == 0)}
    res[nm] = r
out["sector_traces"] = res
for nm in ("i_exchange", "ii_quadratic"):
    r = res[nm]
    check(f"E14.{nm}.spelling_invariant", r["spelling s0s1s0 vs s1s0s1, Tz=+1/2"] == "0"
          and r["spelling s0s1s0 vs s1s0s1, Tz=-1/2"] == "0")
    check(f"E13.{nm}.one_crossing_csb_h", S(sp.sympify(r["2strand pp-nn"], locals={"q": q}) - h) == 0)
    bar = [wn for wn, v in r.items() if isinstance(v, dict) and not v["pnn equals ppn at 1/q"]]
    check(f"E13.{nm}.mirror_is_bar", not bar, f"words where mirror != bar: {bar}")
rb = res["b_label"]
check("E14.b_spelling_dependent", rb["spelling s0s1s0 vs s1s0s1, Tz=+1/2"] != "0"
      or rb["spelling s0s1s0 vs s1s0s1, Tz=-1/2"] != "0",
      f"{rb['spelling s0s1s0 vs s1s0s1, Tz=+1/2']}, {rb['spelling s0s1s0 vs s1s0s1, Tz=-1/2']}")

# not preregistered: isospin reading of (i), and whether (i)/(ii) commute with Delta(E)
ee = sp.Matrix([[0, 1], [0, 0]]); k = sp.diag(q, 1 / q)
DE = sp.kronecker_product(ee, k) + sp.kronecker_product(I2, ee)
out["commutes_with_isospin_DeltaE"] = {nm: zero(DE * R - R * DE) for nm, R in models.items()}
print("commutes with Delta(E):", out["commutes_with_isospin_DeltaE"])
for nm in ("i_exchange", "ii_quadratic"):
    for wn, v in res[nm].items():
        print(nm, wn, v)

n_pass = sum(cc["pass"] for cc in out["checks"].values())
print(f"\n{n_pass}/{len(out['checks'])} checks pass")
out["q0Anchor"] = "independent"
out["q0AnchorReason"] = "exact symbolic computation in sympy over Q(q); reads no numerical q0"
Path(__file__).with_name("spelling-invariance.witness.json").write_text(json.dumps(out, indent=1))
