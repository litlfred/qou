#!/usr/bin/env python3
"""qou-qqm4 Addendum B: c_k of Delta(Y) = tr(Y) - tr(Y V(2)^3) for words containing
the cross-nucleon letter sigma_2. Reuses the checked engine of gg_bond_c2_probe.py."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import sympy as sp  # noqa: E402
import gg_bond_c2_probe as P  # noqa: E402

y = P.y_lambda_at(P.N)
shapes = [(6,), (5, 1), (4, 2), (3, 3)]
reps = {sh: P.gen_matrices(sh) for sh in shapes}
for m in reps.values():
    P.check(m)
q, e = P.q, sp.Symbol("e")
tr = lambda L: sp.together(sum(y[sh] * P.word_mat(reps[sh], L).trace() for sh in shapes))
B = P.V3(2)
words = {"s2": [(2, "sigma")], "s2 s3": [(2, "sigma"), (3, "sigma")],
         "s3 s2": [(3, "sigma"), (2, "sigma")],
         "s1 s2 s3": [(1, "sigma"), (2, "sigma"), (3, "sigma")]}
c2 = []
for name, Y in words.items():
    D = sp.factor(tr(Y) - tr(Y + B))
    ser = sp.expand(sp.series(D.subs(q, 1 + e), e, 0, 5).removeO())
    cs = [sp.nsimplify(ser.coeff(e, k)) for k in range(5)]
    c2.append(cs[2])
    print(f"{name:12s} c0..c4 = {cs}   Delta = {D}", flush=True)
print("[%s] B2 some c2 != 0" % ("PASS" if any(c != 0 for c in c2) else "FAIL"))
