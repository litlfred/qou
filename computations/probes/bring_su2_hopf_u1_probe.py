"""Bring's curve as a (3,3) curve on P^1 x P^1 = the quadric of the S5 standard
representation; A5 acts through SO(4) = (SU(2) x SU(2))/Z2 (quaternion left/right
multiplication).  Predictions were stated in the project thread before the first run; record:
docs/audits/2026-12-06-bring-su2-hidden-u1-search.md (§2 predictions).

Everything is mpmath (60 dps).  No empirical input.  Scope (a): checks, not a derivation
of any physical claim.
"""
import itertools
from mpmath import mp, mpf, mpc, matrix, polyroots, pi, sqrt, eig, arg, acos, fabs, nstr, lu_solve, svd_c, mpmathify

mp.dps = 60
I = mpc(0, 1)


# ---------- A. commutant of the binary icosahedral group on C^2 ----------
def quat_to_su2(a, b, c, d):
    return matrix([[mpc(a, b), mpc(c, d)], [mpc(-c, d), mpc(a, -b)]])


def key(M):
    sc = mpf(10) ** 15
    return tuple(int(mp.nint(M[i, j].real * sc)) if True else 0 for i in range(2) for j in range(2)) + tuple(
        int(mp.nint(M[i, j].imag * sc)) for i in range(2) for j in range(2))


def binary_icosahedral():
    phi = (1 + sqrt(5)) / 2
    s = quat_to_su2(mpf(1) / 2, mpf(1) / 2, mpf(1) / 2, mpf(1) / 2)
    t = quat_to_su2(phi / 2, 1 / (2 * phi), mpf(1) / 2, 0)
    gens = [s, t]
    elems = {key(matrix([[1, 0], [0, 1]])): matrix([[1, 0], [0, 1]])}
    frontier = list(elems.values())
    while frontier:
        assert len(elems) <= 120, "group closure exceeded 120"
        new = []
        for g in frontier:
            for h in gens:
                p = g * h
                k = key(p)
                if k not in elems:
                    elems[k] = p
                    new.append(p)
        frontier = new
    return gens, list(elems.values())


def commutant_dim(gens):
    rows = []
    for g in gens:
        # X g = g X  on 2x2 X: linear map on vec(X)
        for (i, j) in itertools.product(range(2), repeat=2):
            pass
        L = matrix(4, 4)
        for a in range(2):
            for b in range(2):
                col = 2 * a + b
                X = matrix(2, 2)
                X[a, b] = 1
                C = g * X - X * g
                for i in range(2):
                    for j in range(2):
                        L[2 * i + j, col] = C[i, j]
        rows.append(L)
    big = matrix(4 * len(rows), 4)
    for r, L in enumerate(rows):
        for i in range(4):
            for j in range(4):
                big[4 * r + i, j] = L[i, j]
    sv = svd_c(big, compute_uv=False)
    return sum(1 for x in sv if x < mpf(10) ** (-40)), [nstr(x, 5) for x in sv]


gens, grp = binary_icosahedral()
nul, sv = commutant_dim(gens)
print("A. |2I| =", len(grp), "; commutant dimension on C^2 =", nul, "(1 = scalars only);", "sing vals", sv)

# ---------- B. Bring curve in the S5 standard rep ----------
# orthonormal basis of {sum x = 0} in R^5
vecs = []
for k in range(4):
    v = [mpf(0)] * 5
    v[k] = mpf(1)
    v[4] = mpf(-1)
    for w in vecs:
        dot = sum(a * b for a, b in zip(v, w))
        v = [a - dot * b for a, b in zip(v, w)]
    n = sqrt(sum(a * a for a in v))
    vecs.append([a / n for a in v])
Bm = matrix(5, 4)
for k in range(4):
    for i in range(5):
        Bm[i, k] = vecs[k][i]

# y -> (u,v,w,z) ; u=y1+i y2, v=y1-i y2, w=y3+i y4, z=y3-i y4
T = matrix([[1, I, 0, 0], [1, -I, 0, 0], [0, 0, 1, I], [0, 0, 1, -I]])
Tinv = T ** -1


def F(s, t):
    # point s=(1,s), t=(1,t):  X_ij = s_i t_j, u=X00, v=X11, w=X01, z=-X10
    u, v, w, z = 1, s * t, t, -s
    y = [(u + v) / 2, (u - v) / (2 * I), (w + z) / 2, (w - z) / (2 * I)]
    x = [sum(Bm[i, k] * y[k] for k in range(4)) for i in range(5)]
    return sum(c ** 3 for c in x), sum(c * c for c in x)


