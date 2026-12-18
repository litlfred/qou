"""N12 / O1 genus-budget probe 2: vanishing sequences of holomorphic differentials on
Bring's curve at the special points (stabiliser C5, C4, C2) and at a generic point.

PREREGISTRATION (written before the first run, 2026-12-18).
Bring's curve: sum x = sum x^2 = sum x^3 = 0 in P^4; canonical (genus 4), so holomorphic
differentials = linear forms on {sum x = 0}.  The vanishing sequence of H^0(K) at P is the
set of n for which the n-th Taylor coefficient c_n of a local parametrisation is not in the
span of c_0..c_{n-1}.  Total Weierstrass weight = g^3 - g = 60, and by S5 the weight is
constant on orbits of sizes 24 (C5), 30 (C4), 60 (C2), 120 (generic).
Question: which orbit carries the Weierstrass points, and what are the positive vanishing
orders at a generic point?  Prediction: generic point -> {0,1,2,3} (positive part {1,2,3},
sum 6 = 2g-2 because g(g-1)/2 = 2g-2 at g = 4).  No prediction on which orbit is
Weierstrass; the run decides.  Pass = weights found sum to 60 over the orbits.
Method: power series of the curve at P to order 8 by exact linear recursion, done in mpmath
at 80 digits; rank decisions by singular values, gap between "zero" (< 1e-60) and nonzero
(> 1e-6) reported.  No measured value enters.
"""
import mpmath as mp, json, itertools, random
mp.mp.dps = 80
ORDER = 8

def F(x):  # equations
    return [sum(x), sum(t**2 for t in x), sum(t**3 for t in x)]
def J(x):
    return mp.matrix([[1]*5, [2*t for t in x], [3*t**2 for t in x]])

def series(P, a, b):
    """x(t) = sum c_n t^n on the cone, gauge a.c_n = 0 (n>=1), b.c_1 = 1, b.c_n = 0 (n>=2)."""
    c = [mp.matrix(P)]
    for n in range(1, ORDER + 1):
        # coefficient of t^n in F_k(x(t)) with c_n unknown: J(P) c_n + rhs_n = 0
        rhs = [mp.mpf(0)]*3
        # degree-2 part: sum_{i+j=n, 0<i,j<n} c_i . c_j
        for i in range(1, n):
            j = n - i
            rhs[1] += sum(c[i][k]*c[j][k] for k in range(5))
        # degree-3: sum over (i,j,l) with i+j+l=n, none equal n
        r3 = mp.mpf(0)
        for i in range(n + 1):
            for j in range(n + 1 - i):
                l = n - i - j
                if max(i, j, l) == n: continue
                r3 += sum(c[i][k]*c[j][k]*c[l][k] for k in range(5))
        rhs[2] = r3
        M = mp.matrix(5, 5); v = mp.matrix(5, 1)
        Jp = J(P)
        for r in range(3):
            for k in range(5): M[r, k] = Jp[r, k]
            v[r] = -rhs[r]
        for k in range(5): M[3, k] = a[k]; M[4, k] = b[k]
        v[3] = 0; v[4] = 1 if n == 1 else 0
        c.append(mp.lu_solve(M, v))
    return c

def check(c, t=mp.mpf('1e-6')):
    x = [sum(c[n][k]*t**n for n in range(len(c))) for k in range(5)]
    return max(abs(e) for e in F(x))

def vanishing(c):
    seq, basis = [], []
    for n, cn in enumerate(c):
        vec = [cn[k] for k in range(5)]
        # rank test via Gram-Schmidt residual
        r = list(vec)
        for bb in basis:
            proj = sum(mp.conj(bb[k])*r[k] for k in range(5))
            r = [r[k] - proj*bb[k] for k in range(5)]
        nr = mp.sqrt(sum(abs(z)**2 for z in r))
        nv = mp.sqrt(sum(abs(z)**2 for z in vec)) or 1
        rel = nr/nv
        if rel > mp.mpf('1e-30'):
            basis.append([z/nr for z in r]); seq.append((n, float(rel)))
        else:
            seq.append((n, 'dep', float(rel)))
        if len(basis) == 4: break
    return seq

zeta = mp.exp(2j*mp.pi/5)
I = mp.mpc(0, 1)
points = {
  'C5': [zeta**k for k in range(5)],
  'C4': [1, -1, I, -I, 0],
}
# C2 point: x1 = x2 = a, (a,b,c,d) with 2a+b+c+d=0 etc.; solve numerically by Newton
def newton(x, extra):
    x = mp.matrix(x)
    for _ in range(200):
        f = F(list(x)) + [extra[0](list(x)), extra[1](list(x))]
        Jm = mp.matrix(5, 5)
        Jc = J(list(x))
        for r in range(3):
            for k in range(5): Jm[r, k] = Jc[r, k]
        for r in range(2):
            for k in range(5):
                h = mp.mpf('1e-40'); y = list(x); y[k] += h
                Jm[3 + r, k] = (extra[r](y) - extra[r](list(x)))/h
        dx = mp.lu_solve(Jm, -mp.matrix(f))
        x += dx
        if mp.norm(dx) < mp.mpf('1e-70'): break
    return list(x)
random.seed(1)
c2 = newton([1, 1, mp.mpc(random.random(), random.random()), mp.mpc(random.random(), random.random()), mp.mpc(-1, .3)],
            [lambda x: x[0] - x[1], lambda x: x[0] - 1])
points['C2'] = c2
gen = newton([1, mp.mpc(.3, .7), mp.mpc(-.4, .2), mp.mpc(.1, -.9), mp.mpc(-.5, .1)],
             [lambda x: x[0] - 1, lambda x: x[1] - mp.mpc('0.31', '0.77')])
points['generic'] = gen
out = {}
for name, P in points.items():
    assert max(abs(e) for e in F(P)) < mp.mpf('1e-60'), name
    a = [mp.mpc(random.random(), random.random()) for _ in range(5)]
    b = [mp.mpc(random.random(), random.random()) for _ in range(5)]
    # gauge: a.P != 0 needed? a.c_n = 0 for n>=1 fixes scaling; b fixes the parameter
    c = series(P, a, b)
    res = check(c)
    out[name] = dict(series_residual=float(res), vanishing=vanishing(c))
print(json.dumps(out, indent=1))
