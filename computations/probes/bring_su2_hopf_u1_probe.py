"""Bring's curve as a (3,3) curve on P^1 x P^1 = the quadric of the S5 standard
representation; A5 acts through SO(4) = (SU(2) x SU(2))/Z2 (quaternion left/right
multiplication).  Predictions were stated in the project thread before the first run; record:
docs/audits/2026-12-06-bring-su2-hidden-u1-search.md (§2 predictions).

Everything is mpmath (60 dps).  No empirical input.  Scope (a): checks, not a derivation
of any physical claim.
"""
import itertools
from mpmath import mp, mpf, mpc, matrix, polyroots, pi, sqrt, eig, arg, acos, fabs, nstr, lu_solve, svd_c, mpmathify

from qou_substrate.precision import set_compute_dps
set_compute_dps(60)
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


def factors(p, swap=False, want_residual=False):
    """For an even perm return (A,B) in SU(2) with action s->A s, t->B t.
    swap=True: factor M composed with the swap of the two spheres (odd perms)."""
    Y = Bm.T * perm_matrix(p) * Bm
    M = T * Y * Tinv
    # order X = (X00,X11,X01,X10) with u=X00 v=X11 w=X01 z=-X10
    idx = {(0, 0): 0, (1, 1): 1, (0, 1): 2, (1, 0): 3}
    sg = {(0, 0): 1, (1, 1): 1, (0, 1): 1, (1, 0): -1}
    Mt = {}
    for a, ia in idx.items():
        for b, ib in idx.items():
            bb = (b[1], b[0]) if swap else b
            Mt[(a, b)] = M[ia, idx[bb]] * sg[a] * sg[bb]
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
    if want_residual:
        res = max(abs(Mt[((i, j), (k, l))] - A[i, k] * Bq[j, l]) for i in range(2) for j in range(2) for k in range(2) for l in range(2))
        return A, Bq, res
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


# ---------- F. audit additions (2026-12-06, claim-table pass) ----------
print("F. residual |M - A(x)B| for the even elements:",
      [nstr(factors(p, want_residual=True)[2], 3) for p in tests.values()])
# NOTE: for the odd element the sign/ordering of the swap is only checked up to the residual below
_, _, r_odd = factors((1, 0, 2, 3, 4), swap=True, want_residual=True)
print("   odd element (12) factors as (A(x)B) o swap with residual", nstr(r_odd, 3), "(small => it swaps the two spheres)")

# icosahedron pattern: each of the 12 points has exactly 1 at -1, 5 at -1/sqrt5, 5 at +1/sqrt5
pat = []
for p_ in P:
    ds = sorted(nstr(sum(a * b for a, b in zip(p_, q_)), 6) for q_ in P)
    pat.append((ds.count(nstr(mpf(-1), 6)), ds.count(nstr(-1 / sqrt(5), 6)), ds.count(nstr(1 / sqrt(5), 6)), ds.count(nstr(mpf(1), 6))))
print("   per-point counts (at -1, -1/sqrt5, +1/sqrt5, +1):", sorted(set(pat)), "(icosahedron: (1,5,5,1))")
print("   leading discriminant coefficient |c12| =", nstr(abs(coef[12]), 5), "(nonzero => infinity is not a branch point)")
print("   max |D(root)| over the 12 roots:", nstr(max(abs(disc(r)) for r in roots), 3))
print("   quadric check at 5 random points:", [nstr(abs(F(mpf(k) / 7 + I * mpf(k % 3), mpf(-k) / 5 + I / (k + 1))[1]), 3) for k in range(1, 6)])

# commutant of the A5 action on the 4-dim real cone (generators: 5-cycle and 3-cycle)
def commutant_nullity4(mats):
    big = matrix(16 * len(mats), 16)
    for r, Mg in enumerate(mats):
        for a in range(4):
            for b in range(4):
                X = matrix(4, 4)
                X[a, b] = 1
                C = Mg * X - X * Mg
                for i in range(4):
                    for j in range(4):
                        big[16 * r + 4 * i + j, 4 * a + b] = C[i, j]
    sv = svd_c(big, compute_uv=False)
    return sum(1 for x in sv if x < mpf(10) ** (-40))
Ys = [Bm.T * perm_matrix(q_) * Bm for q_ in [(1, 2, 3, 4, 0), (1, 2, 0, 3, 4)]]
print("F. commutant of A5 on the 4-dim cone (complex dimension):", commutant_nullity4(Ys), "(1 = scalars only: NO continuous U(1) commutes with A5)")
# ... while right multiplication by U(1) commutes with the LEFT 2I alone: section A.

# unique invariant (3,3) form: dim (Sym^3 rho (x) Sym^3 rho')^{2I}, rho' = Galois conjugate
phi = (1 + sqrt(5)) / 2
phib = (1 - sqrt(5)) / 2
s0 = quat_to_su2(mpf(1) / 2, mpf(1) / 2, mpf(1) / 2, mpf(1) / 2)
t0 = quat_to_su2(phi / 2, 1 / (2 * phi), mpf(1) / 2, 0)
t1 = quat_to_su2(phib / 2, -phi / 2, mpf(1) / 2, 0)  # sqrt5 -> -sqrt5 : phi -> phib, 1/phi -> -phi
def pkey(a, b):
    return key(a) + key(b)
start = (matrix([[1, 0], [0, 1]]), matrix([[1, 0], [0, 1]]))
seen = {pkey(*start): start}
front = [start]
while front:
    assert len(seen) <= 120
    nxt = []
    for (a, b) in front:
        for (ga, gb) in [(s0, s0), (t0, t1)]:
            c = (a * ga, b * gb)
            k = pkey(*c)
            if k not in seen:
                seen[k] = c
                nxt.append(c)
    front = nxt
tr = lambda U: (U[0, 0] + U[1, 1]).real
chi3 = lambda U: tr(U) ** 3 - 2 * tr(U)
dim_inv = sum(chi3(a) * chi3(b) for (a, b) in seen.values()) / len(seen)
print("F. group of pairs (g, Galois g) has order", len(seen), "; dim of invariant (3,3) forms =", nstr(dim_inv, 12))

# exact orbifold arithmetic
from fractions import Fraction as Fr
def chi_orb(ns):
    return 2 - sum(Fr(1) - Fr(1, n) for n in ns)
print("F. orbifold chi: (2,4,5)", chi_orb((2, 4, 5)), " (2,5,5)", chi_orb((2, 5, 5)), " (2,3,5)", chi_orb((2, 3, 5)))
print("   Bring chi = 2-2*4 = -6 :", 120 * chi_orb((2, 4, 5)), 60 * chi_orb((2, 5, 5)))
print("   W12 = x^2+y^4+z^5, weights (10,5,4), degree 20: -chi_orb = d(d-sum w)/(prod w) =", Fr(20 * (20 - 19), 10 * 5 * 4),
      "; Bring cone / A5: deg K / 60 =", Fr(6, 60))