# quadric identity check
print("B. quadric sum x^2 on the Segre parametrisation (should be 0):", nstr(F(mpf('0.7') + I / 3, mpf(-1.3) + I / 5)[1], 5))


def cubic_coeffs(s):
    ts = [mpf(0), mpf(1), mpf(-1), mpf(2)]
    V = matrix([[t ** j for j in range(4)] for t in ts])
    rhs = matrix([F(s, t)[0] for t in ts])
    c = lu_solve(V, rhs)
    return [c[j] for j in range(4)]


def disc(s):
    c0, c1, c2, c3 = cubic_coeffs(s)
    return c1 ** 2 * c2 ** 2 - 4 * c0 * c2 ** 3 - 4 * c1 ** 3 * c3 - 27 * c0 ** 2 * c3 ** 2 + 18 * c0 * c1 * c2 * c3


N = 17
pts = [mpf(k) / 3 + I * mpf(k % 5) / 7 for k in range(N)]
V = matrix([[p ** j for j in range(N)] for p in pts])
coef = lu_solve(V, matrix([disc(p) for p in pts]))
top = [nstr(abs(coef[j]), 3) for j in range(13, N)]
print("   discriminant degree <= 12? coefficients above 12:", top)
poly = [coef[j] for j in range(12, -1, -1)]
roots = polyroots(poly, maxsteps=500, extraprec=400)
print("   number of branch points:", len(roots))
mind = min(abs(a - b) for a, b in itertools.combinations(roots, 2))
print("   min separation (simple branching if > 0):", nstr(mind, 6))


def sph(s):
    r2 = abs(s) ** 2
    return [2 * s.real / (1 + r2), 2 * s.imag / (1 + r2), (r2 - 1) / (1 + r2)]


P = [sph(r) for r in roots]
dots = sorted(set(nstr(sum(a * b for a, b in zip(p, q)), 8) for p in P for q in P))
print("   pairwise dot products of the 12 branch points on S^2:", dots)
print("   icosahedron predicts: -1, -1/sqrt5=", nstr(-1 / sqrt(5), 8), ", +1/sqrt5=", nstr(1 / sqrt(5), 8), ", 1")

# ---------- C. SO(4) = SU(2)_L x SU(2)_R/Z2 : action of A5 elements ----------
def perm_matrix(p):
    M = matrix(5, 5)
    for i, j in enumerate(p):
        M[j, i] = 1
    return M


def det_sign(p):
    s = 1
    for i in range(5):
        for j in range(i + 1, 5):
            if p[i] > p[j]:
                s = -s
    return s


def factors(p):
    """For an even perm return (A,B) in SU(2) with action s->A s, t->B t."""
    Y = Bm.T * perm_matrix(p) * Bm
    M = T * Y * Tinv
    # order X = (X00,X11,X01,X10) with u=X00 v=X11 w=X01 z=-X10
    idx = {(0, 0): 0, (1, 1): 1, (0, 1): 2, (1, 0): 3}
    sg = {(0, 0): 1, (1, 1): 1, (0, 1): 1, (1, 0): -1}
    Mt = {}
    for a, ia in idx.items():
        for b, ib in idx.items():
            Mt[(a, b)] = M[ia, ib] * sg[a] * sg[b]
    # R[(i,k),(j,l)] = Mt[((i,j),(k,l))]
    best = max(itertools.product(range(2), repeat=4), key=lambda q: abs(Mt[((q[0], q[2]), (q[1], q[3]))]))
    i0, k0, j0, l0 = best
    A = matrix(2, 2)
    Bq = matrix(2, 2)
    for i in range(2):
        for k in range(2):
            A[i, k] = Mt[((i, j0), (k, l0))]
    for j in range(2):
        for l in range(2):
            Bq[j, l] = Mt[((i0, j), (k0, l))]
    # fix scalar: M = A (x) B  =>  Mt[((i0,j0),(k0,l0))] = A[i0,k0]*B[j0,l0]*c
    c = Mt[((i0, j0), (k0, l0))] / (A[i0, k0] * Bq[j0, l0])
    Bq = Bq * c
    # normalise det A = det B = 1 (scalars drop into a global +-1)
    dA = A[0, 0] * A[1, 1] - A[0, 1] * A[1, 0]
    dB = Bq[0, 0] * Bq[1, 1] - Bq[0, 1] * Bq[1, 0]
    A = A / sqrt(dA)
    Bq = Bq / sqrt(dB)
    return A, Bq


