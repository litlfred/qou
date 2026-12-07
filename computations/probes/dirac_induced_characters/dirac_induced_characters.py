"""Kostant cubic Dirac operator for gl_n > gl_a x gl_b (equal rank): the h-types of the
spin module S(p) (dim 2^(ab)), indexed by W^1 = S_n/(S_a x S_b), computed two ways
(Kostant w*rho - rho_h, and Cauchy/Howe duality), with exact Fractions. No measured input."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

def dim_gl(l):
    k = len(l); num = den = 1
    for i in range(k):
        for j in range(i + 1, k):
            num *= (l[i] - l[j] + j - i); den *= (j - i)
    return num // den

def rho(n): return [F(n - 1, 2) - i for i in range(n)]

def kostant(n, a):
    b = n - a; r = rho(n); out = []
    for I in combinations(range(n), a):
        J = [i for i in range(n) if i not in I]
        wr = [r[i] for i in I] + [r[j] for j in J]          # w(rho), dominant for h
        rh = rho(a) + rho(b)
        g = [x - y for x, y in zip(wr, rh)]                  # h-highest weight
        assert sum(x * x for x in (u + v for u, v in zip(g, rh))) == sum(x * x for x in r)
        out.append((tuple(g[:a]), tuple(g[a:])))
    return out

def partitions_in_box(rows, cols):
    def rec(k, mx):
        if k == 0: yield (); return
        for x in range(mx, -1, -1):
            for t in rec(k - 1, x): yield (x,) + t
    return list(rec(rows, cols))

def conj(l, ncols):
    return tuple(sum(1 for x in l if x > c) for c in range(ncols))

def cauchy(a, b):
    # Lambda(C^a (x) C^b) = sum_lam S_lam(C^a) (x) S_lam'(C^b), lam in a x b box
    res = []
    for lam in partitions_in_box(a, b):
        lp = conj(lam, b)
        res.append((lam, lp))
    return res

def shift_to_gl(w, a, b, n_total):  # center by -(ab)/2 *(1/..) charge handled via |lam|
    return w

def main():
    print("== Kostant S(p) h-types for gl_n > gl_a x gl_b ==")
    for n, a, label in [(3, 1, "su3>u2 (CP2)"), (4, 2, "su4>su2xsu2xu1 (Wigner)"),
                        (5, 2, "su5>S(U2xU3) (broken roots X,Y)"), (7, 3, "su7>S(U3xU4) (p-shell Elliott x Wigner)")]:
        b = n - a
        K = kostant(n, a); C = cauchy(a, b)
        dK = sorted(dim_gl([int(x) if x.denominator == 1 else x for x in l1] ) if False else 0 for l1, l2 in K)
        # dims via Weyl formula on shifted integer weights (dimension is shift-invariant)
        def dm(l): 
            l = list(l); m = min(l); return dim_gl([x - m for x in l]) 
        dimsK = sorted(dm(l1) * dm(l2) for l1, l2 in K)
        dimsC = sorted(dm(lam) * dm(lp) for lam, lp in C)
        assert dimsK == dimsC, label
        tot = sum(dimsK); assert tot == 2 ** (a * b)
        print(f"{label}: |W^1|={comb(n,a)}, h-types={len(K)}, sum dim={tot}=2^{a*b}, Kostant==Cauchy dims: OK")
    print("\n== su4 > su2_S x su2_T : the six h-types (S,T), k = nucleon number in the s shell ==")
    shell = set()
    for lam, lp in cauchy(2, 2):
        k = sum(lam); S2 = lam[0] - lam[1]; T2 = lp[0] - lp[1]   # twice spin / isospin
        S, T = F(S2, 2), F(T2, 2); dim = (S2 + 1) * (T2 + 1)
        q = S * (S + 1) + T * T + T + F((k - 2) ** 2, 2)          # Casimir shell with u(1)
        shell.add(q)
        print(f"  lam={lam} k={k} (S,T)=({S},{T}) dim={dim}  S(S+1)+T(T+1)+(k-2)^2/2 = {q}")
    assert len(shell) == 1; print("  one Casimir shell: D^2 = 0 on all six types (Kostant), value", shell.pop())
    print("\n== su5 > S(U2xU3): SM window filter (SU2 dim<=2, SU3 in {1,3,3bar}) ==")
    for lam, lp in cauchy(2, 3):
        k = sum(lam); d2 = lam[0] - lam[1] + 1
        p, q = lp[0] - lp[1], lp[1] - lp[2]; d3 = (p + 1) * (q + 1) * (p + q + 2) // 2
        ok = d2 <= 2 and d3 <= 3
        print(f"  lam={lam} k={k} SU2 dim {d2}, SU3 (p,q)=({p},{q}) dim {d3}, Y=5/6*(k-3)={F(5,6)*(k-3)}, in SM window: {ok}")
if __name__ == "__main__": main()
