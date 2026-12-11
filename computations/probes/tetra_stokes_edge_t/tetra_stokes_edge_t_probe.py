"""Edge share vs t. See PREREGISTRATION.md. Exact Fractions."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib_walk import *

def sparse(M): return [(k, c, M[k][c]) for k in range(len(M)) for c in range(len(M)) if M[k][c] != 0]
def rmul(W, sp):
    d = len(W); out = [[F(0)]*d for _ in range(d)]
    for k, c, v in sp:
        for r in range(d):
            x = W[r][k]
            if x != 0: out[r][c] += x*v
    return out
def apply_word(S, SP, word):
    d = len(S[0]); W = ident(d); s = q-qi
    for g in word:
        i = abs(g)-1; Wn = rmul(W, SP[i])
        W = Wn if g > 0 else [[Wn[r][c]-s*W[r][c] for c in range(d)] for r in range(d)]
    return W
inv_word = lambda w: [-g for g in reversed(w)]
def sparse_check(S, SP):
    # Hecke, braid and far-commutation relations via sparse right-multiplication of the identity (exact, same checks as check_rep)
    d = len(S[0]); I = ident(d); s = q-qi
    R = lambda W, i: rmul(W, SP[i])
    Z = lambda A, B: all(A[r][c] == B[r][c] for r in range(d) for c in range(d))
    for i in range(len(S)):
        W = R(R(I, i), i)  # sigma^2 = (q-1/q) sigma + 1
        assert Z(W, [[s*S[i][r][c]*0 + s*dict(((k,cc),v) for k,cc,v in SP[i]).get((r,c),0) + I[r][c] for c in range(d)] for r in range(d)]), "Hecke"
    for i in range(len(S)-1):
        assert Z(R(R(R(I,i),i+1),i), R(R(R(I,i+1),i),i+1)), "braid"
        for j in range(i+2, len(S)): assert Z(R(R(I,i),j), R(R(I,j),i)), "far"
n = 12
data = {}
for lam in partitions(n):
    if len(lam) <= 2:
        S = rep(lam); SP = [sparse(M) for M in S]; sparse_check(S, SP); data[lam] = (S, SP)
assert sum(len(S[0])*y(l, zD) for l, (S, _) in data.items()) == 1
for i in range(n-1): assert sum(y(l, zD)*tr(S[i]) for l, (S, _) in data.items()) == zD
print(f"validation n=12 OK ({len(data)} two-row shapes)")
def trM(word): return sum(y(l, zD)*tr(apply_word(S, SP, word)) for l, (S, SP) in data.items())
def L(i, j):
    if j == i+1: return [3*i]
    P = list(range(3*j-3, 3*i, -1)); return P+[3*i]+inv_word(P)
B = [1,-2]*3 + [4,-5]*3 + [7,-8]*3 + [10,-11]*3
def flip(w, sign): return w if sign > 0 else [-g for g in w]
configs = {"t0": [], "t1": [(1,3),(2,3)], "t2": [(1,3),(2,3),(1,4),(2,4)]}
sh = {}
for sign in (1, -1):
    for order in ("last", "first"):
        for name, others in configs.items():
            rest = [g for e in others for g in flip(L(*e), sign)] if sign > 0 else [g for e in others for g in inv_word(L(*e))]
            e12 = flip(L(1,2), sign) if sign > 0 else inv_word(L(1,2))
            base = B + rest
            with_ = (base + e12) if order == "last" else (B + e12 + rest)
            sh[(sign, order, name)] = trM(with_)/trM(base)
            print(f"sign={sign:+d} E-{order:5s} {name}: share={float(sh[(sign,order,name)]):.10g}")
for sign in (1, -1):
    for order in ("last", "first"):
        r = sh[(sign,order,"t2")]/sh[(sign,order,"t1")]
        print(f"ratio t2/t1 sign={sign:+d} E-{order}: {float(r):.10g}")
