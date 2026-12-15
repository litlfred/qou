"""Round-4 probe, preregistered in PREREG-round4-ideal-gas.md. Exact in Q(q) (sympy), then mpmath."""
import sympy as sp
import mpmath as mp
mp.mp.dps = 40
q = sp.symbols('q', positive=True)
out = []
def pr(*a):
    s = ' '.join(str(v) for v in a); print(s); out.append(s)

# two-site sigma on |00>,|01>,|10>,|11>  (exclusion-forces-convention-d)
S2 = sp.Matrix([[q, 0, 0, 0],
                [0, q - 1/q, q, 0],
                [0, 1/q, 0, 0],
                [0, 0, 0, q]])
assert sp.simplify(S2*S2 - (q - 1/q)*S2 - sp.eye(4)) == sp.zeros(4)
I2 = sp.eye(2)
s0 = sp.kronecker_product(S2, I2)
s1 = sp.kronecker_product(I2, S2)
assert sp.simplify(s0*s1*s0 - s1*s0*s1) == sp.zeros(8)
D1 = sp.diag(1, q**2)
D = sp.kronecker_product(sp.kronecker_product(D1, D1), D1)
def trM(M):
    return sp.simplify((D*M).trace() / D.trace())
s1inv = s1.inv()
V = s0*s1inv
t_s, t_V, t_V3 = trM(s0), trM(V), trM(V**3)
pr("tr_M(sigma) =", sp.factor(t_s), "(expect q^3/(q^2+1))")
pr("tr_M(V) =", sp.factor(t_V))
pr("tr_M(V^3) =", sp.factor(t_V3))
beta = q/(q - 1)
E1 = sp.exp(-beta*(t_V3 - 1)) * (beta*t_s)**2 * (beta*t_V)
dCP = (q**2 - 1)/(q**2 + 1)

def num(expr, qv):
    return mp.mpf(sp.N(expr.subs(q, sp.nsimplify(qv) if isinstance(qv, str) else qv), 40))
qN = sp.sqrt((sp.sqrt(3) - 1 + 4))/2 + sp.sqrt(sp.sqrt(3) - 1)/2
qD = sp.sqrt(((sp.sqrt(19) - 3)/2 + 4))/2 + sp.sqrt((sp.sqrt(19) - 3)/2)/2
q0 = sp.Rational('1.1099785827513808075916690956')
for name, qv in [("q_N", qN), ("q_D", qD), ("q0", q0)]:
    vals = {k: sp.N(e.subs(q, qv), 20) for k, e in
            [("beta", beta), ("trs", t_s), ("trV", t_V), ("trV3-1", t_V3 - 1), ("E1", E1)]}
    pr(f"E1 {name}: q={sp.N(qv,15)} " + ' '.join(f"{k}={v}" for k, v in vals.items()))
pr("E2 at q_N: dCP*E1 =", sp.N((dCP*E1).subs(q, qN), 15), " dCP(q_N) =", sp.N(dCP.subs(q, qN), 12))
# comparison solve
f = sp.lambdify(q, sp.log(E1) - sp.log(sp.Rational(61, 10**11)), 'mpmath')
for start in [1.02, 1.05, 1.1, 1.3]:
    try:
        r = mp.findroot(f, start)
        pr(f"comparison solve E1 = 6.1e-10 from start {start}: q = {mp.nstr(r, 12)}")
    except Exception as e:
        pr(f"comparison solve from {start}: no root ({type(e).__name__})")
open(__file__.replace('.py', '.out.txt'), 'w').write('\n'.join(out) + '\n')
