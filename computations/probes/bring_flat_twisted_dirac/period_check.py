"""Bring's curve: Riemann matrix tau_B = tau0*M (Braden-Disney-Hogg 2208.13692 Thm 2.12).
Checks (i) S5 = W(A4) acts on Z^4+tau Z^4 (ii) S5-fixed points of J (iii) theta(L)=0 test
for the unique invariant even theta characteristic [0,0]. Precision: tau0 refined from j-conditions."""
import itertools, sys
import numpy as np
from mpmath import mp, mpf, mpc, kleinj, findroot, pi, exp
mp.dps = 30
M = np.array([[4,1,-1,1],[1,4,1,-1],[-1,1,4,1],[1,-1,1,4]])
Mp = np.rint(5*np.linalg.inv(M)).astype(int)
assert (M @ Mp == 5*np.eye(4, dtype=int)).all() and (Mp == Mp.T).all()
print("M' = 5 M^-1 =\n", Mp, " det", round(np.linalg.det(Mp)))
# roots of lattice (Z^4, M')
rng = range(-3, 4)
roots = [np.array(v) for v in itertools.product(rng, repeat=4) if (np.array(v) @ Mp @ np.array(v)) == 2]
print("number of norm-2 vectors:", len(roots))
refl = [np.eye(4, dtype=int) - np.outer(r, r) @ Mp for r in roots]
for R in refl:
    assert (R @ M == M @ np.rint(np.linalg.inv(R)).astype(int).T).all()   # R M = M R^{-T}
# tau0 from j-conditions (text of Thm 2.12 is garbled in extraction; use numeric tau0 and report both j's)
t0 = mpc(-0.5, 0.186676)
j = lambda t: 1728*kleinj(t)
print("j(tau0) =", mp.nstr(j(t0), 10), " j(5 tau0) =", mp.nstr(j(5*t0), 10), "(paper: -29^3*5/2^5 ?, -25/2 ?)")

# refine tau0 = -1/2 + i t:  j(tau0) = -29^3*5/2^5 (real on Re = -1/2); cross-check j(5 tau0) = -25/2
target = -mpf(29)**3*5/32
t = findroot(lambda s: (1728*kleinj(mpc(-0.5, s))).real - target, mpf('0.186676'))
tau0 = mpc(-0.5, t)
print("tau0 refined:", mp.nstr(tau0, 15), " j(5tau0) =", mp.nstr(j(5*tau0).real, 15), "vs -12.5")
tau = [[tau0*int(M[i][k]) for k in range(4)] for i in range(4)]

# group G = <reflections> (W(A4) = S5); generate by closure
def key(R): return tuple(R.flatten())
G = {key(np.eye(4, dtype=int)): np.eye(4, dtype=int)}
frontier = [np.eye(4, dtype=int)]
import os
SIGN = int(os.environ.get('SIGN','0'))   # 0: W(A4) as is (transposition = reflection); 1: twist by sgn (transposition = -reflection)
gens = [(-R if SIGN else R) for R in refl]
while frontier:
    new = []
    for g in frontier:
        for s in gens:
            h = s @ g
            if key(h) not in G: G[key(h)] = h; new.append(h)
    frontier = new
print("order of reflection group:", len(G))
assert len(G) == 120

# (a) invariant theta characteristics: action on (eps,delta) is linear (B=C=0): eps -> R eps, delta -> R^-T delta mod 2
F2 = list(itertools.product([0,1], repeat=4))
def inv_vecs(act):
    return [v for v in F2 if all(((act(R) @ np.array(v)) % 2 == np.array(v)).all() for R in G.values())]
Rinv_T = lambda R: np.rint(np.linalg.inv(R)).astype(int).T
print("S5-fixed eps in F2^4:", inv_vecs(lambda R: R), "  fixed delta:", inv_vecs(Rinv_T))

# (b) S5-fixed points of J = C^4/(Z^4 + tau Z^4); p = a + tau b ; need (R-1)a in Z^4, (R^-T - 1)b in Z^4
N = 30
def fixed(act):
    out = []
    for v in itertools.product(range(N), repeat=4):
        x = np.array(v)   # x/N
        if all(((act(R) - np.eye(4, dtype=int)) @ x % N == 0).all() for R in gens_all):
            out.append(tuple(F(int(c), N) for c in v))
    return out
