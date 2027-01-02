"""Exact checks for docs/audits/2027-01-02-the-vacuum-strip.md (sympy, no floats)."""
import sympy as sp
ok = []
def check(name, cond):
    ok.append(bool(cond)); print(('PASS' if cond else 'FAIL'), name)
q = sp.symbols('q', positive=True)
def br(n): return sp.Add(*[q**(n - 1 - 2*i) for i in range(n)])
two = br(2); m = two - 2
a, b, s, x, y = sp.symbols('a b s x y', positive=True)
def strip_middle(N, ra, vb, dg=0):
    # Dirichlet Laplacian on the N interior sites of the middle row of the box {0..N+1} x {0,1,2}:
    # row edges ra, vertical edges vb, diagonals (i,r)-(i+1,r+1) dg; outer rows and end columns grounded
    L = sp.zeros(N, N)
    for i in range(N):
        L[i, i] = 2*ra + 2*vb + 2*dg
        if i + 1 < N: L[i, i + 1] = -ra; L[i + 1, i] = -ra
    return L
def T(N):
    M = sp.zeros(N, N)
    for i in range(N):
        M[i, i] = two
        if i + 1 < N: M[i, i + 1] = -1; M[i + 1, i] = -1
    return M
for N in range(2, 11):
    L = strip_middle(N, a, m*a/2)
    Ls = strip_middle(N, s*a, s*m*a/2)
    check(f'N={N}: (1/a) L = T when 2b = ([2]-2) a, for every a; the same after (a,b) -> (sa,sb)',
          sp.simplify(L/a - T(N)) == sp.zeros(N, N) and sp.simplify(Ls/(s*a) - T(N)) == sp.zeros(N, N))
t = sp.sqrt(m/2)
check('Kenyon weights a = 1/t, b = t: ab = 1; strip condition gives t^2 = ([2]-2)/2 = (q-1)^2/(2q)',
      sp.simplify((1/t)*t - 1) == 0 and sp.simplify(2*t**2 - m) == 0 and sp.simplify(t**2 - (q - 1)**2/(2*q)) == 0)
check('t = (q^(1/2) - q^(-1/2))/sqrt(2) for q > 1: a half power of q and sqrt 2',
      sp.simplify(t**2 - ((sp.sqrt(q) - 1/sp.sqrt(q))/sp.sqrt(2))**2) == 0
      and sp.simplify((t - (sp.sqrt(q) - 1/sp.sqrt(q))/sp.sqrt(2)).subs(q, 4)) == 0)
# triangular strips (page item 8): b = x, d = y, a = (1 - xy)/(x + y); any point of 2(x+y)^2 = m(1-xy) gives T
yy = sp.Rational(1, 5)
xs = sp.solve(sp.Eq(2*(x + yy)**2, m*(1 - x*yy)), x)
xpos = [r for r in xs if sp.simplify(r.subs(q, 3)) > 0][0]
aa = (1 - xpos*yy)/(xpos + yy)
Lt = strip_middle(4, aa, xpos, yy)
check('triangular strip at y = 1/5 (page item 8) also gives T: the network behind the leak is not unique',
      sp.simplify((Lt/aa - T(4)).subs(q, 3)) == sp.zeros(4, 4) and sp.simplify((Lt/aa - T(4)).subs(q, sp.Rational(7, 5))) == sp.zeros(4, 4))
# colour values: det on k sites = [k+1]; corner response [n]/[n+1]; lengthening the box by one cell
for k in range(1, 11):
    check(f'k={k}: det T(k) = [k+1]; corner response [k]/[k+1]',
          sp.simplify(T(k).det() - br(k + 1)) == 0 and sp.simplify(T(k).inv()[0, 0] - br(k)/br(k + 1)) == 0)
check('step from 8 to 9 sites (9 to 10 row edges): [9]/[10] - [8]/[9] = 1/([9][10])',
      sp.simplify(br(9)/br(10) - br(8)/br(9) - 1/(br(9)*br(10))) == 0)
# ground necessary (page item 6): end row sum of T is [2] - 1, inner row sums [2] - 2
check('row sums of T: [2]-1 at the ends, [2]-2 inside; neither is 0 for q > 0, q != 1 at the ends',
      sp.simplify(sum(T(5).row(0)) - (two - 1)) == 0 and sp.simplify(sum(T(5).row(2)) - m) == 0)
# part two: the sum of Hopf links
def hopf(a, b): return br(a*b)   # Hopf link of colours a, b (a, b states), unnormalised: [ab] (cited)
for n in range(1, 13):
    check(f'n={n}: sum_(k=1..n) Hopf(2,k) = sum [2k] = [n][n+1]; telescope [2k] = [k][k+1] - [k-1][k]',
          sp.simplify(sum(hopf(2, k) for k in range(1, n + 1)) - br(n)*br(n + 1)) == 0
          and all(sp.simplify(br(2*k) - br(k)*br(k + 1) + (br(k - 1) if k > 1 else 0)*br(k)) == 0 for k in range(1, n + 1)))
# splitting of a row of n states times a row of n+1 states (the page at N = 2): parts with 2n, 2n-2, ..., 2 states
for n in range(1, 13):
    parts = [n + (n + 1) - 1 - 2*i for i in range(n)]
    check(f'n={n}: parts of {n} x {n+1} states have {sorted(parts)} states, each once; their values add to [n][n+1]',
          sorted(parts) == [2*k for k in range(1, n + 1)] and sp.simplify(sum(br(p_) for p_ in parts) - br(n)*br(n + 1)) == 0)
# other colours for the linking loop: only colour 2 gives [n][n+1] for all q
for a_ in (1, 3, 4):
    check(f'outer colour {a_}: sum_k Hopf({a_},k) differs from [9][10] as a function of q',
          sp.simplify(sum(hopf(a_, k) for k in range(1, 10)) - br(9)*br(10)) != 0)
# Kirby-colour weights [k] give another number; at q = 1 it is 570
kir = sum(br(k)*hopf(2, k) for k in range(1, 10))
check('weights [k] (Kirby colour): sum_k [k][2k] differs from [9][10]; at q = 1 it is 570',
      sp.simplify(kir - br(9)*br(10)) != 0 and kir.subs(q, 1) == 570)
# the manager's matter count 6[3][5]: equal to [9][10] only at q = 1
check('6[3][5] equals [9][10] at q = 1 (90) but not as a function of q',
      (6*br(3)*br(5)).subs(q, 1) == 90 and sp.simplify(6*br(3)*br(5) - br(9)*br(10)) != 0)
# h [2k] = s^(2k) - s^(-2k) at s = q
check('h [2k] = q^(2k) - q^(-2k), k = 1..9', all(sp.simplify((q - 1/q)*br(2*k) - (q**(2*k) - q**(-2*k))) == 0 for k in range(1, 10)))
print(f'{sum(ok)}/{len(ok)} PASS')
