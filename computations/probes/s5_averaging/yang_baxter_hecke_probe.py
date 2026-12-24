"""Part E-F of docs/audits/2026-12-05-s5-five-fold-action-braids-suq2.md (Yang-Baxter, heavily).
E: on the 3-strand 2-dim fusion block, F=[[a,b],[b,-a]], F^2=1, B1=diag(1,x), B2=F B1 F:
   the Yang-Baxter relation forces x in {1,-q^2,-q^-2} when a = 1/[2]_q; i.e. YB + F^2=1 = Hecke family.
   The golden (pentagon) locus a^2+a=1 is [2]^2=[2]+1.
F: H_5(q) at q^2 = primitive 5th root: block structure by 5-cores (Brauer line 1-4-6-4-1),
   sign twist reverses the line, the A5-split shape (3,1,1) is the middle node; TL_5 quotient at level 3.
Exact sympy only; no float64.
"""
import sympy as sp
from itertools import permutations

q, x, bb = sp.symbols('q x b')
a = 1 / (q + 1 / q)
b2 = sp.simplify(1 - a ** 2)
F = sp.Matrix([[a, bb], [bb, -a]])
R = sp.diag(1, x)
B2 = F * R * F
M = R * B2 * R - B2 * R * B2
# reduce b^2 -> b2 (entries odd in b carry an overall factor b)
def red(e):
    e = sp.expand(e)
    p = sp.Poly(e, bb)
    out = 0
    for (k,), c in p.terms():
        out += c * b2 ** (k // 2) * bb ** (k % 2)
    return sp.simplify(out)
print("PART E: YB with F^2=1, a=1/[2]_q (b^2=1-a^2)")
ents = [red(M[i, j]) for i in range(2) for j in range(2)]
polys = [sp.factor(sp.numer(sp.together(e / (bb if e.has(bb) else 1)))) for e in ents]
for p in polys: print("  entry numerator:", p)
cand = [sp.Integer(1), -q ** 2, -q ** -2]
allzero = all(sp.simplify(red(e.subs(x, c))) == 0 for e in ents for c in cand)
print("  x in {1, -q^2, -q^-2} solves all four entries:", allzero)
assert allzero
# no other solution: the cubic in x has exactly these three roots
cub = sp.Poly(sp.numer(sp.together(ents[3])), x)
print("  cubic degree in x:", cub.degree(), " roots match:", sp.simplify(cub.as_expr() / cub.LC() - sp.expand((x - 1) * (x + q ** 2) * (x + q ** -2))) == 0 or
      sp.factor(cub.as_expr()))
# golden locus a^2+a=1 <=> [2]^2=[2]+1 ; solve for q
t = sp.symbols('t')
num = sp.numer(sp.together(a ** 2 + a - 1))
print("  a^2+a-1 numerator in q:", sp.factor(num))
fa = sp.factor_list(sp.numer(sp.together(1 + (q + 1 / q) - (q + 1 / q) ** 2)))
print("  [2]^2=[2]+1 factors:", fa[1], " (Phi_10(q)=q^4-q^3+q^2-q+1; Phi_5 = q^4+q^3+q^2+q+1)")
assert any(sp.simplify(f - sp.cyclotomic_poly(10, q)) == 0 or sp.simplify(f - sp.cyclotomic_poly(5, q)) == 0 or sp.simplify(f + sp.cyclotomic_poly(10, q)) == 0 for f, _ in fa[1])
print("  So pentagon-golden <=> q a primitive 10th root (q^2 primitive 5th), x = -q^{+-2}: the four Galois-related structures.")

print("\nPART F: H_5(q), q^2 a primitive 5th root: blocks by 5-core")
def partitions(n, m=None):
    m = n if m is None else m
    if n == 0: yield (); return
    for k in range(min(n, m), 0, -1):
        for r in partitions(n - k, k): yield (k,) + r
def hooks(lam):
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])] if lam else []
    return [lam[i] - j + conj[j] - i - 1 for i in range(len(lam)) for j in range(lam[i])]
def core(lam, e):
    lam = list(lam)
    while True:
        beta = [lam[i] + len(lam) - 1 - i for i in range(len(lam))]
        moved = False
        for i, bt in enumerate(beta):
            if bt - e >= 0 and (bt - e) not in beta:
                beta[i] = bt - e; moved = True; break
        if not moved: break
        beta = sorted(beta, reverse=True)
        lam = [beta[i] - (len(beta) - 1 - i) for i in range(len(beta))]
    return tuple(x_ for x_ in lam if x_ > 0)
def conj(lam): return tuple(sum(1 for r in lam if r > j) for j in range(lam[0]))
def dim(lam):
    from math import factorial
    n = sum(lam); p = 1
    for h in hooks(lam): p *= h
    return factorial(n) // p
blocks = {}
for lam in partitions(5):
    blocks.setdefault(core(lam, 5), []).append(lam)
for c, L in blocks.items():
    print(f"  5-core {c or '()'}: shapes {L}, dims {[dim(l) for l in L]}, weight {(5-sum(c))//5}")
main = blocks[()]
assert sorted(main, reverse=True) == [(5,), (4, 1), (3, 1, 1), (2, 1, 1, 1), (1, 1, 1, 1, 1)]
assert sorted(dim(l) for l in main) == [1, 1, 4, 4, 6]
assert blocks[(3, 2)] == [(3, 2)] and blocks[(2, 2, 1)] == [(2, 2, 1)]
line = [(5,), (4, 1), (3, 1, 1), (2, 1, 1, 1), (1, 1, 1, 1, 1)]
print("  principal block = hook shapes; Brauer line:", " - ".join(str(dim(l)) for l in line))
print("  sign twist (conjugation) reverses the line:", [conj(l) for l in line] == line[::-1], "; fixed node:", [l for l in line if conj(l) == l])
assert [conj(l) for l in line] == line[::-1] and [l for l in line if conj(l) == l] == [(3, 1, 1)]

# TL quotient at level k=3 (q primitive 10th root): paths of length 5 from 0 on A4 diagram
adj = {0: [1], 1: [0, 2], 2: [1, 3], 3: [2]}
v = {0: 1, 1: 0, 2: 0, 3: 0}
for _ in range(5):
    w = {j: 0 for j in v}
    for i, c in v.items():
        for j in adj[i]: w[j] += c
    v = w
print("\n  SU(2)_3 (A4 path): multiplicity of spin j/2 in V^5:", v, " dim End = sum m^2 =", sum(c * c for c in v.values()))
print("  generic TL_5 simple dims 1,4,5 (spins 5/2,3/2,1/2); at level 3 spin 5/2 is negligible, spin 3/2 -> m =", v[3], ", spin 1/2 -> m =", v[1])
print("\nALL ASSERTIONS PASSED")
