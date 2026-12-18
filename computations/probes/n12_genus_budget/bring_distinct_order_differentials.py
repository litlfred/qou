"""N12 / O1 genus-budget probe 3: holomorphic differentials on Bring's curve whose zeros
have pairwise DISTINCT orders.

PREREGISTRATION (written before the first run, 2026-12-18).
A holomorphic differential on the genus-4 curve has zero orders summing to deg K = 6.
Partitions of 6 into distinct parts: (6), (5,1), (4,2), (3,2,1).  Probe 2 found that the
largest vanishing order of any differential at any point of Bring's curve is 4 (Weierstrass
points, sequence 0,1,2,4; 60 of them, the C2-fixed orbit), so (6) and (5,1) cannot occur.
Questions:
 (a) is the stratum (4,2) realised, i.e. is the hyperosculating plane at a Weierstrass point
     tangent to the curve elsewhere?  Prediction: NO (expected generic behaviour).
 (b) is the stratum (3,2,1) realised: an osculating plane at R (contact 3) tangent at Q != R?
     Prediction: YES, at finitely many R (dimension count: 1 condition on a 1-dim family).
Pass/fail is the reported outcome; nothing is tuned.  If (a) is NO and (b) is YES, then on
Bring's curve "a differential whose zeros have distinct orders" forces orders exactly
{1,2,3} with no maximisation premise.
Method: canonical model sum x = sum x^2 = sum x^3 = 0 in P^4 (differentials = linear forms
on sum x = 0).  Section multiplicities from the degree-6 resultant of the plane section (mpmath 60
digits, roots clustered at 1e-6).  [Run 1 used Newton-cluster section counting, which
mis-merged multiple roots; replaced before any result was used.]
Weierstrass points are (1,1,b,c,d) and permutations, {b,c,d} the roots of
t^3 + 2t^2 + 3t + 4 (power sums p1=p2=p3=-2).  No measured value enters.
"""
import numpy as np, mpmath as mp, json, itertools, random
random.seed(20261218)
mp.mp.dps = 60
rng = np.random.default_rng(20261218)

def Fv(x): return np.array([x.sum(), (x**2).sum(), (x**3).sum()])
def Jm(x): return np.array([np.ones(5), 2*x, 3*x**2])
GA = rng.normal(size=5) + 1j*rng.normal(size=5)   # gauge vectors
GB = rng.normal(size=5) + 1j*rng.normal(size=5)

def jet(P, order=3, lib=np):
    """c_0..c_order of a local parametrisation (gauge GA.c_n=0, GB.c_1=1, GB.c_n=0)."""
    c = [P]
    for n in range(1, order + 1):
        r2 = sum(np.dot(c[i], c[n-i]) for i in range(1, n))
        r3 = 0
        for i in range(n+1):
            for j in range(n+1-i):
                l = n-i-j
                if max(i, j, l) == n: continue
                r3 = r3 + np.sum(c[i]*c[j]*c[l])
        M = np.vstack([Jm(P), GA, GB]); v = np.array([0, -r2, -r3, 0, 1.0 if n == 1 else 0.0])
        c.append(np.linalg.solve(M, v))
    return c

def cof_null(rows):
    """null vector of a 4x5 matrix by signed 4x4 minors (polynomial, smooth)."""
    A = np.array(rows)
    return np.array([(-1)**k*np.linalg.det(np.delete(A, k, axis=1)) for k in range(5)])

ONES = np.ones(5)
def osc_plane(R):
    c = jet(R, 2)
    return cof_null([c[0], c[1], c[2], ONES])

def system(z, ca, cb):
    R, Q = z[:5], z[5:]
    c = jet(R, 2); cq = jet(Q, 1)
    d1 = np.linalg.det(np.array([c[0], c[1], c[2], ONES, cq[0]]))
    d2 = np.linalg.det(np.array([c[0], c[1], c[2], ONES, cq[1]]))
    return np.concatenate([Fv(R), [ca@R-1], Fv(Q), [cb@Q-1], [d1, d2]])

