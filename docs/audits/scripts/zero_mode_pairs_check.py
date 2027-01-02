"""Exact checks for 2027-01-02-nine-from-pairs-of-zero-modes.md."""
import sympy as sp
from itertools import permutations
from collections import Counter
from fractions import Fraction as F
q = sp.symbols('q'); nb = lambda n: sum(q**(n-1-2*i) for i in range(n))
hit = [g for g in range(3, 2000) if g*(g+1)//2-(3*g-3) == 1]; print('g >= 3 with neighbours:', hit)
print('g with 3g-3 = 2g+1:', [g for g in range(3, 2000) if 3*g-3 == 2*g+1])
for n in range(1, 11):
    w = [n-1-2*i for i in range(n)]; s2 = sum(q**(w[i]+w[j]) for i in range(n) for j in range(i, n))
    assert sp.expand(nb(2)*s2-nb(n)*nb(n+1)) == 0
print('[n][n+1] = [2] dim_q Sym^2 (n states), n <= 10; so q[n][n+1] = (level 1 of L) x dim_q Sym^2')
w = [3, 1, -1, -3]; c = Counter(w[i]+w[j] for i in range(4) for j in range(i, 4)); d7 = Counter(range(-6, 7, 2)); d7.update(range(-2, 3, 2))
assert c == d7; print('pairs of a spin-3/2 set: [7] + [3], not [10]')
# S5: H^0(K) = sign x standard; pairs = 1 + 4 + 5
P = list(permutations(range(5)))
def fix(p): return sum(p[i] == i for i in range(5))
def sq(p): return tuple(p[p[i]] for i in range(5))
std = lambda p: fix(p)-1
two = lambda p: sum(1 for i in range(5) for j in range(i) if {p[i], p[j]} == {i, j})
v32 = lambda p: two(p)-fix(p)
S = lambda p: F(std(p)**2+std(sq(p)), 2)
ip = lambda a, b: F(sum(a(p)*b(p) for p in P), 120)
print('pairs under S5: trivial', ip(S, lambda p: 1), ', standard', ip(S, std), ', (3,2)', ip(S, v32), '; dimension', S(tuple(range(5))))
# the quadric is P1 x P1: H^0(K) = 2 x 2; pairs = 3 x 3 + 1
t = sp.symbols('t'); two2 = [a+b*t for a in (1, -1) for b in (1, -1)]
pairs = Counter(two2[i]+two2[j] for i in range(4) for j in range(i, 4)); nine = Counter(a+b*t for a in (2, 0, -2) for b in (2, 0, -2)); nine[sp.Integer(0)] += 1
assert Counter({sp.expand(k): v for k, v in pairs.items()}) == Counter({sp.expand(k): v for k, v in nine.items()}); print('pairs of (2 x 2) = (3 x 3) + 1, for two independent weights')