def angle_over_2pi(U):
    E, _ = eig(U)
    ph = abs(arg(E[0]))  # eigenvalue e^{i phi}; rotation angle 2 phi
    ang = (2 * ph) / (2 * pi)
    ang = min(ang, 1 - ang) if ang > 0.5 else ang
    return ang


tests = {
    "5-cycle (12345)": (1, 2, 3, 4, 0),
    "3-cycle (123)": (1, 2, 0, 3, 4),
    "(12)(34)": (1, 0, 3, 2, 4),
}
facs = {}
for name, p in tests.items():
    A, Bq = factors(p)
    facs[name] = (A, Bq)
    print("C.", name, "det sign", det_sign(p), "| rotation angle/2pi on s-sphere:", nstr(angle_over_2pi(A), 10),
          "| on t-sphere:", nstr(angle_over_2pi(Bq), 10))
for name, ex in [("1/5", mpf(1) / 5), ("2/5", mpf(2) / 5), ("1/3", mpf(1) / 3), ("1/2", mpf(1) / 2)]:
    pass
print("   (1/5 = 0.2, 2/5 = 0.4; 5-cycle should show 1/5 on one sphere and 2/5 on the other if Galois-twisted)")
print("   transposition (12): det sign", det_sign((1, 0, 2, 3, 4)), "=> swaps the two rulings (the two g^1_3)")

# ---------- D. Z3 on the fibre over its fixed points ----------
A, Bq = facs["3-cycle (123)"]
E, Ev = eig(A)
for n in range(2):
    a, b = Ev[0, n], Ev[1, n]
    sp = b / a
    c0, c1, c2, c3 = cubic_coeffs(sp)
    tr = polyroots([c3, c2, c1, c0], maxsteps=300, extraprec=300)

    def act(t):
        return (Bq[1, 0] + Bq[1, 1] * t) / (Bq[0, 0] + Bq[0, 1] * t)

    perm = []
    for t in tr:
        tt = act(t)
        j = min(range(3), key=lambda m: abs(tr[m] - tt))
        perm.append(j if abs(tr[j] - tt) < mpf(10) ** -30 else None)
    print("D. fixed point", n, "of the 3-cycle on the s-sphere: fibre has", 3, "points; Z3 permutes them as", perm,
          "(identity=[0,1,2])")
    # is this fixed point a branch point of the g^1_3?
    dmin = min(abs(sp - r) for r in roots)
    print("   distance to nearest branch point:", nstr(dmin, 5))

# ---------- E. Klein four-group V4 = {(12)(34),(13)(24),(14)(23)} in A5: three orthogonal axes ----------
def mobius(U, s):
    return (U[1, 0] + U[1, 1] * s) / (U[0, 0] + U[0, 1] * s)


def axes(U):
    _, Ev = eig(U)
    return [Ev[1, n] / Ev[0, n] for n in range(2)]


invs = [(1, 0, 3, 2, 4), (2, 3, 0, 1, 4), (3, 2, 1, 0, 4)]
for side, idx in (("s", 0), ("t", 1)):
    ax = []
    for p in invs:
        ax.append(axes(factors(p)[idx])[0])
    vecs3 = [sph(a) for a in ax]
    dd = [nstr(sum(x * y for x, y in zip(vecs3[i], vecs3[j])), 8) for i in range(3) for j in range(i + 1, 3)]
    print("E.", side + "-sphere: dot products of the 3 involution axes of V4:", dd, "(0 = mutually orthogonal)")
    A3 = factors((1, 2, 0, 3, 4))[idx]
    img = []
    for a in ax:
        b = mobius(A3, a)
        # axis is an antipodal pair; compare points up to antipode
        hit = None
        for k, p in enumerate(invs):
            pair = axes(factors(p)[idx])
            if min(abs(b - pair[0]), abs(b - pair[1])) < mpf(10) ** -30:
                hit = k
        img.append(hit)
    print("   the 3-cycle (123) sends axis 0,1,2 to axes", img, "(a cyclic shift = Z3 permuting the three axes)")
