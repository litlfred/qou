"""DG 3-loop S3 by exact formal Gaussian integration (Wick). See PREREGISTRATION.md."""
import itertools, json, sys, warnings
from fractions import Fraction as Fr
from functools import lru_cache
warnings.filterwarnings('ignore')
import sympy as sp
sys.path.insert(0, '.')
from _s2_reference import nz_data, rotate, rshape, s2  # noqa: E402


class QD:
    """a + b*s with s^2 = -D (exact)."""
    D = 3
    __slots__ = ('a', 'b')

    def __init__(self, a=0, b=0):
        self.a, self.b = Fr(a), Fr(b)

    def __add__(s, o):
        o = o if isinstance(o, QD) else QD(o)
        return QD(s.a + o.a, s.b + o.b)
    __radd__ = __add__

    def __neg__(s):
        return QD(-s.a, -s.b)

    def __sub__(s, o):
        return s + (-(o if isinstance(o, QD) else QD(o)))

    def __mul__(s, o):
        o = o if isinstance(o, QD) else QD(o)
        return QD(s.a * o.a - QD.D * s.b * o.b, s.a * o.b + s.b * o.a)
    __rmul__ = __mul__

    def inv(s):
        n = s.a * s.a + QD.D * s.b * s.b
        return QD(s.a / n, -s.b / n)

    def __truediv__(s, o):
        o = o if isinstance(o, QD) else QD(o)
        return s * o.inv()

    def iszero(s):
        return s.a == 0 and s.b == 0

    def __repr__(s):
        return f"{s.a} + ({s.b})*sqrt(-{QD.D})"


def to_qd(e, d):
    e = sp.nsimplify(sp.expand(e))
    a = sp.nsimplify(sp.re(e))
    b = sp.nsimplify(sp.im(e) / sp.sqrt(d))
    return QD(Fr(str(a)), Fr(str(b)))


def polylog_neg(z, nmax):
    """Li_{1-k}(z) for k = 1..nmax+1 as list L[j] = Li_{-j}(z), j = 0..nmax (rational in z)."""
    w = sp.symbols('w')
    f = w / (1 - w)
    out = []
    for _ in range(nmax + 1):
        out.append(sp.simplify(f.subs(w, z)))
        f = sp.simplify(w * sp.diff(f, w))
    return out


