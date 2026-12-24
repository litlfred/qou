"""S5 versus A5 averaging on the braid (Hecke H_5) and SU_q(2) (Schur-Weyl) sides.

Exact arithmetic only: integers and Fractions; Q(sqrt5) elements are pairs (a,b)=a+b*phi,
phi^2=phi+1. No float64. Preregistration: docs/audits/2026-12-05-s5-five-fold-action-braids-suq2.md.
"""
from fractions import Fraction
from itertools import permutations
from math import factorial

N = 5
def partitions(n, m=None):
    m = n if m is None else m
    if n == 0:
        yield (); return
    for k in range(min(n, m), 0, -1):
        for r in partitions(n - k, k):
            yield (k,) + r

def mn_char(lam, mu):
    """Murnaghan-Nakayama via beta-numbers; lam, mu partitions."""
    if not mu:
        return 1 if not lam or sum(lam) == 0 else 0
    r, rest = mu[0], mu[1:]
    L = len(lam)
    beta = [lam[i] + (L - 1 - i) for i in range(L)]
    total = 0
    for i, b in enumerate(beta):
        nb = b - r
        if nb < 0 or nb in beta: continue
        sign = sum(1 for c in beta if nb < c < b)
        new = sorted([c for c in beta if c != b] + [nb], reverse=True)
        newlam = tuple(new[j] - (L - 1 - j) for j in range(L))
        newlam = tuple(x for x in newlam if x > 0)
        total += (-1) ** sign * mn_char(newlam, rest)
    return total

def cycle_type(p):
    seen, t = set(), []
    for i in range(len(p)):
        if i in seen: continue
        c, j = 0, i
        while j not in seen:
            seen.add(j); j = p[j]; c += 1
        t.append(c)
    return tuple(sorted(t, reverse=True))

def sign(p):
    return (-1) ** sum(c - 1 for c in cycle_type(p))

S5 = list(permutations(range(N)))
A5 = [p for p in S5 if sign(p) == 1]
shapes = list(partitions(N))
print("S5 shapes:", shapes)

# T1: restriction S5 -> A5, norm <chi|A5, chi|A5>
print("\nT1 restriction norm to A5 (1 = stays irreducible, 2 = splits):")
split = []
for lam in shapes:
    n2 = Fraction(sum(mn_char(lam, cycle_type(p)) ** 2 for p in A5), len(A5))
    dim = mn_char(lam, (1,) * N)
    rows = len(lam)
    print(f"  {lam}: dim {dim}, rows {rows}, norm {n2}")
    if n2 == 2: split.append(lam)
print("splitting shapes:", split)
assert split == [(3, 1, 1)]
assert all(len(l) >= 3 for l in split)

# T2: shapes with <=2 rows (Schur-Weyl for U_q(sl2) on 5 strands) never split
two_row = [l for l in shapes if len(l) <= 2]
print("\nT2 two-row shapes (SU_q(2) Schur-Weyl):", two_row,
      "dims", [mn_char(l, (1,) * N) for l in two_row],
      "spins", [Fraction(l[0] - (l[1] if len(l) > 1 else 0), 2) for l in two_row])

# T3: S5 character of (3,1,1) on 5-cycles is rational; A5 constituents 3,3' are not
chi = mn_char((3, 1, 1), (5,))
print("\nT3 chi_(3,1,1)(5-cycle) =", chi, "(rational); A5 pieces are (1+-sqrt5)/2 with sum", chi)
assert chi == 1

# T4: Fibonacci / SU_q(2) side at q = exp(i pi/5): [n] in Z[phi]; Galois phi -> 1-phi
def qint_phi(n):
    a, b = (Fraction(0), Fraction(0)), (Fraction(1), Fraction(0))   # [0],[1]
    seq = [a, b]
    for _ in range(2, n + 1):
        x, y = seq[-1], seq[-2]
        # [k+1] = phi [k] - [k-1]; phi*(a+b phi) = b + (a+b) phi
        new = (x[1] - y[0], x[0] + x[1] - y[1])
        seq.append(new)
    return seq[n]
def galois(x): return (x[0] + x[1], -x[1])      # phi -> 1 - phi
print("\nT4 [n]_q at q=e^{i pi/5} as a+b*phi, and Galois average (x + sigma x)/2:")
for n in range(1, 6):
    x = qint_phi(n); g = galois(x)
    avg = ((x[0] + g[0]) / 2, (x[1] + g[1]) / 2)
    print(f"  [{n}] = {x[0]} + {x[1]} phi ; average = {avg[0]} + {avg[1]} phi")
assert qint_phi(5) == (0, 0)  # root of unity truncation at [5]=0
avg2 = ((qint_phi(2)[0] + galois(qint_phi(2))[0]) / 2, (qint_phi(2)[1] + galois(qint_phi(2))[1]) / 2)
assert avg2 == (Fraction(1, 2), Fraction(0))

# T5: Hecke H_5 block dimensions equal S5 dimensions; sum f^2 = 120
print("\nT5 sum f^2 =", sum(mn_char(l, (1,) * N) ** 2 for l in shapes))
print("Convention-D support (<=2 rows) dims squared sum =",
      sum(mn_char(l, (1,) * N) ** 2 for l in two_row), "of", factorial(N))
print("\nALL ASSERTIONS PASSED")
