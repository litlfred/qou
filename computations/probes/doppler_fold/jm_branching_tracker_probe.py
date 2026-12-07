"""Doppler-in-folding tracker: Hecke Jucys-Murphy branching flow (scope a, Conditional).

Exact rational arithmetic (fractions), q = 11/10 and 13/10, no floats.
Builds the Hoefsmit/Young seminormal rep of H_n(q) ((s-q)(s+1/q)=0), checks relations,
verifies L_k = s_{k-1} L_{k-1} s_{k-1} is diagonal with eigenvalue q^(2 content), then
tests H1..H4 of PREREGISTRATION.md and decoys.
"""
from fractions import Fraction as F
from itertools import product
import sys

def partitions(n, m=None):
    m = m or n
    if n == 0: yield (); return
    for k in range(min(n, m), 0, -1):
        for p in partitions(n - k, k): yield (k,) + p

def syts(lam):
    res = []
    def rec(shape, seq):
        if sum(shape) == sum(lam): res.append(tuple(seq)); return
        for i in range(len(lam)):
            if shape[i] < lam[i] and (i == 0 or shape[i-1] > shape[i]):
                s = list(shape); s[i] += 1
                rec(s, seq + [(i, shape[i])])
    rec([0]*len(lam), []); return res   # tuple of (row,col) for entries 1..n

def content(cell): return cell[1] - cell[0]

def matmul(A, B, N): return [[sum(A[i][k]*B[k][j] for k in range(N)) for j in range(N)] for i in range(N)]

def build(lam, q):
    T = syts(lam); N = len(T); idx = {t: i for i, t in enumerate(T)}; n = sum(lam)
    qi = 1/q; sig = []
    for i in range(1, n):          # s_i swaps entries i,i+1
        M = [[F(0)]*N for _ in range(N)]
        for t in T:
            d = content(t[i]) - content(t[i-1])        # axial distance
            a = (q - qi) / (1 - q**(-2*d)) if d else None
            a2 = (q - qi) / (1 - q**(2*d))
            j = idx[t]; M[j][j] = a
            sw = list(t); sw[i-1], sw[i] = sw[i], sw[i-1]; sw = tuple(sw)
            if abs(d) > 1 or sw in idx:
                if sw in idx:
                    g = a*a2 + 1
                    # gauge: coefficient 1 toward the tableau with larger d, g otherwise
                    M[idx[sw]][j] = F(1) if d < 0 else g
        sig.append(M)
    return T, N, sig

def check(lam, q):
    T, N, sig = build(lam, q); n = sum(lam); I = [[F(int(i==j)) for j in range(N)] for i in range(N)]
    qi = 1/q; ok = True
    for s in sig:                    # (s-q)(s+1/q)=0
        s2 = matmul(s, s, N)
        for i in range(N):
            for j in range(N):
                if s2[i][j] - (q-qi)*s[i][j] - I[i][j] != 0: ok = False
    for a in range(len(sig)-1):
        l = matmul(matmul(sig[a], sig[a+1], N), sig[a], N); r = matmul(matmul(sig[a+1], sig[a], N), sig[a+1], N)
        if l != r: ok = False
    for a in range(len(sig)):
        for b in range(a+2, len(sig)):
            if matmul(sig[a], sig[b], N) != matmul(sig[b], sig[a], N): ok = False
    # JM: L_1 = 1, L_{k+1} = s_k L_k s_k
    L = [I]
    for s in sig: L.append(matmul(matmul(s, L[-1], N), s, N))
    diag_ok = True; eig_ok = True
    for k, Lk in enumerate(L, start=1):
        for i in range(N):
            for j in range(N):
                if i != j and Lk[i][j] != 0: diag_ok = False
            if Lk[i][i] != q**(2*content(T[i][k-1])): eig_ok = False
    return ok, diag_ok, eig_ok

