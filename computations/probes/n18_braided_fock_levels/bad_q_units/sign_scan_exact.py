"""Exact sign of det B_n (odd n) at rational q in (1, 2): each sign change certifies a real bad q in that
interval (intermediate value theorem; det B_n is a rational function with no pole at these q, checked).
Exact rational arithmetic only (python-flint fmpq)."""
import sys, flint
F = flint.fmpq
def qp(a, b, m):
    r = F(1)
    for k in range(m): r *= (1 - a*b**k)
    return r
def entry(n, y, x, q):
    b = q*q; al = b**(-(n+1)); s = F(0)
    for m in range(min(x, y)+1):
        den = qp(al*b, b, m)**2*qp(al*al*b, b, m)*qp(b, b, m)
        assert den != 0
        s += qp(b**(-y), b, m)*qp(al*al*b**(y+1), b, m)*qp(b**(-x), b, m)*qp(al*al*b**(x+1), b, m)/den*b**m
    return s
def det(n, q):
    E = [k for k in range(n+1) if k % 2 == 0]; O = [k for k in range(n+1) if k % 2]
    return flint.fmpq_mat([[entry(n, j, i, q) for i in O] for j in E]).det()
N = int(sys.argv[1]); steps = int(sys.argv[2]); hi = F(sys.argv[3]) if len(sys.argv) > 3 else F(2); lo = F(1) + F(1, 1000)
start = int(sys.argv[4]) if len(sys.argv) > 4 else 5
for n in range(start, N+1, 2):
    pts = [lo + (hi-lo)*F(k, steps) for k in range(steps+1)]
    sg = [(1 if d > 0 else -1 if d < 0 else 0) for d in (det(n, p) for p in pts)]
    ch = [(float(pts[i]), float(pts[i+1])) for i in range(steps) if sg[i]*sg[i+1] < 0]
    print(f"n={n}: {len(ch)} certified sign changes in (1.001, {float(hi)}); first in [{ch[0][0]:.4f},{ch[0][1]:.4f}]" if ch else f"n={n}: none", flush=True)
