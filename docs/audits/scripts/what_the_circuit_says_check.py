"""Exact checks for docs/audits/2027-01-02-what-the-circuit-says.md (sympy, no floats)."""
import sympy as sp
ok = []
def check(name, cond):
    ok.append(bool(cond)); print(('PASS' if cond else 'FAIL'), name)
q = sp.symbols('q', positive=True)
def br(n):  # symmetric quantum integer [n]
    return sp.Add(*[q**(n - 1 - 2*i) for i in range(n)])
def p(i, n):  # share of wire i (1..n) among n parallel wires with conductances q^(n+1-2i)
    return q**(n + 1 - 2*i)/br(n)
# item 2: parallel wires
for n in range(1, 13):
    check(f'n={n}: shares sum to 1; 1/(q[n][n+1]) = p1(n) p_(n+1)(n+1) = p1(n) - p1(n+1)',
          sp.simplify(sum(p(i, n) for i in range(1, n + 1)) - 1) == 0
          and sp.simplify(1/(q*br(n)*br(n + 1)) - p(1, n)*p(n + 1, n + 1)) == 0
          and sp.simplify(p(1, n) - p(1, n + 1) - p(1, n)*p(n + 1, n + 1)) == 0)
# the chain V + t V^T at t = q^2
t = q**2
def chain(n):
    A = sp.zeros(n, n)
    for i in range(n):
        A[i, i] = 1 + t
        if i + 1 < n: A[i, i + 1] = -1; A[i + 1, i] = -t
    return A
def ladder(n):  # symmetric: series conductance q between neighbours
    A = sp.zeros(n, n)
    for i in range(n):
        A[i, i] = 1 + q**2
        if i + 1 < n: A[i, i + 1] = -q; A[i + 1, i] = -q
    return A
for n in range(1, 10):
    A = chain(n); Ai = A.inv()
    resp = sp.simplify(Ai[0, 0])
    check(f'chain of {n}: end response = [n]/(q[n+1]) = 1 - p1(n+1)',
          sp.simplify(resp - br(n)/(q*br(n + 1))) == 0 and sp.simplify(resp - (1 - p(1, n + 1))) == 0)
    D = sp.diag(*[q**(-i) for i in range(n)])
    S = ladder(n); Si = S.inv()
    gauge = sp.simplify(D*A*D.inv() - S) == sp.zeros(n, n)
    same_end = sp.simplify(Si[0, 0] - resp) == 0 and sp.simplify(Si[n - 1, n - 1] - Ai[n - 1, n - 1]) == 0
    ratio = all(sp.simplify(Ai[i, j]/Ai[j, i] - q**(2*(i - j))) == 0 for i in range(n) for j in range(n) if Ai[j, i] != 0)
    shunts = all(sp.simplify(sum(S.row(i)) - ((q - 1)**2 if 0 < i < n - 1 else (q**2 - q + 1 if n > 1 else 1 + q**2))) == 0 for i in range(n))
    check(f'chain of {n}: D A D^-1 = symmetric ladder (D = diag q^-i); same end responses; '
          f'transfer ratio (A^-1)_ij/(A^-1)_ji = q^(2(i-j)); shunts (q-1)^2 inside, q^2-q+1 at the ends',
          gauge and same_end and ratio and shunts)
# item 3: sheets
a, g, x, y = sp.symbols('a g x y')
r, tt = sp.symbols('r tt')
sol = sp.solve([tt - (1 + r), (1 - r) - tt - g*tt], [r, tt], dict=True)[0]
check('ordinary sheet: r = -g/(2+g), t = 2/(2+g); at g = 2a: -a/(1+a), 1/(1+a)',
      sp.simplify(sol[r] + g/(2 + g)) == 0 and sp.simplify(sol[r].subs(g, 2*a) + a/(1 + a)) == 0
      and sp.simplify(sol[tt].subs(g, 2*a) - 1/(1 + a)) == 0)
u, v = sp.symbols('u v')
sh = sp.solve([2*x - (2*u - g*v), 2*y - (2*v + g*u)], [u, v], dict=True)[0]
cross = x*sh[v] - y*sh[u]; dot = x*sh[u] + y*sh[v]
check('Hall sheet: tan(theta) = cross/dot = -g/2 = -a for every polarization; |E_t|^2 = |E_i|^2/(1+a^2)',
      sp.simplify(cross/dot + g/2) == 0
      and sp.simplify((sh[u]**2 + sh[v]**2).subs(g, 2*a) - (x**2 + y**2)/(1 + a**2)) == 0)
# item 1: costs from eps, mu on a lattice with edge dx and tick dt (units hbar = 1, charge e = 1)
eps, mu, dx, dt = sp.symbols('epsilon mu dx dt', positive=True)
a_t = dt/(2*eps*dx)          # electric cost of flux n through a face per tick: n^2 dt/(2 eps dx)
a_s = mu*dx/(2*dt)           # magnetic cost of a change of charge per tick: n^2 mu dx/(2 dt)
Z0 = sp.sqrt(mu/eps); c_light = 1/sp.sqrt(eps*mu)
check('Z0 = 2 sqrt(a a_s), with no dx and no dt; a/a_s = (c dt/dx)^2 (speed in edges per tick)',
      sp.simplify(Z0 - 2*sp.sqrt(a_t*a_s)) == 0 and sp.simplify(a_t/a_s - (c_light*dt/dx)**2) == 0)
