#!/usr/bin/env python3
"""Pass 14 (preregistered): closed-trace KMS on equivariant braid words, and matrix elements. Exact sympy."""
import json
from pathlib import Path
import sympy as sp
from sympy.physics.quantum import TensorProduct as TP
HERE = Path(__file__).resolve().parent
q = sp.symbols("q", positive=True)
K = sp.diag(q, 1 / q); F = sp.Matrix([[0, 0], [1, 0]]); I2 = sp.eye(2)
# Jimbo R-check on V(x)V, basis |00>,|01>,|10>,|11> (0 = K-weight q)
Rc = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, q - 1 / q, 0], [0, 0, 0, q]])
K2 = TP(K, K)
comm2 = sp.simplify(Rc * K2 - K2 * Rc) == sp.zeros(4, 4)
s0 = TP(Rc, I2); s1 = TP(I2, Rc); K3 = TP(K, K, K); F1 = TP(F, I2, I2)
words = {"V=s0 s1^-1": s0 * s1.inv(), "V^3": (s0 * s1.inv())**3, "e- = s0 s1 s0": s0 * s1 * s0,
         "T35 = (s0 s1)^5": (s0 * s1)**5, "identity": sp.eye(8)}
W1 = {}
for k, X in words.items():
    X = sp.simplify(X)
    W1[k] = {"commutes_with_K3": sp.simplify(X * K3 - K3 * X) == sp.zeros(8, 8),
             "tr(K3 X F1)": str(sp.simplify((K3 * X * F1).trace())),
             "tr(K3 F1 X)": str(sp.simplify((K3 * F1 * X).trace()))}
ratios = set()
for i in range(8):
    for j in range(8):
        a = sp.simplify((K3 * F1)[i, j]); b = sp.simplify((F1 * K3)[i, j])
        if b != 0: ratios.add(str(sp.simplify(a / b)))
res = {"R_check_commutes_with_KK": comm2, "W1": W1, "W2_matrix_element_ratios": sorted(ratios)}
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
