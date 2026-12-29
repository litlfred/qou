"""N12 / O1 round 2, probe C: are the 24 C5-eigenforms ALL the (1,2,3) canonical divisors of Bring's curve?

DISCLOSURE (not a clean preregistration): exploratory runs of the same system in scratch
(msolve mod 65521, two charts, and over Q for chart 1) were made BEFORE this docstring was written;
they returned 174 distinct solutions for system 'all' and 150 for system '33'.  The claims below
are therefore post-hoc; this script re-derives every number from scratch and adds the exclusion
checks, the factorisation, the exact eigen-pair check and the numerical classification, which were
not run before this text.
Question.  A hyperplane section (= canonical divisor) with zero profile {1,2,3} is P + 2Q + 3R with
P, Q, R distinct.  Equivalently: the osculating plane l_R at R (contact >= 3) is tangent at a point
Q != R with contact exactly 2 there (residual = one point P; P = R would be contact 4 at R and
profile {2,4}, excluded by probe B; P = Q gives profile {3,3}).
Method (bring_tangency_system.py): ordered pairs (R,Q), R != Q, with l_R tangent at Q are the
solutions of system 'all'; the pairs with l_R = l_Q (profile {3,3}) are the solutions of system '33'.
msolve over Q gives a rational parametrisation: the number of distinct solutions is the degree of
the square-free eliminant.  Then:
 C1. #all, #33 over Q in chart 1; #all mod p in chart 2 (independent Z, h, g).
 C2. Exclusion loci of chart 1 (h.R = 0, h.Q = 0, Z.R = 0, Z.Q = 0, g.(R-Q) = 0) carry no solution:
     each added to the chart-2 system gives the empty set; and vice versa.
 C3. The 24 C5-eigenform pairs (R = order-3 point, Q = order-2 point, both in Q(zeta5)) satisfy the
     system exactly (sympy mod Phi5), avoid every exclusion locus of chart 1, and are distinct.
 C4. Numerical classification of the 174 roots (acb, 400 bits): which are eigenforms, which {3,3}.
Expected (from the exploratory run): #all = 174 = 24 + 150 = #eigen + #33, so the {1,2,3} canonical
divisors are exactly the 24 C5-eigendifferentials, and there are 75 planes of profile {3,3}.
Pass = C1..C4 consistent with that.
Run log: the first run of this script used p = 65521 for chart 2 and stopped because msolve reported a
positive-dimensional ideal for the chart-2 '33' system; the same file over p = 1073741827 has 150
solutions (an unlucky small prime: adding equations to a zero-dimensional ideal cannot raise its
dimension).  The script now uses p = 1073741827.  Exactness caveat: msolve over Q is a multimodular computation
whose correctness is guaranteed only with high probability (probabilistic termination); C1/C2
mod-p agreements are independent checks, not proofs.
"""
import sympy as sp, json, subprocess, sys, os, itertools, pickle, time
import flint
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from bring_tangency_system import system, write, osc, tang, G2, G3, a, b
from msolve_parse import load
W = sys.argv[1] if len(sys.argv) > 1 else '/tmp/n12_probeC'
os.makedirs(W, exist_ok=True)
CH1 = ([3, -7, 11, 5], [2, 5, -3, 7], [1, 4, -9, 2])
CH2 = ([-4, 9, 2, 13], [7, -1, 3, 4], [5, -2, 1, -6])
P = 1073741827   # 65521 gave a spurious 'positive dimension' for the chart-2 '33' system (first run of this script); 1073741827 and char 0 do not
def run(name, eqs, p, par=True):
    fn = f'{W}/{name}.ms'
    old = open(fn).read() if os.path.exists(fn) else None
    write(fn, eqs, p)
    t0 = time.time()
    if not (old is not None and old == open(fn).read() and os.path.exists(f'{W}/{name}.out')):  # reuse identical run
      subprocess.run(['msolve', '-t', '4'] + (['-P', '1'] if (par and p == 0) else []) + ['-f', fn, '-o', f'{W}/{name}.out'], check=True)
    s = open(f'{W}/{name}.out').read()
    if s.strip().startswith('[-1]'):
        return {'empty': True, 'ms': int(round((time.time() - t0) * 1000))}
    if s.strip().startswith('[1,'):
        raise RuntimeError(f'{name}: msolve reports positive dimension')
    d = load(f'{W}/{name}.out')
    body = d[1][5][1]
    return {'empty': False, 'ideal_degree_with_mult': d[1][2], 'distinct': body[0][0], 'ms': int(round((time.time() - t0) * 1000)),
            'names': d[1][3], 'body': body}