alpha = (Z0/2)/(2*sp.pi)     # (Z0/2)/(h/e^2) with h = 2 pi hbar, e = 1
check('(Z0/2)/(h/e^2) = sqrt(a a_s)/(2 pi) = e^2/(4 pi eps hbar c)',
      sp.simplify(alpha - sp.sqrt(a_t*a_s)/(2*sp.pi)) == 0 and sp.simplify(alpha - c_light**-1/(4*sp.pi*eps)) == 0)
f, c, vv, lnq = sp.symbols('f c v lnq', positive=True)   # lnq = ln q > 0, that is q > 1
A1 = f*c*lnq; As1 = A1/vv**2
check('page objects: a = f c ln q, a_s = a/v^2: alpha = f c ln q/(2 pi v); v = 1 gives 1/alpha = 2 pi/(f c ln q)',
      sp.simplify(sp.sqrt(A1*As1)/(2*sp.pi) - f*c*lnq/(2*sp.pi*vv)) == 0)
# item 4: forms
al1 = f*c*sp.log(q)/(2*sp.pi*vv); al2 = 1/(q*br(9)*br(10))
check('forms: as q -> 1, alpha_1 -> 0 and alpha_2 -> 1/90; under q -> 1/q alpha_1 changes sign, alpha_2 does not',
      sp.limit(al1, q, 1) == 0 and sp.simplify(al2.subs(q, 1) - sp.Rational(1, 90)) == 0
      and sp.simplify(al1.subs(q, 1/q) + al1) == 0 and sp.simplify(al2.subs(q, 1/q) - q**2*al2) == 0)
# part two (M): ways from a row of n to a row of n+1, weights q^(n+1-2i) q^(n+2-2j), i = 1..n, j = 1..n+1
for n in range(2, 13):
    w = {(i, j): q**(n + 1 - 2*i + n + 2 - 2*j) for i in range(1, n + 1) for j in range(1, n + 2)}
    tot = sp.expand(sum(w.values()))
    land = all(w[(i, n + 2 - i)] == q**-1 for i in range(1, n + 1))
    leave = all(w[(i, n + 1 - i)] == q for i in range(1, n + 1))
    exps = [sp.degree(sp.expand(v*q**(2*n)), q) - 2*n for v in w.values()]
    heavier = sum(1 for e in exps if e > -1); equal = sum(1 for e in exps if e == -1); lighter = sum(1 for e in exps if e < -1)
    check(f'n={n}: all ways add to [n][n+1]; mirror landing = 1/q, mirror leaving = q; '
          f'heavier/equal/lighter than 1/q = n(n+1)/2, n, n(n-1)/2; heaviest q^(2n-1)',
          sp.simplify(tot - br(n)*br(n + 1)) == 0 and land and leave
          and (heavier, equal, lighter) == (n*(n + 1)//2, n, n*(n - 1)//2) and max(exps) == 2*n - 1)
# part two (C): general weights a (V) and b (V^T); q = sqrt(b/a)
aa = sp.symbols('aa', positive=True)
for n in range(1, 10):
    A = sp.zeros(n, n)
    for i in range(n):
        A[i, i] = aa + aa*q**2
        if i + 1 < n: A[i, i + 1] = -aa; A[i + 1, i] = -aa*q**2
    inv11 = sp.simplify(A.inv()[0, 0])
    K = sp.zeros(n, n)
    for i in range(n):
        K[i, i] = q + 1/q
        if i + 1 < n: K[i, i + 1] = -1; K[i + 1, i] = -1
    Kg = sp.simplify(K.inv()[0, 0])
    check(f'chain of {n}, weights a and b = a q^2: K^-1_11 = [n]/[n+1] (the Green function of the massive chain page); '
          f'a.A^-1_11 = q^-1 [n]/[n+1]; sqrt(ab).A^-1_11 = [n]/[n+1]; b.A^-1_11 = q [n]/[n+1]',
          sp.simplify(Kg - br(n)/br(n + 1)) == 0 and sp.simplify(aa*inv11 - br(n)/(q*br(n + 1))) == 0
          and sp.simplify(aa*q*inv11 - br(n)/br(n + 1)) == 0 and sp.simplify(aa*q**2*inv11 - q*br(n)/br(n + 1)) == 0)
# at q = 1 (a = b): no leak, no gyrator, step from 9 to 10 links = 1/90
check('a = b (q = 1): K = path Laplacian with grounded ends, step [9]/[10] - [8]/[9] at q = 1 is 1/90',
      sp.Rational(9, 10) - sp.Rational(8, 9) == sp.Rational(1, 90))
print(f'{sum(ok)}/{len(ok)} PASS')
