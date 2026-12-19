"""J2/J3 of PREREGISTRATION.md: compression of an unbonded contact on V^{(x)4}, V the U_q(sl2) doublet.
Bonds on strands (1,2) and (3,4), P = E_12 E_34. Contact on (2,3) planar, and on (1,3), (2,4), (1,4)
reached by conjugating with the Hecke R-matrix (both crossing signs). Reports lambda with P X P = lambda P.
Exact-arithmetic check (sympy, q symbolic) plus mpmath value at the proton pin. No measured value."""
import os, sys, json, itertools
import sympy as sp
import mpmath as mp

q = sp.symbols("q", positive=True)
I2 = sp.eye(2)
R = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, q - 1 / q, 0], [0, 0, 0, q]])  # Hecke-normalised
Rinv = sp.simplify(R.inv())
E = q * sp.eye(4) - R
d = q + 1 / q
assert sp.simplify(E * E - d * E) == sp.zeros(4)


def at(M, i):  # operator on strands (i, i+1) of 4 strands, i = 1..3
    mats = [I2] * (i - 1) + [M] + [I2] * (3 - i)
    out = mats[0]
    for m in mats[1:]:
        out = sp.kronecker_product(out, m)
    return out


E1, E2, E3 = at(E, 1), at(E, 2), at(E, 3)
R1, R2, R3 = at(R, 1), at(R, 2), at(R, 3)
R1i, R2i, R3i = at(Rinv, 1), at(Rinv, 2), at(Rinv, 3)
P = E1 * E3


def lam(X):
    M = sp.expand(P * X * P)
    # find lambda with M = lambda P from a nonzero entry
    for r, c in itertools.product(range(16), range(16)):
        if P[r, c] != 0:
            l = sp.simplify(M[r, c] / P[r, c])
            ok = sp.simplify(M - l * P) == sp.zeros(16)
            return l, ok
    raise ValueError


cases = {
    "bonded e1": E1,
    "planar contact (2,3)": E2,
    "contact (2,4) over: R3 E2 R3^-1": R3 * E2 * R3i,
    "contact (2,4) under: R3^-1 E2 R3": R3i * E2 * R3,
    "contact (1,3) over: R1 E2 R1^-1": R1 * E2 * R1i,
    "contact (1,3) under: R1^-1 E2 R1": R1i * E2 * R1,
    "contact (1,4) over-over": R1 * R3 * E2 * R3i * R1i,
    "contact (1,4) under-under": R1i * R3i * E2 * R3 * R1,
    "contact (1,4) over-under": R1 * R3i * E2 * R3 * R1i,
}
mp.mp.dps = 50
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..")))
from q_parameter import q_at  # noqa: E402
q0 = q_at(60)
res = {}
lb = None
for name, X in cases.items():
    l, ok = lam(X)
    l = sp.factor(l)
    if name == "bonded e1":
        lb = l
    ratio = sp.factor(sp.simplify(l / lb)) if lb is not None else None
    val = mp.mpf(sp.N(ratio.subs(q, sp.Rational(str(mp.nstr(q0, 45)))), 45)) if ratio is not None else None
    res[name] = {"lambda": str(l), "is_multiple_of_P": bool(ok), "ratio_to_bond": str(ratio),
                 "ratio_at_q0": mp.nstr(val, 30) if val is not None else None}
    print(f"{name:34s} lambda={l}  ok={ok}  ratio={ratio}  ~ {res[name]['ratio_at_q0']}")
d0 = q0 + 1 / q0
print("1/[2]^2 at q0 =", mp.nstr(1 / d0**2, 30))
res["one_over_q2_sq_at_q0"] = mp.nstr(1 / d0**2, 30)
json.dump(res, open(os.path.join(os.path.dirname(__file__), "rmatrix-check.json"), "w"), indent=1)