res = {}
r_all = run('ch1_all_Q', system(*CH1, 'all'), 0)
r_33 = run('ch1_33_Q', system(*CH1, '33'), 0)
r_all2 = run('ch2_all_p', system(*CH2, 'all'), P)
r_33_2 = run('ch2_33_p', system(*CH2, '33'), P)
for k, r in [('ch1_all_Q', r_all), ('ch1_33_Q', r_33), ('ch2_all_modp', r_all2), ('ch2_33_modp', r_33_2)]:
    res['C1_' + k] = {x: r[x] for x in ('ideal_degree_with_mult', 'distinct', 'ms')}
# factorisation of the eliminants over Q
def facdeg(r):
    E = flint.fmpz_poly(r['body'][0][1]); f = E.factor()[1]
    return {'squarefree': E.gcd(E.derivative()).degree() == 0, 'factor_degrees': sorted(g.degree() for g, e in f)}
res['C1_ch1_all_Q_factors'] = facdeg(r_all); res['C1_ch1_33_Q_factors'] = facdeg(r_33)
# C2 exclusion loci
def loci(ch):
    Z, h, g = ch
    dot = lambda v, u: sum(v[i]*u[i] for i in range(4))
    return {'h.R': dot(h, a), 'h.Q': dot(h, b), 'Z.R': dot(Z, a), 'Z.Q': dot(Z, b),
            'g.(R-Q)': sp.expand(dot(g, a)*dot(h, b) - dot(g, b)*dot(h, a))}
res['C2'] = {}
for (lab, chA, chB) in [('ch1_loci_in_ch2', CH1, CH2), ('ch2_loci_in_ch1', CH2, CH1)]:
    for nm, L in loci(chA).items():
        for p in (P, 0):
            r = run(f'{lab}_{nm.replace(".", "").replace("(", "").replace(")", "").replace("-", "")}_{p}', system(*chB, 'all', extra=[L]), p, par=False)
            res['C2'][f'{lab}:{nm}:p={p}'] = r['empty']
res['C2_all_empty'] = all(res['C2'].values())
# C3 exact eigen pairs: arithmetic in Q(zeta5) = Q[z]/Phi5 with flint, the sympy system lambdified
class K:
    PHI = flint.fmpq_poly([1, 1, 1, 1, 1])
    def __init__(self, p): self.p = flint.fmpq_poly(p) % K.PHI if not isinstance(p, flint.fmpq_poly) else p % K.PHI
    def _c(self, o): return o if isinstance(o, K) else K(flint.fmpq_poly([o]))
    def __add__(self, o): return K(self.p + self._c(o).p)
    __radd__ = __add__
    def __sub__(self, o): return K(self.p - self._c(o).p)
    def __rsub__(self, o): return K(self._c(o).p - self.p)
    def __mul__(self, o): return K(self.p * self._c(o).p)
    __rmul__ = __mul__
    def __neg__(self): return K(-self.p)
    def __pow__(self, n):
        r = K(flint.fmpq_poly([1]))
        for _ in range(n): r = r * self
        return r
    def iszero(self): return self.p.is_zero()
    def key(self): return str(self.p)
ZETA = K(flint.fmpq_poly([0, 1]))
Z1, h1, g1 = CH1
OSC_A = sp.lambdify(list(a), osc(list(a), Z1), 'math'); TANG_B = sp.lambdify(list(b), tang(list(b), Z1), 'math')
def to_u(x): return [sum((ZETA**((-bb*k) % 5))*x[k] for k in range(5)) for bb in range(1, 5)]
def g2(u): return u[0]*u[3] + u[1]*u[2]
def g3(u): return u[0]**2*u[2] + u[0]*u[1]**2 + u[1]*u[3]**2 + u[2]**2*u[3]
dot = lambda v, u: sum(v[i]*u[i] for i in range(4))
pairs = []; ok = True; nonexcl = True
for gp in itertools.permutations(range(5)):
    for j in range(1, 5):
        def pt(aa):
            x = [K(flint.fmpq_poly([0]))]*5
            for k in range(5): x[gp[k]] = ZETA**((aa*k) % 5)
            return x
        R = to_u(pt((4*j) % 5)); Q = to_u(pt((2*j) % 5))
        prop = lambda X, Y: all((X[i]*Y[k] - X[k]*Y[i]).iszero() for i in range(4) for k in range(i + 1, 4))
        if any(prop(R, R2) and prop(Q, Q2) for R2, Q2 in pairs): continue
        pairs.append((R, Q))
        LR = OSC_A(*R); TQ = TANG_B(*Q)
        vals = [g2(R), g3(R), g2(Q), g3(Q), dot(LR, Q), dot(LR, TQ)]
        ok &= all(v.iszero() for v in vals)
        ex = [dot(h1, R), dot(h1, Q), dot(Z1, R), dot(Z1, Q), dot(g1, R)*dot(h1, Q) - dot(g1, Q)*dot(h1, R)]
        nonexcl &= all(not v.iszero() for v in ex)
