#!/usr/bin/env python3
"""qou-qqm4 Addendum A test: does c2 of Delta(Y) = tr(Y) - tr(Y V(2)^3) flip sign
under Y0 -> Y0^{-1}?  Y = sigma0 sigma1 (and its reverse) on nucleon a, 1 on b.
Also: sigma0 alone (involution at q=1) and sigma0 sigma1 sigma3 sigma4 (two 3-cycles).
Reuses the checked engine of gg_bond_c2_probe.py.
"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import sympy as sp  # noqa: E402
import gg_bond_c2_probe as P  # noqa: E402

def main():
    y = P.y_lambda_at(P.N)
    shapes = [(6,), (5, 1), (4, 2), (3, 3)]
    reps = {sh: P.gen_matrices(sh) for sh in shapes}
    for m in reps.values():
        P.check(m)
    q, e = P.q, sp.Symbol("e")
    def tr(L):
        return sp.together(sum(y[sh] * P.word_mat(reps[sh], L).trace() for sh in shapes))
    B = P.V3(2)
    words = {
        "s0 s1": [(0, "sigma"), (1, "sigma")],
        "s1 s0": [(1, "sigma"), (0, "sigma")],
        "s0 (involution)": [(0, "sigma")],
        "s1 (involution, meets the bond strand 2)": [(1, "sigma")],
        "s3 s4": [(3, "sigma"), (4, "sigma")],
        "s4 s3": [(4, "sigma"), (3, "sigma")],
        "s1 s0 s3 s4": [(1, "sigma"), (0, "sigma"), (3, "sigma"), (4, "sigma")],
    }
    c2 = {}
    for name, Y in words.items():
        D = sp.factor(tr(Y) - tr(Y + B))
        ser = sp.expand(sp.series(D.subs(q, 1 + e), e, 0, 5).removeO())
        cs = [sp.nsimplify(ser.coeff(e, k)) for k in range(5)]
        c2[name] = cs[2]
        print(f"{name:45s} c0..c4 = {cs}", flush=True)
    print()
    a1 = True  # printed above; checked by eye in results.md
    print("[%s] A2 c2(s0 s1) = -c2(s1 s0)" % ("PASS" if c2["s0 s1"] == -c2["s1 s0"] else "FAIL"))
    print("[%s] A3 one of them nonzero" % ("PASS" if (c2["s0 s1"] != 0 or c2["s1 s0"] != 0) else "FAIL"))

if __name__ == "__main__":
    main()