def s_two_three(A, B, nu, z, d):
    n = len(z)
    As, Bs = sp.Matrix(A), sp.Matrix(B)
    Bi = Bs.inv()
    zp = [sp.nsimplify(1 / (1 - zi)) for zi in z]
    H = -(Bi * As - sp.diag(*zp))
    P = H.inv()
    Pq = [[to_qd(P[i, j], d) for j in range(n)] for i in range(n)]
    Bn = Bi * sp.Matrix(nu)
    # Li_{-j}(z_i), j=0..4
    L = [[to_qd(v, d) for v in polylog_neg(zi, 4)] for zi in z]
    fact = [1, 1, 2, 6, 24, 120, 720]
    # V as dict order -> {monomial(tuple): coeff}
    V = {m: {} for m in range(1, 5)}

    def add(order, i, k, c):
        mono = tuple(k if j == i else 0 for j in range(n))
        V[order][mono] = V[order].get(mono, QD()) + c

    for i in range(n):
        for k in range(3, 7):  # -1/hbar Li_{2-k}, order k-2 ; Li_{2-k} = L[k-2]
            add(k - 2, i, k, -L[i][k - 2] / fact[k])
        for k in range(1, 5):  # 1/2 Li_{1-k}, order k ; Li_{1-k} = L[k-1]
            add(k, i, k, QD(Fr(1, 2)) * L[i][k - 1] / fact[k])
        add(1, i, 1, QD(Fr(1, 2) * (1 - Fr(str(Bn[i])))))
        for k in range(1, 3):  # -1/12 Li_{-k}, order k+2
            add(k + 2, i, k, QD(Fr(-1, 12)) * L[i][k] / fact[k])

    def pmul(p, q):
        r = {}
        for m1, c1 in p.items():
            for m2, c2 in q.items():
                m = tuple(a + b for a, b in zip(m1, m2))
                r[m] = r.get(m, QD()) + c1 * c2
        return r

    def series_mul(S, T):
        R = {}
        for a, p in S.items():
            for b, q in T.items():
                if a + b <= 4:
                    pr = pmul(p, q)
                    tgt = R.setdefault(a + b, {})
                    for m, c in pr.items():
                        tgt[m] = tgt.get(m, QD()) + c
        return R

    # exp(V) to order 4
    E = {0: {tuple([0] * n): QD(1)}}
    term = {0: {tuple([0] * n): QD(1)}}
    for kpow in range(1, 5):
        term = series_mul(term, V)
        for o, p in term.items():
            tgt = E.setdefault(o, {})
            for m, c in p.items():
                tgt[m] = tgt.get(m, QD()) + c * QD(Fr(1, fact[kpow]))

    @lru_cache(maxsize=None)
    def mom(m):
        if sum(m) == 0:
            return QD(1)
        if sum(m) % 2:
            return QD()
        a = next(i for i, e in enumerate(m) if e)
        mp = list(m); mp[a] -= 1
        tot = QD()
        for b in range(n):
            if mp[b]:
                mm = list(mp); mm[b] -= 1
                tot = tot + Pq[a][b] * QD(mp[b]) * mom(tuple(mm))
        return tot

    Z = {o: sum((c * mom(m) for m, c in p.items()), QD()) for o, p in E.items()}
    Z1, Z2 = Z.get(2, QD()), Z.get(4, QD())
    C0 = QD()
    for zz in zp:
        C0 = C0 - to_qd(zz, d) * QD(Fr(1, 12))
    S2 = Z1 + C0
    S3 = Z2 - Z1 * Z1 * QD(Fr(1, 2))
    return S2, S3


def run(name, d, want=2):
    QD.D = d
    n, r, edges, mer, shapes = nz_data(name, d)
    rows = []
    for drop in itertools.combinations(range(n), r):
        keep = [e for i, e in enumerate(edges) if i not in drop]
        for rot in itertools.product(range(3), repeat=n):
            rws = [rotate(e, rot) for e in keep] + [rotate(m, rot) for m in mer]
            tg = [2] * len(keep) + [0] * r
            A = [[w[3 * t] - w[3 * t + 1] for t in range(n)] for w in rws]
            B = [[w[3 * t + 2] - w[3 * t + 1] for t in range(n)] for w in rws]
            nu = [tg[k] - sum(rws[k][3 * t + 1] for t in range(n)) for k in range(n)]
            if sp.Matrix(B).det() == 0 or sp.Matrix(A).row_join(sp.Matrix(B)).rank() < n:
                continue
            z = [rshape(shapes[t], rot[t]) for t in range(n)]
            S2, S3 = s_two_three(A, B, nu, z, d)
            ref = to_qd(s2(A, B, nu, [0] * n, z, -1), d)
            rows.append({'dropped': list(drop), 'relabel': list(rot), 'S2': repr(S2),
                         'S2_matches_diagram_sum': (not (S2 - ref).b) and ((S2 - ref).a * 24).denominator == 1,
                         'S3': repr(S3)})
            print(name, rows[-1], flush=True)
            if len(rows) >= want:
                return rows
    return rows


if __name__ == '__main__':
    targets = sys.argv[1:] or ['m004', 'm203', 'L6a4']
    fields = {'m004': 3, 'm203': 3, 'L6a4': 1, 'L12n2208': 3}
    out = {}
    for nm in targets:
        out[nm] = run(nm, fields[nm])
    json.dump(out, open('result_' + '_'.join(targets) + '.json', 'w'), indent=1)
