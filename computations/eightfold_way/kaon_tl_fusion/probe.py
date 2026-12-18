#!/usr/bin/env python3
"""TL fusion vs N40 (qou-mk34). Exact sympy. See PREREGISTRATION.md."""
import itertools, sympy as sp
q = sp.symbols('q', positive=True)
def qi(n): return sp.cancel((q**n - q**-n)/(q - 1/q))
T = sp.cancel(qi(3)*qi(4))
def fuse(mult, k):  # mult: dict label->mult ; tensor with V_1
    out = {}
    for j, m in mult.items():
        out[j+1] = out.get(j+1, 0) + m
        if j >= 1: out[j-1] = out.get(j-1, 0) + m
    return out
def prod(a, b):
    m = {a: 1}
    for _ in range(b): m = fuse(m, 1)   # V_a x V_1^b is not V_a x V_b; use Clebsch below
    return m
def cg(a, b):  # V_a x V_b = sum V_{a+b-2i}, i=0..min(a,b)
    return {a+b-2*i: 1 for i in range(min(a, b)+1)}
print('T1 single irrep [k+1]==[3][4]:', [k for k in range(0, 40) if sp.cancel(qi(k+1)-T) == 0])
chk = [(a, b) for a in range(1, 7) for b in range(1, 7)
       if sp.cancel(sum(qi(j+1)*m for j, m in cg(a, b).items()) - qi(a+1)*qi(b+1)) != 0]
print('fusion/dim consistency failures:', chk)
t2 = [(a, b) for a in range(1, 7) for b in range(1, 7) if sp.cancel(qi(a+1)*qi(b+1)-T) == 0]
print('T2 products V_a x V_b with dim_q [3][4]:', t2, 'of 36; decomposition of (2,3):', cg(2, 3))
m = {0: 1}; mults = {}
for n in range(1, 13):
    m = fuse(m, 1); mults[n] = dict(sorted(m.items()))
hit = [(n, k, v) for n, d in mults.items() for k, v in d.items() if v == 12]
print('T3 multiplicity 12 occurs at (n,k,mult):', hit)
print('   n=7 mults:', mults[7], ' n=8:', mults[8])
vals = {(a, b): qi(a+1)*qi(b+1) for a in range(1, 7) for b in range(1, 7)}
t4 = [(x, y) for x in vals for y in vals if sp.cancel(vals[x]/vals[y]-T) == 0]
print('T4 ordered pairs with ratio [3][4]:', len(t4), 'of', len(vals)**2, t4[:6])
v3 = {k: qi(k[0]+1)*qi(k[1]+1)*qi(k[2]+1) for k in itertools.product(range(1, 5), repeat=3)}
t5 = [(x, y) for x in v3 for y in v3 if sp.cancel(v3[x]/v3[y]-T) == 0]
print('T5 triple products: pairs with ratio [3][4]:', len(t5), 'of', len(v3)**2)
cat = [sp.catalan(n) for n in range(0, 9)]
print('T6 Catalan ranks n=0..8:', cat, ' contains 12:', 12 in cat)
