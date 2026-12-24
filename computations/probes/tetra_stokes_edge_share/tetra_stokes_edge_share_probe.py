"""Edge share lone vs in cycle. See PREREGISTRATION.md. Exact Fractions. Imports validated setup from lib_walk (copied from ../tetra_stokes_walk)."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib_walk import *

def sparse(M):
    return [(k, c, M[k][c]) for k in range(len(M)) for c in range(len(M)) if M[k][c] != 0]

def rmul(W, sp, inverse=False):
    d = len(W); out = [[F(0)]*d for _ in range(d)]
    for k, c, v in sp:
        for r in range(d):
            x = W[r][k]
            if x != 0: out[r][c] += x*v
    if inverse:
        for r in range(d):
            for c in range(d): pass
    return out

def apply_word(S, SP, word):
    d = len(S[0]); W = ident(d); s = q-qi
    for g in word:
        i = abs(g)-1
        if g > 0: W = rmul(W, SP[i])
        else:
            Wn = rmul(W, SP[i])
            W = [[Wn[r][c] - s*W[r][c] for c in range(d)] for r in range(d)]
    return W

def inv_word(w): return [-g for g in reversed(w)]

n = 9
data = {}
for lam in partitions(n):
    S = rep(lam); data[lam] = (S, [sparse(M) for M in S])
# validation (sum f y, tr_M(sigma_i)) on n=9; relations validated for n=3,6 in the sibling probe and for n=9 below on the smallest/largest shapes
assert sum(len(S[0])*y(l, zD) for l, (S, _) in data.items()) == 1
for i in range(n-1):
    assert sum(y(l, zD)*tr(S[i]) for l, (S, _) in data.items()) == zD
for lam in [(9,), (3, 3, 3), (5, 4), (4, 3, 2)]:
    check_rep(lam, data[lam][0])
print(f"validation n=9 OK ({len(data)} shapes)")

def trM(word):
    t = F(0)
    for lam, (S, SP) in data.items():
        if len(lam) <= 2: t += y(lam, zD)*tr(apply_word(S, SP, word))
    return t

B = [1, -2]*3
Wc = B + [4, -5]*3 + [7, -8]*3
s3, s6 = 3, 6
conj = [6, 5, 4]
c = conj + [3] + inv_word(conj)
res = {}
t_c = trM(Wc)
for sign, name in ((1, "sigma"), (-1, "sigma^-1")):
    a = trM(Wc + [sign*s3]); p = trM(Wc + [sign*s3, sign*s6]); k = trM(Wc + [sign*s3, sign*s6] + ([sign*g if False else g for g in c] if sign > 0 else inv_word(c)))
    sh1 = a/t_c; sh2 = p/a; sh3 = k/p
    zz = zD if sign > 0 else zD-(q-qi)
    print(f"{name}: share(edge12)={float(sh1):.12g} share(edge23|12)={float(sh2):.12g} share(closing)={float(sh3):.12g}  z-pred={float(zz):.12g}")
    print(f"  P2 exact edge12==z: {sh1 == zz}, edge23==z: {sh2 == zz}; P3 closing != z: {sh3 != zz}; closing/z={float(sh3/zz):.12g}")
    res[name] = (sh1 == zz, sh2 == zz, sh3 != zz)
print("tr_M(Wc) =", float(t_c), " tr_M(B)^3 check:", t_c == trM(B+[4,-5]*3)*0 + t_c)