def newton(z, ca, cb, it=60):
    for _ in range(it):
        f = system(z, ca, cb)
        if np.linalg.norm(f) < 1e-13: return z, True
        Jn = np.zeros((10, 10), complex); h = 1e-7
        for k in range(10):
            dz = np.zeros(10, complex); dz[k] = h
            Jn[:, k] = (system(z+dz, ca, cb) - f)/h
        try: step = np.linalg.lstsq(Jn, -f, rcond=None)[0]
        except np.linalg.LinAlgError: return z, False
        if np.linalg.norm(step) > 10: step *= 10/np.linalg.norm(step)
        z = z + step
    return z, np.linalg.norm(system(z, ca, cb)) < 1e-10

def random_point():
    ca = rng.normal(size=5) + 1j*rng.normal(size=5)
    cc = rng.normal(size=5) + 1j*rng.normal(size=5)
    x = rng.normal(size=5) + 1j*rng.normal(size=5)
    for _ in range(80):
        f = np.concatenate([Fv(x), [ca@x-1, cc@x]])
        J = np.vstack([Jm(x), ca, cc])
        x = x - np.linalg.solve(J, f)
    return x/ x[np.argmax(abs(x))]

def normal(x):  # projective normal form
    k = np.argmax(abs(x)); return x/x[k]


# ---- mpmath (60-digit) versions used for every reported multiplicity
def jet_mp(P, order=2):
    P = [mp.mpc(z) for z in P]
    ga = [mp.mpc(complex(z)) for z in GA]; gb = [mp.mpc(complex(z)) for z in GB]
    c = [P]
    for n in range(1, order + 1):
        r2 = sum(sum(c[i][k]*c[n-i][k] for k in range(5)) for i in range(1, n)) if n > 1 else 0
        r3 = 0
        for i in range(n+1):
            for j in range(n+1-i):
                l = n-i-j
                if max(i, j, l) == n: continue
                r3 += sum(c[i][k]*c[j][k]*c[l][k] for k in range(5))
        M = mp.matrix([[1]*5, [2*z for z in P], [3*z**2 for z in P], ga, gb])
        v = mp.matrix([0, -r2, -r3, 0, 1 if n == 1 else 0])
        sol = mp.lu_solve(M, v)
        c.append([sol[k] for k in range(5)])
    return c

def cof_null_mp(rows):
    return [(-1)**k*mp.det(mp.matrix([[r[j] for j in range(5) if j != k] for r in rows])) for k in range(5)]

def system_mp(z, ca, cb):
    R, Q = z[:5], z[5:]
    c = jet_mp(R, 2); cq = jet_mp(Q, 1)
    d1 = mp.det(mp.matrix([c[0], c[1], c[2], [1]*5, cq[0]]))
    d2 = mp.det(mp.matrix([c[0], c[1], c[2], [1]*5, cq[1]]))
    f = lambda x: [sum(x), sum(t**2 for t in x), sum(t**3 for t in x)]
    return f(R) + [sum(ca[k]*R[k] for k in range(5)) - 1] + f(Q) + [sum(cb[k]*Q[k] for k in range(5)) - 1, d1, d2]

def refine_mp(R, Q, it=12):
    ca = [mp.mpc(complex(z)) for z in np.conj(R)/np.vdot(R, R)]
    cb = [mp.mpc(complex(z)) for z in np.conj(Q)/np.vdot(Q, Q)]
    R = R/(np.conj(R)@R/np.vdot(R, R)); Q = Q/(np.conj(Q)@Q/np.vdot(Q, Q))
    z = [mp.mpc(complex(x)) for x in np.concatenate([R, Q])]
    for _ in range(it):
        f = system_mp(z, ca, cb)
        if max(abs(x) for x in f) < mp.mpf(10)**(-50): break
        J = mp.matrix(10, 10); h = mp.mpf(10)**(-30)
        for k in range(10):
            zz = list(z); zz[k] += h
            fk = system_mp(zz, ca, cb)
            for r in range(10): J[r, k] = (fk[r] - f[r])/h
        dz = mp.lu_solve(J, -mp.matrix(f))
        z = [z[k] + dz[k] for k in range(10)]
    return z[:5], z[5:], max(abs(x) for x in system_mp(z, ca, cb))