res['C3_number_of_distinct_eigen_pairs'] = len(pairs)
res['C3_eigen_pairs_solve_system_exactly'] = ok
res['C3_eigen_pairs_avoid_chart1_exclusions'] = nonexcl
# C4 numerical classification of the chart-1 roots
import numpy as np
flint.ctx.prec = 400
E = flint.fmpz_poly(r_all['body'][0][1]); D = r_all['body'][1][1]
names = r_all['names']; params = r_all['body'][2]
zz = np.exp(2j*np.pi/5); M = np.array([[zz**(bb*k) for bb in range(1, 5)] for k in range(5)])
def g2n(u): return np.array([u[3], u[2], u[1], u[0]])
def g3n(u):
    u1, u2, u3, u4 = u; return np.array([2*u1*u3 + u2**2, 2*u1*u2 + u4**2, u1**2 + 2*u3*u4, 2*u2*u4 + u3**2])
H2n = np.array([[0, 0, 0, 1], [0, 0, 1, 0], [0, 1, 0, 0], [1, 0, 0, 0]], float)
def H3n(u):
    u1, u2, u3, u4 = u
    return np.array([[2*u3, 2*u2, 2*u1, 0], [2*u2, 2*u1, 0, 2*u4], [2*u1, 0, 2*u4, 2*u3], [0, 2*u4, 2*u3, 2*u2]])
def oscn(u):
    A = np.array([g2n(u), g3n(u)]); K = np.linalg.svd(A)[2][2:].conj()
    T = max((v - (np.vdot(u, v)/np.vdot(u, u))*u for v in K), key=np.linalg.norm)
    return (T@H3n(u)@T)*g2n(u) - (T@H2n@T)*g3n(u)
def xd(l):
    v = l@M.conj().T/5; v = v - v.mean(); return v/np.linalg.norm(v)
eig = []
for gp in itertools.permutations(range(5)):
    for j in range(1, 5):
        w = np.zeros(5, complex)
        for k in range(5): w[gp[k]] = zz**(-j*k)
        w = w - w.mean(); eig.append(w/np.linalg.norm(w))
neig = n33 = 0; planes33 = []
for r, m in E.complex_roots():
    dv = flint.acb_poly(D)(r)
    val = {nm: complex(-flint.acb_poly(p[1])(r)/(c*dv)) for nm, (p, c) in zip(names[:-1], params)}
    A_ = np.array([val[f'a{i}'] for i in range(1, 5)]); B_ = np.array([val[f'b{i}'] for i in range(1, 5)])
    la, lb = oscn(A_), oscn(B_)
    par_ = abs(abs(np.vdot(la, lb))/np.linalg.norm(la)/np.linalg.norm(lb) - 1) < 1e-8
    v = xd(la); e = min(abs(abs(np.vdot(w, v)) - 1) for w in eig) < 1e-8
    neig += e; n33 += par_
    if par_: planes33.append(v)
res['C4_roots'] = r_all['distinct']; res['C4_eigen'] = int(neig); res['C4_33'] = int(n33)
# S5-orbits of the {3,3} planes
uniq = []
for v in planes33:
    if all(abs(abs(np.vdot(w, v)) - 1) > 1e-8 for w in uniq): uniq.append(v)
def perm(v, gp):
    w = np.zeros(5, complex)
    for k in range(5): w[gp[k]] = v[k]
    return w
orbits = []; seen = [False]*len(uniq)
for i, v in enumerate(uniq):
    if seen[i]: continue
    orb = set()
    for gp in itertools.permutations(range(5)):
        w = perm(v, gp)
        for k, u2 in enumerate(uniq):
            if abs(abs(np.vdot(u2, w)) - 1) < 1e-8: orb.add(k)
    for k in orb: seen[k] = True
    orbits.append(len(orb))
res['C4_33_planes'] = len(uniq); res['C4_33_S5_orbit_sizes'] = sorted(orbits)
res['pass'] = (r_all['distinct'] == 174 and r_33['distinct'] == 150 and r_all2['distinct'] == 174 and r_33_2['distinct'] == 150
               and res['C2_all_empty'] and len(pairs) == 24 and ok and nonexcl and neig == 24 and n33 == 150)
res['conclusion'] = ('the {1,2,3} canonical divisors of Bring are exactly the 24 C5-eigendifferentials; '
                     'there are 75 canonical divisors of profile {3,3}') if res['pass'] else 'see fields'
res.update({"q0Anchor": "independent", "q0AnchorReason": 'algebraic geometry of the Bring curve (canonical divisors, msolve); no q_0 is read'})
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (q0-anchor refill ratchet)
res = q0_stamped(res, 'independent', 'exact algebra on the Bring curve (sympy/flint/msolve); reads no q0')
json.dump(res, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'bring-123-completeness.witness.json'), 'w'), indent=1, default=str)
print(json.dumps(res, indent=1, default=str))