from fractions import Fraction as F
gens_all = gens
fa = fixed(lambda R: R); fb = fixed(Rinv_T)
print("fixed a (mod Z^4):", len(fa), " fixed b:", len(fb))

# (c) Riemann theta
import numpy as np
mp.dps = 20
rngn = range(-7, 8)
ns = np.array(list(itertools.product(rngn, repeat=4)))
tauN = np.array([[complex(tau[i][k]) for k in range(4)] for i in range(4)])
quad = np.einsum('ni,ij,nj->n', ns, tauN, ns)
def theta(z):
    return np.sum(np.exp(1j*np.pi*quad + 2j*np.pi*(ns @ z)))
def theta_at(a, b):
    z = np.array([float(x) for x in a]) + tauN @ np.array([float(x) for x in b])
    return theta(z)
base = abs(theta(np.zeros(4)))
print("|theta(0)| =", base, "(nonzero => even char [0,0] has no vanishing theta-null, h0=0 at L=O)")
res = []
for a in fa:
    for b in fb:
        res.append(((a, b), abs(theta_at(a, b))))
res.sort(key=lambda x: x[1])
for (a, b), v in res[:8]:
    print("  a=", [str(x) for x in a], "b=", [str(x) for x in b], "|theta| =", f"{v:.3e}")
print("min |theta| over", len(res), "fixed points:", f"{res[0][1]:.3e}", " zero-test threshold 1e-8")

# (d) multiplicity of vanishing (Riemann singularity theorem: h0(theta (x) L) = mult_L Theta): gradient / Hessian at zeros
def grad_hess(z):
    e = np.exp(1j*np.pi*quad + 2j*np.pi*(ns @ z))
    g = (2j*np.pi) * (ns * e[:, None]).sum(axis=0)
    H = (2j*np.pi)**2 * np.einsum('n,ni,nj->ij', e, ns, ns)
    return g, H
print("\nmultiplicity test at fixed points with |theta| < 1e-8:")
for (a, b), v in res:
    if v < 1e-8:
        z = np.array([float(x) for x in a]) + tauN @ np.array([float(x) for x in b])
        g, H = grad_hess(z)
        print(" a=", [str(x) for x in a], "|grad| =", f"{np.linalg.norm(g):.4e}", " (|grad|>>1e-8 => multiplicity 1 => h0 = 1)")
# invariance sanity: |theta| is constant on S5-orbits of z (spot-check on the non-fixed point 1/5 class and a random z)
rngz = np.random.default_rng(1); z0 = rngz.normal(size=4)*0.3
Rs = list(G.values())[:6]
vals = [abs(theta(R @ z0)) for R in Rs]
print("theta(R z) vs theta(z) for 6 group elements: not required equal (theta not S5-invariant function); skipped as test")

print("\nHessian / third-order test (leading nonvanishing order = multiplicity = h0):")
def tensor(z, order):
    e = np.exp(1j*np.pi*quad + 2j*np.pi*(ns @ z))
    T = (2j*np.pi)**order * np.einsum('n,' + ','.join(['ni'[0]+'abc'[k] for k in range(order)]).replace('n'+'a','na') , e, *[ns]*order) if False else None
    return T
for (a, b), v in res:
    if v < 1e-8:
        z = np.array([float(x) for x in a]) + tauN @ np.array([float(x) for x in b])
        g, H = grad_hess(z)
        ev = np.linalg.svd(H, compute_uv=False)
        print(" a=", [str(x) for x in a], "Hessian singular values:", [f"{s:.3e}" for s in ev], " rank(1e-8) =", int((ev > 1e-8).sum()))
        e = np.exp(1j*np.pi*quad + 2j*np.pi*(ns @ z))
        T3 = (2j*np.pi)**3 * np.einsum('n,ni,nj,nk->ijk', e, ns, ns, ns)
        print("   |third derivative tensor| =", f"{np.linalg.norm(T3):.4e}")

# (e) A5 = even subgroup (det +1), same under either sign convention
if SIGN == 0:
    ev = [R for R in G.values() if round(np.linalg.det(R)) == 1]
    print("\n|A5| =", len(ev))
    gens_all = ev
    fa5 = fixed(lambda R: R); fb5 = fixed(Rinv_T)
    print("A5-fixed a:", len(fa5), "fixed b:", len(fb5))
    for a in fa5:
        for b in fb5:
            print("  a=", [str(x) for x in a], "b=", [str(x) for x in b], "|theta| =", f"{abs(theta_at(a, b)):.3e}")
