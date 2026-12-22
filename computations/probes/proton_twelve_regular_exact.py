"""Exact DG 1-loop and 2-loop invariants on all-regular ideal triangulations (every shape zeta_6).

Exact arithmetic in Q(sqrt(-3)) (sympy DomainMatrix over the algebraic field). Shapes are not read
from SnapPy: zeta_6 is declared and CHECKED exactly against every gluing equation (`regular_exact`).
The 1-loop follows computations/one_loop_torsion.one_loop (DG Defn 1.2, HNF edge basis, multi-cusp)
with exact entries; the 2-loop follows DG arXiv:1202.6268 eq. (2loopexplicit).
"""
import itertools, sys
from pathlib import Path
import sympy as sp
from sympy.polys.matrices import DomainMatrix
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import one_loop_torsion as olt

s3 = sp.sqrt(-3)
K = sp.QQ.algebraic_field(s3)
Z6 = (1 + s3) / 2                       # e^{i pi/3}
k = lambda x: K.from_sympy(sp.nsimplify(x))
z, zeta, zetap, zetapp = k(Z6), k((1 - s3) / 2), k(Z6), k(-1)   # 1/z, 1/(1-z), 1/(z(z-1))
ONE = K.one

def to_sym(x):
    return sp.nsimplify(sp.expand(K.to_sympy(x)))

def regular_exact(M):
    """True iff zeta_6 on every tetrahedron satisfies every rectangular gluing equation exactly."""
    zz = Z6
    for a, b, c in M.gluing_equations('rect'):
        val = sp.Integer(int(c))
        for j in range(M.num_tetrahedra()):
            val *= zz ** int(a[j]) * (1 - zz) ** int(b[j])
        if sp.simplify(sp.expand_complex(val) - 1) != 0:
            return False
    return True

def _rank(rows):
    return DomainMatrix([list(r) for r in rows], (len(rows), len(rows[0])), K).rank() if rows else 0

def one_loop_abs2(M):
    """|tau_DG|^2 exactly (a rational), meridian peripheral rows."""
    N, c = M.num_tetrahedra(), M.num_cusps()
    R = olt._log_rows(M); ne = len(R) - 2 * c
    basis = olt.row_hnf([olt.nz_pair(R[i], N) for i in range(ne)])
    spec = [[K.convert(v[j]) * zeta + K.convert(v[N + j]) * zetap for j in range(N)] for v in basis]
    keep, cur = [], []
    for i, r in enumerate(spec):
        if _rank(cur + [r]) > len(cur):
            cur.append(r); keep.append(i)
        if len(keep) == N - c:
            break
    assert len(keep) == N - c
    periph = []
    for i in range(c):
        v = olt.nz_pair(olt._curve_row(R, ne, i, 0), N)
        periph.append([K.convert(v[j]) * zeta + K.convert(v[N + j]) * zetap for j in range(N)])
    det = DomainMatrix(cur + periph, (N, N), K).det()
    f, fp, fpp = olt.flattening(M)
    denom = ONE
    for j in range(N):
        for base, e in ((zeta, f[j]), (zetap, fp[j]), (zetapp, fpp[j])):
            denom = denom * (base ** e if e >= 0 else (ONE / base) ** (-e))
    tau = to_sym(det / (2 * denom))
    return sp.nsimplify(sp.expand(tau * sp.conjugate(tau)))