def main():
    out = []
    for q in (F(11, 10), F(13, 10)):
        for n in range(2, 6):
            for lam in partitions(n):
                r = check(lam, q)
                out.append((q, lam, r))
    allok = all(all(r) for _, _, r in out)
    print("H0 seminormal rep: relations + JM diagonal + eig q^(2c), n<=5, q in {11/10,13/10}: ", allok, f"({len(out)} cases)")
    # H1 tracker: flow on weighted spectrum. level-n multiset of (L_n eigenvalue exponent 2c) with multiplicity f^lam
    q = F(11, 10)
    def flux(n):
        from collections import Counter
        C = Counter()
        for lam in partitions(n):
            for t in syts(lam): C[content(t[n-1])] += 1   # f^lam-weighted new-box content
        return C
    # Doppler step = exponent difference 2 between adjacent contents; fraction of adjacent pairs with step 1
    tot = step = 0
    for n in range(2, 8):
        for lam in partitions(n):
            for t in syts(lam):
                for a, b in zip(t, t[1:]):
                    tot += 1; step += (content(b) - content(a) == 1)
    print(f"H1 adjacent standard-tableau steps with content difference exactly 1 (ratio q^2): {step}/{tot} = {step/tot:.4f}")
    # content step set: every difference is an integer, ratio q^(2*dc); check set of dc occurring
    dcs = set()
    for n in range(2, 8):
        for lam in partitions(n):
            for t in syts(lam):
                for a, b in zip(t, t[1:]): dcs.add(content(b) - content(a))
    print("H1b possible content differences:", sorted(dcs))
    # H2 velocity addition exact: o = (q^2-1)/(q^2+1); composition (o+o')/(1+oo') = (q^(2k)-1)/(q^(2k)+1)
    o = (q*q - 1) / (q*q + 1); ok = True; ot = o
    for k in range(2, 12):
        ot = (ot + o) / (1 + ot*o); ok &= ot == (q**(2*k) - 1) / (q**(2*k) + 1)
    print("H2 velocity addition = tanh(k ln q), k<=11, exact:", ok, "| (1+o)/(1-o)==q^2:", (1+o)/(1-o) == q*q)
    # H3 q-Casimir heat rates mu_k=[k][k+1] (symmetric q-integers) ratios not constant
    br = lambda k: (q**k - q**-k)/(q - 1/q)
    r3 = [br(k+1)*br(k+2)/(br(k)*br(k+1)) for k in range(1, 8)]
    print("H3 mu_{k+1}/mu_k constant?", len(set(r3)) == 1, "| first", [float(x) for x in r3[:4]], "q^2=", float(q*q))
    # H3-tracker: the actual flow. weighted spectrum rate mu_lam = sum of contents-based Casimir? use sum_c (q^(2c)-1) over cells vs added-box shift
    # shift of Casimir-like C(lam)=sum_cells q^(2c) under adding a box of content c is exactly q^(2c): check
    ok3 = True
    for n in range(1, 7):
        for lam in partitions(n):
            Cl = sum(q**(2*(j - i)) for i, r in enumerate(lam) for j in range(r))
            for i in range(len(lam)+1):
                if i == len(lam) or (i == 0 or lam[i-1] > lam[i]) and (i < len(lam)):
                    pass
            for i in range(len(lam)+1):
                nl = list(lam) + [0]
                if i < len(lam) + 1 and (i == 0 or nl[i-1] > nl[i]):
                    c = nl[i] - i; nl[i] += 1
                    nl2 = tuple(x for x in nl if x)
                    C2 = sum(q**(2*(j - i2)) for i2, r in enumerate(nl2) for j in range(r))
                    ok3 &= (C2 - Cl == q**(2*c))
    print("H3b branching flow: Delta C = q^(2 content) of added box (exact):", ok3)
    # H4 Hahn-Exton ratio: coefficient ratio rho_k(a)= (1 - a q^(2k)...) test with existing criterion a=-q
    a_ok = []
    br = lambda k: (q**k - q**-k)/(q - 1/q)
    def ratio(a, k):  # corpus qbesselRatio: -q^k / ((1-q^(k+1))(1-a q^k))
        return -q**k / ((1 - q**(k+1))*(1 - a*q**k))
    def const(vals): return len(set(vals)) == 1
    for name, a in (("a=-q", -q), ("a=q^2", q**2), ("a=1/3", F(1, 3))):
        plain = [ratio(a, k)*br(k+1) for k in range(0, 6)]
        # Doppler rescale: frequency mu -> mu*q^(2k) at fold k
        dop = [ratio(a, k)*br(k+1)*q**(2*k) for k in range(0, 6)]
        dopi = [ratio(a, k)*br(k+1)*q**(-2*k) for k in range(0, 6)]
        a_ok.append((name, "plain", const(plain), "x q^(2k)", const(dop), "x q^(-2k)", const(dopi)))
    for r in a_ok: print("H4", r)
    # decoy: replace q^2 step by q^3 and by rational 3/2 in H2 identity
    for name, base in (("q^3", q**3), ("3/2", F(3, 2))):
        od = (base - 1) / (base + 1)
        ok = (1 + od) / (1 - od) == base
        ot = od; kk = True
        for k in range(2, 6):
            ot = (ot + od)/(1 + ot*od); kk &= ot == (base**k - 1)/(base**k + 1)
        print(f"decoy base {name}: algebraic identity also holds (so H2 is group-law, no discrimination):", ok and kk)
    return allok

if __name__ == "__main__": sys.exit(0 if main() else 1)