def normal_mp(x):
    k = max(range(5), key=lambda i: abs(x[i])); return [z/x[k] for z in x]

# ---- the plane section as a degree-6 divisor: resultant + root clustering (mpmath)
def plane_section(l, dps=60):
    """Return [(point, multiplicity)] for {l = 0} . C (degree 6), multiplicities from clusters."""
    with mp.workdps(dps):
                # basis of the null space of L (3 vectors) via mpmath QR on a random completion
        import numpy as _np
        B = _np.linalg.svd(_np.vstack([_np.array([complex(z) for z in l]), ONES]))[2][2:].conj()
        B = [[mp.mpc(complex(B[i, k])) for k in range(5)] for i in range(3)]
        # Gram-Schmidt refine so that L.B = 0 to working precision
        for i in range(3):
            for row in (list(l), [1]*5):
                r = [mp.mpc(z) for z in row]; r = [mp.conj(z) for z in r]; nr = sum(abs(z)**2 for z in r)
                pr = sum(mp.conj(r[k])*B[i][k] for k in range(5))/nr
                B[i] = [B[i][k] - pr*r[k] for k in range(5)]
        T = [[mp.mpc(random.gauss(0, 1), random.gauss(0, 1)) for _ in range(3)] for _ in range(3)]
        E = [[sum(T[i][j]*B[j][k] for j in range(3)) for k in range(5)] for i in range(3)]
        def pt(s, t): return [E[0][k] + s*E[1][k] + t*E[2][k] for k in range(5)]
        def coeffs_in_t(s):
            # q(t) = sum x^2 (deg 2), c(t) = sum x^3 (deg 3) with x = a + t b, a = E0 + s E1, b = E2
            a = [E[0][k] + s*E[1][k] for k in range(5)]; b = E[2]
            q = [sum(a[k]**2 for k in range(5)), 2*sum(a[k]*b[k] for k in range(5)), sum(b[k]**2 for k in range(5))]
            c = [sum(a[k]**3 for k in range(5)), 3*sum(a[k]**2*b[k] for k in range(5)),
                 3*sum(a[k]*b[k]**2 for k in range(5)), sum(b[k]**3 for k in range(5))]
            return q, c
        def res(s):
            q, c = coeffs_in_t(s)
            q2, q1, q0 = q[2], q[1], q[0]; c3, c2, c1, c0 = c[3], c[2], c[1], c[0]
            S = mp.matrix([[q2, q1, q0, 0, 0], [0, q2, q1, q0, 0], [0, 0, q2, q1, q0],
                           [c3, c2, c1, c0, 0], [0, c3, c2, c1, c0]])
            return mp.det(S)
        xs = [mp.mpc(mp.cos(2*mp.pi*j/9), mp.sin(2*mp.pi*j/9)) for j in range(9)]
        ys = [res(x) for x in xs]
        # interpolate degree <= 8 polynomial via DFT on the 9th roots of unity
        co = [sum(ys[j]*xs[j]**(-m) for j in range(9))/9 for m in range(9)]
        assert all(abs(co[m]) < mp.mpf(10)**(-dps//2)*max(abs(z) for z in co) for m in (7, 8)), "degree > 6"
        roots = mp.polyroots(list(reversed(co[:7])), maxsteps=400, extraprec=4*dps)
        clusters = []
        for r in roots:
            for cl in clusters:
                if abs(cl[0] - r) < mp.mpf(10)**(-6): cl.append(r); break
            else: clusters.append([r])
        out = []
        for cl in clusters:
            s = sum(cl)/len(cl)
            q, c = coeffs_in_t(s)
            disc = mp.sqrt(q[1]**2 - 4*q[2]*q[0])
            ts = [(-q[1] + disc)/(2*q[2]), (-q[1] - disc)/(2*q[2])]
            t = min(ts, key=lambda t: abs(c[3]*t**3 + c[2]*t**2 + c[1]*t + c[0]))
            p = pt(s, t)
            out.append((normal(np.array([complex(z) for z in p])), len(cl), float(max(abs(z - s) for z in cl))))
        return out

S5 = list(itertools.permutations(range(5)))
def orbit_key(P):
    best = None
    for s in S5:
        q = normal(P[list(s)])
        key = tuple(np.round(np.concatenate([q.real, q.imag]), 6))
        best = key if best is None or key < best else best
    return best

out = {}
# (a) stratum (4,2): hyperosculating planes at Weierstrass points
bcd = np.roots([1, 2, 3, 4])
W = np.array([1, 1, *bcd], complex)
assert np.linalg.norm(Fv(W)) < 1e-12
bcd_mp = mp.polyroots([1, 2, 3, 4], extraprec=200)
cW = jet_mp([1, 1] + list(bcd_mp), 2)
lW = cof_null_mp([cW[0], cW[1], cW[2], [1]*5])
secW = plane_section(lW)
out['W_point'] = [str(z) for z in W]
out['W_hyperosc_section_multiplicities'] = sorted(m for _, m, _ in secW)
out['stratum_42_realised'] = sorted(m for _, m, _ in secW) == [2, 4]

# (b) stratum (3,2,1)
sols = []
for trial in range(400):
    R = random_point(); Q = random_point()
    ca = np.conj(R)/np.vdot(R, R); cb = np.conj(Q)/np.vdot(Q, Q)
    z, ok = newton(np.concatenate([R, Q]), ca, cb)
    if not ok: continue
    R, Q = normal(z[:5]), normal(z[5:])
    if np.linalg.norm(R-Q) < 1e-5: continue
    if np.linalg.norm(Fv(R)) > 1e-9 or np.linalg.norm(Fv(Q)) > 1e-9: continue
    if any(np.linalg.norm(R-s[0]) < 1e-6 and np.linalg.norm(Q-s[1]) < 1e-6 for s in sols): continue
    sols.append((R, Q))
res = []
keys = {}
refined = []
for R, Q in sols:
    Rm, Qm, err = refine_mp(R, Q)
    if err > mp.mpf(10)**(-40): continue
    Rn, Qn = normal_mp(Rm), normal_mp(Qm)
    if max(abs(Rn[k]-Qn[k]) for k in range(5)) < 1e-8: continue
    if any(max(abs(Rn[k]-a[k]) for k in range(5)) < 1e-8 and max(abs(Qn[k]-b[k]) for k in range(5)) < 1e-8 for a, b in refined): continue
    refined.append((Rn, Qn))
for Rn, Qn in refined:
    R = np.array([complex(z) for z in Rn]); Q = np.array([complex(z) for z in Qn])
    cR = jet_mp(Rn, 2)
    l = cof_null_mp([cR[0], cR[1], cR[2], [1]*5])
    sec = plane_section(l)
    prof = sorted(m for _, m, _ in sec)
    k = orbit_key(R)
    keys.setdefault(k, []).append(prof)
    res.append(dict(R=[str(complex(np.round(z, 8))) for z in R], Q=[str(complex(np.round(z, 8))) for z in Q],
                    section_profile=prof))
out['n_RQ_solutions_found'] = len(res)
out['profiles_found'] = sorted({tuple(r['section_profile']) for r in res})
out['n_S5_orbits_of_R'] = len(keys)
out['stratum_321_realised'] = any(r['section_profile'] == [1, 2, 3] for r in res)
import collections
c5 = lambda P: all(abs(abs(z)/max(abs(w) for w in P) - 1) < 1e-6 and abs((z/max(P, key=abs))**5 - 1) < 1e-6 for z in P)  # all coords 5th roots of unity up to scale
out['profile_counts'] = {str(k): v for k, v in collections.Counter(tuple(r['section_profile']) for r in res).items()}
out['321_with_R_and_Q_C5_fixed'] = [bool(c5([complex(z) for z in r['R']]) and c5([complex(z) for z in r['Q']])) for r in res if r['section_profile'] == [1, 2, 3]]
out['solutions'] = [r for r in res if r['section_profile'] == [1, 2, 3]] + [r for r in res if r['section_profile'] != [1, 2, 3]][:5]
print(json.dumps(out, indent=1, default=str))