def two_loop(M, perm=None, flattening=True):
    """S_2 (DG) exactly in Q(sqrt(-3)). Rotation `perm` picks the shape labelling so that B is invertible.
    With flattening=False the real rational term f^T B^-1 A f / 8 is left out (Im S_2 does not see it)."""
    N, c = M.num_tetrahedra(), M.num_cusps()
    rows = [list(map(int, r)) for r in M.gluing_equations().data]; ne = len(rows) - 2 * c
    perm = perm or [0] * N
    def rot(r):
        out = []
        for j in range(N):
            t = r[3 * j:3 * j + 3]; out += t[perm[j]:] + t[:perm[j]]
        return out
    allr = [rot(rows[i]) for i in range(ne)]
    AB = lambda r: [r[3 * j] - r[3 * j + 1] for j in range(N)] + [r[3 * j + 2] - r[3 * j + 1] for j in range(N)]
    pick, Mx = [], sp.zeros(0, 2 * N)
    for i, r in enumerate(allr):
        T = Mx.col_join(sp.Matrix([AB(r)]))
        if T.rank() > Mx.rows:
            Mx = T; pick.append(i)
        if len(pick) == N - c:
            break
    use = [allr[i] for i in pick] + [rot(rows[ne + 2 * i]) for i in range(c)]
    tgt = [2] * (N - c) + [0] * c
    A = [[0] * N for _ in range(N)]; B = [[0] * N for _ in range(N)]; nu = [0] * N
    for i, r in enumerate(use):
        sb = 0
        for j in range(N):
            a, b, cc = r[3 * j:3 * j + 3]; A[i][j] = a - b; B[i][j] = cc - b; sb += b
        nu[i] = tgt[i] - sb
    Bd = DomainMatrix([[K.convert(x) for x in r] for r in B], (N, N), K)
    if Bd.det() == K.zero:
        return None
    Ad = DomainMatrix([[K.convert(x) for x in r] for r in A], (N, N), K)
    Binv = Bd.inv()
    H = (-(Binv * Ad)).to_Matrix() if False else None
    Hm = Binv.matmul(Ad).neg()
    Hl = [[Hm[i, j].element for j in range(N)] for i in range(N)]
    zp = ONE / (ONE - z)                     # shape z' (all shapes are zeta_6 in every rotation)
    for j in range(N):
        Hl[j][j] = Hl[j][j] + zp
    G = DomainMatrix(Hl, (N, N), K).inv()
    g = lambda i, j: G[i, j].element
    w = ONE / z
    Li0 = w / (ONE - w); Lm1 = w / (ONE - w) ** 2; Lm2 = w * (ONE + w) / (ONE - w) ** 3
    Bn = Binv.matmul(DomainMatrix([[K.convert(x)] for x in nu], (N, 1), K))
    c3 = -Lm1 / 6
    L = [-Li0 / 2 - Bn[j, 0].element / 2 for j in range(N)]
    S = K.zero
    for i in range(N):
        S += Lm2 / 24 * 3 * g(i, i) ** 2 + Lm1 / 4 * g(i, i) + Li0 / 12
    T = K.zero
    for i in range(N):
        for j in range(N):
            T += c3 * c3 * (9 * g(i, i) * g(i, j) * g(j, j) + 6 * g(i, j) ** 3) \
                 + 6 * c3 * L[j] * g(i, i) * g(i, j) + L[i] * L[j] * g(i, j)
    S += T / 2
    if flattening:
        x = sp.symbols('x0:%d' % (2 * N))
        (s0,) = list(sp.linsolve((sp.Matrix(A).row_join(sp.Matrix(B)), sp.Matrix(nu)), *x))
        free = sorted(set().union(*[sp.sympify(e).free_symbols for e in s0]), key=str)
        fl = None
        for vals in itertools.product(range(-2, 3), repeat=len(free)):
            v = [sp.sympify(e).subs(dict(zip(free, vals))) for e in s0]
            if all(q.is_integer for q in v):
                fl = [int(q) for q in v]; break
        if fl is None:
            return None
        fv = DomainMatrix([[K.convert(t)] for t in fl[:N]], (N, 1), K)
        S += (fv.transpose().matmul(Binv).matmul(Ad).matmul(fv))[0, 0].element / 8
    return to_sym(S)

def im_part(x):
    """Coefficient b*sqrt(3) of an element a + b*sqrt(-3), as an exact real."""
    return sp.nsimplify(sp.im(sp.expand_complex(x)))
