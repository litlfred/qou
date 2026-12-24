#!/usr/bin/env python3
"""Pass 12 (preregistered): Ad(K) weights of the transition on the doubled space. Exact sympy."""
import json
from pathlib import Path
import sympy as sp
HERE = Path(__file__).resolve().parent
q = sp.symbols("q", positive=True)
K = sp.diag(q, 1 / q); Ki = K.inv()
E = sp.Matrix([[0, 1], [0, 0]]); F = sp.Matrix([[0, 0], [1, 0]]); I2 = sp.eye(2)
# dual (conjugate) leg: K acts by the contragredient (K^-1)^T, i.e. Ad on X* is X* -> (K^-1)^T X* K^T
def ad(Kx, X): return sp.simplify(Kx * X * Kx.inv())
Kd = (Ki).T
def weight(A, B):  # Ad(K (x) K*) on A (x) B, as a scalar multiple
    left = ad(K, A); right = ad(Kd, B)
    wl = sp.simplify((left[0, 0] / A[0, 0]) if A[0, 0] != 0 else [left[i] / A[i] for i in range(4) if A[i] != 0][0])
    wr = sp.simplify((right[0, 0] / B[0, 0]) if B[0, 0] != 0 else [right[i] / B[i] for i in range(4) if B[i] != 0][0])
    return sp.simplify(wl * wr)
Fd = F.T   # F* acting on the dual leg
Ed = E.T
K1 = {"F(x)1": str(weight(F, I2)), "1(x)F*": str(weight(I2, Fd)), "F(x)F*": str(weight(F, Fd)),
      "1(x)1": str(weight(I2, I2)), "E(x)1": str(weight(E, I2)),
      "F(x)Fdagger=E on dual leg": str(sp.simplify(weight(F, I2) * ad(K, E)[0, 1] / E[0, 1]))}
# known residuals (pass 10 table, f = framing exponent): q^-4 -> f=2 (-18.83 %), 1 -> f=0 (+23.21 %), q^-2 -> +0.0056 %
d2 = q + 1 / q
one_leg = sp.simplify(weight(F, I2) * d2**6 / 24)
K2 = {"one_leg_cell_over_share": str(sp.factor(one_leg)),
      "equals_q^-2*[2]^6/24": sp.simplify(one_leg - q**-2 * d2**6 / 24) == 0,
      "dual_transpose_both_legs_weight": str(weight(F, Fd)),
      "hermitian_both_legs_weight": "1"}
K3 = {"betaplus_is_bar_image": sp.simplify(weight(E, I2) - weight(F, I2).subs(q, 1 / q)) == 0}
res = {"K1_adjoint_weights": K1, "K2": K2, "K3": K3}
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
