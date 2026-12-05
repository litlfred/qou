"""Conductance reading of inserted operators. See PREREGISTRATION.md. Exact."""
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
inv = lambda w: [-g for g in reversed(w)]
n = 9; data = {}
for lam in partitions(n):
    if len(lam) <= 2:
        S = rep(lam); check_rep(lam, S); data[lam] = (S, [sparse(M) for M in S])
assert sum(len(S[0])*y(l, zD) for l, (S, _) in data.items()) == 1
for i in range(n-1): assert sum(y(l, zD)*tr(S[i]) for l, (S, _) in data.items()) == zD
print("validation n=9 OK")
trM = lambda w: sum(y(l, zD)*tr(apply_word(S, SP, w)) for l, (S, SP) in data.items())
G = lambda O, W: trM(W+O)/trM(W)
B = [1,-2]*3+[4,-5]*3+[7,-8]*3
Wc = B; Wp = Wc+[3,6]; c = [6,5,4]+[3]+inv([6,5,4]); Wk = Wp+c
D2a = [1,2]*3; D2b = [3,4]*3; D2c = [7,8]*3
s = q-qi
print("L1:", all(G([3], W)-G([-3], W) == s for W in (Wc, Wp, Wk)))
print("G(s3|Wc)=%.12g G(s3|Wp)=%.12g z=%.12g  G(s3|Wp)==z: %s" % (float(G([3],Wc)), float(G([3],Wp)), float(zD), G([3],Wc) == zD))
print("G(c|Wp)=%.12g  ratio to z=%.8g" % (float(G(c, Wp)), float(G(c, Wp)/zD)))
for name, O in (("D2a", D2a), ("D2b", D2b)):
    for wn, W in (("Wc", Wc), ("Wp", Wp), ("Wk", Wk)):
        print(f"G({name}|{wn}) = {float(G(O, W)):.10g}")
l2 = G(D2a+D2c, Wk); prod = G(D2a, Wk)*G(D2c, Wk)
print(f"L2: G(D2a D2c|Wk)={float(l2):.10g} product={float(prod):.10g} rel dev={float((l2-prod)/prod):.4g}")
