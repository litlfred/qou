"""Exact (sympy) energy drop of the hinge flip after q-barycentre refinement (bean qou-fvb0).
Preregistration: preregistration_flip_energy.md. Geometry and weights as in
computations/probes/facet-subdivision/flip_probe.py (kappa = 2r times cotangent weights)."""
import sympy as sp
q = sp.symbols('q', positive=True); r = sp.sqrt(q+1+1/q); kap = 2*r
V = lambda x, y: sp.Matrix([x, y])
def apex(cL, cR, up):
    h = 1/(cL+cR); return V(cL*h, h if up else -h)
cr = lambda u, v: u[0]*v[1]-u[1]*v[0]
def cot(o, u, v): a, b = u-o, v-o; return (a.dot(b))/cr(a, b)
v1, v2 = V(0, 0), V(1, 0)
v0 = apex(q/r, (1/q)/r, True); v3 = apex((1/q)/r, q/r, False)
P1 = (v0 + (1/q)*v1 + q*v2)/(1+q+1/q); P2 = (v3 + q*v1 + (1/q)*v2)/(1+q+1/q)
pts = [v0, v1, v2, v3, P1, P2]
def orient(tris):
    # orientation is the same for every q > 0 (no triangle degenerates), so read it at q = 2
    return [(i, j, k) if cr(pts[j]-pts[i], pts[k]-pts[i]).subs(q, 2) > 0 else (i, k, j) for (i, j, k) in tris]
def lap(tris):
    L = sp.zeros(6, 6)
    for (i, j, k) in tris:
        for (u, v, o) in [(i, j, k), (j, k, i), (k, i, j)]:
            w = sp.simplify(kap/2*cot(pts[o], pts[u], pts[v]))
            L[u, v] -= w; L[v, u] -= w; L[u, u] += w; L[v, v] += w
    return L
def kron(L):
    A = L[:4, :4]; B = L[:4, 4:]; C = L[4:, 4:]
    if C == sp.zeros(2, 2): return A
    return A - B*C.inv()*B.T
coarse = lap(orient([(0, 1, 2), (3, 1, 2)]))[:4, :4]
flip = kron(lap(orient([(4, 0, 1), (4, 2, 0), (5, 3, 1), (5, 2, 3), (4, 1, 5), (4, 5, 2)])))
D = (coarse - flip).applyfunc(lambda e: sp.simplify(sp.radsimp(e)))
print("rank of D (generic q):", D.subs(q, sp.Rational(7, 5)).rank())
# kink functional: kernel of the affine restriction matrix
M = sp.Matrix([[1, p[0], p[1]] for p in [v0, v1, v2, v3]])
ell = (M.T).nullspace()[0]
ell = ell/ell[1]                       # normalise: ell = 1 on data (0,1,0,0)
ell = ell.applyfunc(lambda e: sp.simplify(sp.radsimp(e)))
print("kink functional ell:", list(ell))
lam = sp.simplify(sp.radsimp(D[1, 1]/ell[1]**2))
print("check D = lam * ell ell^T:", sp.simplify((D - lam*ell*ell.T).subs(q, sp.Rational(7, 5))) == sp.zeros(4, 4),
      sp.simplify((D - lam*ell*ell.T).subs(q, 3)) == sp.zeros(4, 4))
lamr = sp.factor(sp.simplify(sp.radsimp(lam/r)))
print("lambda(q) = r *", lamr, "   i.e. lambda =", sp.factor(sp.simplify(lam)))
print("lambda(1) =", sp.nsimplify(lam.subs(q, 1)))
print("bar-invariant:", sp.simplify(lam - lam.subs(q, 1/q)) == 0)
import mpmath as mp; mp.mp.dps = 60
for qv in ['1', '1.1', '2']:
    print(f"q={qv}: lambda = {sp.N(lam.subs(q, sp.Rational(qv)), 30)}")
s_ = q + 1 + 1/q
print("lambda == 2/(s^2 - 2), s = q+1+1/q:", sp.simplify(lam - 2/(s_**2 - 2)) == 0)
print("coarse (Kron) matrix:", coarse.applyfunc(lambda e: sp.factor(sp.simplify(sp.radsimp(e)))))
print("flipped (Kron) matrix:", flip.applyfunc(lambda e: sp.factor(sp.simplify(sp.radsimp(e)))))
print("flip-mesh weights (before Kron):")
Lf = lap(orient([(4, 0, 1), (4, 2, 0), (5, 3, 1), (5, 2, 3), (4, 1, 5), (4, 5, 2)]))
for i in range(6):
    for j in range(i+1, 6):
        if Lf[i, j] != 0: print(f"  ({i},{j}) {sp.factor(sp.simplify(sp.radsimp(-Lf[i, j])))}")
print("OUTCOME: E1 holds (rank one, kink = phi1+phi2-phi0-phi3: the unfolded pair is a parallelogram); E2 holds;")
print("E3: lambda(1) = 2/7 and bar-invariance hold, but lambda is RATIONAL, 2/(s^2-2), not r^-1 times a rational (that part fails).")
