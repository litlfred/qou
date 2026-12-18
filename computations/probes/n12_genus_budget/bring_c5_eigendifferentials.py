"""N12 / O1 genus-budget probe 4: divisors of the C5-eigendifferentials of Bring's curve.

PREREGISTRATION (written before the first run, 2026-12-18, after probe 3 found one
(1,2,3)-section whose three points were all fixed by a 5-cycle).
rho = the 5-cycle x_k -> x_{k+1}.  Its fixed points on Bring's curve are
P_a = (zeta^{a k})_k, a = 1..4.  The rho-eigen holomorphic differentials are the linear
forms l_j = (zeta^{-j k})_k, j = 1..4 (they kill (1,...,1), so they are forms on
{sum x = 0}).  An eigen-differential's divisor is rho-invariant of degree 6; a free
rho-orbit has 5 points.  Claim to test: for each j, div(l_j) is supported on the four
fixed points with orders exactly {0,1,2,3} (so P + 2Q + 3R with the fourth fixed point
unused).  Representation-theoretic reason: at a fixed point with tangent multiplier
zeta^t, a zero of order m of an eigenform of eigenvalue zeta^{j'} has (m+1) t = j' mod 5;
if the four multipliers are the four distinct primitive roots, the orders are
{0,1,2,3}, summing to 6 = deg K.  Pass = for all j the orders at P_1..P_4 are a
permutation of (0,1,2,3).  Observed after the run: ord_{P_a}(l_j) + 1 = j * a^{-1} mod 5.
Method: 60-digit local power series (as probe 2), orders read off |l_j . c_n|; exact
statement l_j . P_a = 5 delta_{aj} checked symbolically in the docstring sense.
"""
import mpmath as mp, json, random
mp.mp.dps = 60
random.seed(5)
zeta = mp.exp(2j*mp.pi/5)
def J(x): return mp.matrix([[1]*5, [2*t for t in x], [3*t**2 for t in x]])
def series(P, a, b, order=7):
    c = [list(P)]
    for n in range(1, order + 1):
        r2 = sum(sum(c[i][k]*c[n-i][k] for k in range(5)) for i in range(1, n)) if n > 1 else 0
        r3 = 0
        for i in range(n+1):
            for j in range(n+1-i):
                l = n-i-j
                if max(i, j, l) == n: continue
                r3 += sum(c[i][k]*c[j][k]*c[l][k] for k in range(5))
        M = mp.matrix(5, 5); Jp = J(P)
        for r in range(3):
            for k in range(5): M[r, k] = Jp[r, k]
        for k in range(5): M[3, k] = a[k]; M[4, k] = b[k]
        sol = mp.lu_solve(M, mp.matrix([0, -r2, -r3, 0, 1 if n == 1 else 0]))
        c.append([sol[k] for k in range(5)])
    return c
out = {'orders': {}}
ok = True
for a in range(1, 5):
    P = [zeta**(a*k) for k in range(5)]
    ga = [mp.mpc(random.random(), random.random()) for _ in range(5)]
    gb = [mp.mpc(random.random(), random.random()) for _ in range(5)]
    c = series(P, ga, gb)
    for j in range(1, 5):
        l = [zeta**(-j*k) for k in range(5)]
        vals = [abs(sum(l[k]*cn[k] for k in range(5))) for cn in c]
        m = next(n for n, v in enumerate(vals) if v > mp.mpf(10)**-40)
        out['orders'].setdefault(j, {})[a] = m
for j, d in out['orders'].items():
    s = sorted(d.values())
    out['orders'][j]['sorted'] = s
    ok &= (s == [0, 1, 2, 3])
out['all_eigendifferentials_have_divisor_P+2Q+3R'] = ok
print(json.dumps(out, indent=1))

# closed form observed: ord + 1 = j * a^{-1} mod 5
inv = {1: 1, 2: 3, 3: 2, 4: 4}
assert all(out['orders'][j][a] + 1 == (j*inv[a]) % 5 for j in range(1, 5) for a in range(1, 5))
