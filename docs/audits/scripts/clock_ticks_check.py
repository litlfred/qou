"""Exact checks for 2027-01-02-nine-as-ticks-of-the-clock.md. T on a simple object of highest weight l is q^(l, l + 2 rho)."""
from fractions import Fraction as F
def casimir(w):                      # w: highest weight as r integers, made traceless
    r = len(w); m = F(sum(w), r); w = [x-m for x in w]
    return sum(x*(x+r-1-2*i) for i, x in enumerate(w))
def ladder(n, step):                 # exponents of 1 + q^step + ... (n terms)
    return [step*k for k in range(n)]
def strand(n): return [n-1-2*i for i in range(n)]
for r in range(2, 8):
    W = [1]+[0]*(r-1); WW = [2]+[0]*(r-1); WA = [1, 1]+[0]*(r-2); adj = [1]+[0]*(r-2)+[-1]; dual = [0]*(r-1)+[-1]
    tW, tadj = casimir(W), casimir(adj)
    assert tW == casimir(dual) == F(r*r-1, r) and tadj == 2*r and tW != tadj
    assert (casimir(WW)-2*tW)-(casimir(WA)-2*tW) == 4                       # meeting of W with W: ratio q^4, every r
    assert (tadj-2*tW)-(0-2*tW) == 2*r                                      # meeting of W with its dual: ratio q^(2r)
    for N in range(1, 7):
        s = sorted(a+b for a in strand(r) for b in ladder(N, tadj))
        assert s == sorted(x+r*(N-1) for x in strand(r*N))                  # q^(r(N-1)) [rN]
        assert not (N > 1 and r*(N-1) == 1)
print('T on W: q^((r^2-1)/r); on the adjoint: q^(2r), never equal (r = 2..7)')
print('meeting W with W: ratio q^4; W with its dual: ratio q^(2r); equal only for r = 2')
print('[r] times N ticks of the adjoint = q^(r(N-1)) [rN]; that power is never q (N > 1)')
# whole sum for one family, colour objects ticking by q^6, weak doublet alone by q^4, no strand: 1. At q = 1, N = 3:
print('terms at q = 1: quark doublet', 2*9, ', two antiquark singlets', 2*9, ', lepton doublet', 2*3, ', charged singlet', 3, ', total', 18+18+6+3)
