"""Nuclear-state pair bound (bean qou-djv9 item 3). See PREREGISTRATION.md. Exact rational arithmetic throughout."""
import itertools, json
from pathlib import Path
import sympy as sp

A = 4
I2 = sp.eye(2)
def kron(*ms):
    out = ms[0]
    for m in ms[1:]:
        out = sp.kronecker_product(out, m)
    return out
def swap4(i, j):  # swap of slots i,j on (C^2)^{x4}
    n = 16; M = sp.zeros(n, n)
    for b in range(n):
        bits = [(b >> (3 - k)) & 1 for k in range(4)]
        bits[i], bits[j] = bits[j], bits[i]
        M[sum(v << (3 - k) for k, v in enumerate(bits)), b] = 1
    return M
pairs = list(itertools.combinations(range(A), 2))
Psw = {p: swap4(*p) for p in pairs}
I16 = sp.eye(16)
# total spin squared S^2 = sum_{i<j} (2 P_ij - 1)/... : s_i.s_j = (P_ij)/2 - 1/4 ; S^2 = 3A/4 + 2 sum_{i<j} s_i.s_j
S2 = sp.Rational(3 * A, 4) * I16 + 2 * sum(((Psw[p] / 2) - I16 / 4 for p in pairs), sp.zeros(16, 16))
null = S2.nullspace()                      # S = 0, dim 2
assert len(null) == 2
basis = [kron(u, v) for u in null for v in null]   # spin x isospin, S = T = 0, dim 4 in 256
Bm = sp.Matrix.hstack(*basis)
G = Bm.T * Bm
def restrict(Op):
    return G.inv() * (Bm.T * Op * Bm)
def P10(p):
    s = Psw[p]; return kron((I16 + s) / 2, (I16 - s) / 2)
def P01(p):
    s = Psw[p]; return kron((I16 - s) / 2, (I16 + s) / 2)
N10 = restrict(sum((P10(p) for p in pairs), sp.zeros(256, 256)))
N01 = restrict(sum((P01(p) for p in pairs), sp.zeros(256, 256)))
# permutations of nucleons act on both factors; symmetry projectors in the 4-dim space
def perm_op(perm):
    n = 16; M = sp.zeros(n, n)
    for b in range(n):
        bits = [(b >> (3 - k)) & 1 for k in range(4)]
        nb = [0] * 4
        for k in range(4): nb[perm[k]] = bits[k]
        M[sum(v << (3 - k) for k, v in enumerate(nb)), b] = 1
    return M
def sign(perm):
    s = 1
    for i in range(4):
        for j in range(i + 1, 4):
            if perm[i] > perm[j]: s = -s
    return s
perms = list(itertools.permutations(range(4)))
anti = restrict(sum((sign(g) * kron(perm_op(g), perm_op(g)) for g in perms), sp.zeros(256, 256)) / 24)
symm = restrict(sum((kron(perm_op(g), perm_op(g)) for g in perms), sp.zeros(256, 256)) / 24)
mixed = sp.eye(4) - anti - symm
V10, V01 = sp.Rational("2.439204655"), sp.Rational("1.79550678")
H = V10 * N10 + V01 * N01
def sector(Pr):
    r = Pr.rank()
    if r == 0: return None
    cols = Pr.columnspace(); C = sp.Matrix.hstack(*cols)
    g = C.T * G * C
    h = g.inv() * (C.T * G * H * C)
    n10 = g.inv() * (C.T * G * N10 * C); n01 = g.inv() * (C.T * G * N01 * C)
    ev = [sp.nsimplify(e) for e in h.eigenvals()]
    return {"dim": r, "max_ratio": sp.N(max(ev) / V10, 8), "min_ratio": sp.N(min(ev) / V10, 8),
            "n10_eigs": [str(e) for e in n10.eigenvals()], "n01_eigs": [str(e) for e in n01.eigenvals()]}
out = {"dim_S0_T0": 4, "antisymmetric_[1111]": sector(anti), "symmetric_[4]": sector(symm),
       "mixed_[22]": sector(mixed), "all_S0_T0": sector(sp.eye(4)), "AME_ratio": "12.719638"}
print(json.dumps(out, indent=1, default=str))
json.dump(out, open(Path(__file__).with_name("probe.out.json"), "w"), indent=1, default=str)
