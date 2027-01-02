"""Exact checks for docs/audits/2027-01-02-linked-loops-general.md (sympy, no floats)."""
import sympy as sp
ok = []
def check(name, cond):
    ok.append(bool(cond)); print(('PASS' if cond else 'FAIL'), name)
s = sp.symbols('s', positive=True); q = s**2
def br(n): return sp.Add(*[q**sp.Rational(n - 1 - 2*i, 1) for i in range(n)]) if n > 0 else sp.Integer(0)
def hb(x): return s**x - s**(-x)       # bracket at half steps
# (1) general m, n
for m in range(1, 7):
    for n in range(1, 9):
        lhs = hb(m)*hb(2)*sum(br(m*k) for k in range(1, n + 1))
        check(f'm={m}, n={n}: {{m}}{{2}} sum_(k=1..n) [mk] = {{mn}}{{m(n+1)}}', sp.simplify(lhs - hb(m*n)*hb(m*(n + 1))) == 0)
# (2) Pieri at general N (the splitting page): qdim S^a * qdim S^b = sum_i qdim(a+b-i, i), i = 0..min(a, b)
def qdim(shape, N):
    val = sp.Integer(1)
    conj = [sum(1 for r in shape if r > j) for j in range(shape[0])] if shape and shape[0] > 0 else []
    for i, r in enumerate(shape):
        for j in range(r):
            hook = (r - j - 1) + (conj[j] - i - 1) + 1
            val *= br(N + j - i)/br(hook)
    return sp.simplify(val)
for N in (2, 3, 4):
    for a, b in ((1, 2), (2, 3), (3, 3), (2, 5)):
        parts = [(a + b - i, i) if i > 0 else (a + b,) for i in range(min(a, b) + 1)]
        check(f'N={N}, S^{a} x S^{b}: product of loop values = sum over the {min(a,b)+1} parts (a+b-i, i)',
              sp.simplify(qdim((a,), N)*qdim((b,), N) - sum(qdim(p, N) for p in parts)) == 0)
check('N = 2: parts of S^8 x S^9 have 18, 16, ..., 2 states', sorted(8 + 9 - 2*i + 1 for i in range(9)) == [2*k for k in range(1, 10)])
# (3) weight 1 against the Kirby weight [k]
check('weights 1: sum_(k=1..9) [2k] = [9][10]; weights [k]: sum [k]^2 is a different element',
      sp.simplify(sum(br(2*k) for k in range(1, 10)) - br(9)*br(10)) == 0
      and sp.simplify(sum(br(k)**2 for k in range(1, 10)) - br(9)*br(10)) != 0)
# (4) a pair charge/opposite: loop value d + 1/d equals [2] iff d = q^(+-1); Hopf with colour k is [2k] iff the turns are q^(+-k)
d = sp.symbols('d', positive=True)
sol = sp.solve(sp.Eq(d + 1/d, br(2)), d)
check('loop value d + 1/d of a pair (charge, opposite) equals [2] exactly for d = q or 1/q',
      set(sp.simplify(x) for x in sol) == {sp.simplify(q), sp.simplify(1/q)})
check('[k](q^k + q^-k) = [2k] for k = 1..9 (pair_hopf)', all(sp.simplify(br(k)*(q**k + q**(-k)) - br(2*k)) == 0 for k in range(1, 10)))
check('with turns equal to 1 (d = 1, no monodromy) the pair gives 2[k], not [2k]', sp.simplify(2*br(9) - br(18)) != 0)
# only m = 2 gives a product [a][b] (n >= 2): candidates with a + b - 2 = mn - 1 and ab = m n (n+1)/2
for m in range(1, 9):
    for n in range(2, 9):
        S = sp.expand(sum(br(m*k) for k in range(1, n + 1)))
        found = False
        for b_ in range(1, m*n + 1):
            a_ = m*n + 1 - b_
            if a_ >= b_ and a_*b_ == m*n*(n + 1)//2 and sp.simplify(S - br(a_)*br(b_)) == 0:
                found = True
        check(f'm={m}, n={n}: sum [mk] is a product [a][b] exactly when m = 2', found == (m == 2))
print(f'{sum(ok)}/{len(ok)} PASS')
