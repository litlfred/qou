"""q-deformed operator GMO for all flavour orders, root-sl2 isospin. Exact over Q(q).
Preregistered: computations/eightfold_way/PREREGISTRATION_gmo_middle_orders.md (written before the first run).
Usage: python3 computations/eightfold_way/gmo_middle_orders_root_sl2_probe.py   (about 2 min)"""
import itertools, sys
from sympy import symbols, factor, Rational, cancel
from sympy.polys.matrices import DomainMatrix
from sympy.polys.domains import QQ

q = symbols('q')
K = QQ.frac_field(q)
Q_ = K.convert(q); one_ = K.one; zero_ = K.zero
h = Q_ - one_ / Q_
N = 27
WORDS = list(itertools.product(range(3), repeat=3))
IDX = {w: i for i, w in enumerate(WORDS)}

def tr(A): return sum((A[i, i].element for i in range(A.shape[0])), K.zero)
def eq(A, B): return (A - B).is_zero_matrix
def DM(rows): return DomainMatrix(rows, (len(rows), len(rows[0])), K)
def Z(n=N): return DomainMatrix.zeros((n, n), K)
def I(n=N): return DomainMatrix.eye(n, K)
def kron(*ms):
    out = ms[0]
    for m in ms[1:]:
        a = out.to_Matrix(); b = m.to_Matrix()
        from sympy import kronecker_product, Matrix
        out = DomainMatrix.from_Matrix(Matrix(kronecker_product(a, b))).convert_to(K)
    return out

def r2(x, y):
    if y[0] == y[1]:
        return Q_ if x == y else zero_
    v = one_ if x == (y[1], y[0]) else zero_
    if y[1] < y[0] and x == y:
        v += h
    return v

def braids():
    s1 = [[zero_]*N for _ in range(N)]; s2 = [[zero_]*N for _ in range(N)]
    for x in WORDS:
        for y in WORDS:
            if x[2] == y[2]: s1[IDX[x]][IDX[y]] = r2((x[0], x[1]), (y[0], y[1]))
            if x[0] == y[0]: s2[IDX[x]][IDX[y]] = r2((x[1], x[2]), (y[1], y[2]))
    return DM(s1), DM(s2)

S1, S2 = braids()
assert eq(S1*S2*S1, S2*S1*S2)
S1i, S2i = S1 - I()*h, S2 - I()*h
assert eq(S1*S1i, I())
Lf = [I(), S1*S1, S2*S1*S1*S2]
Lr = [I(), S1i*S1i, S2i*S1i*S1i*S2i]

def normalise(p):
    p2 = p*p
    for a in range(N):
        for b in range(N):
            x = p.rep.to_ddm()[a][b] if False else p[a, b].element
            if x != zero_:
                return p * (x / p2[a, b].element)
T = {0: [I()], 1: [S1, S2], 2: [S1*S2, S2*S1], 3: [S1*S2*S1]}
psym = normalise(sum((t*(Q_**l) for l, ts in T.items() for t in ts), Z()))
panti = normalise(sum((t*((-one_/Q_)**l) for l, ts in T.items() for t in ts), Z()))
POCT = I() - psym - panti
assert eq(POCT*POCT, POCT)

def e(i, j):
    m = [[zero_]*3 for _ in range(3)]; m[i][j] = one_; return DM(m)
def dg(v): return DM([[v[i] if i == j else zero_ for j in range(3)] for i in range(3)])
I3 = I(3)
# simple generators in index order: E1 = e(0,1), E2 = e(1,2)
Ks = [dg([Q_, one_/Q_, one_]), dg([one_, Q_, one_/Q_])]
Es = [e(0, 1), e(1, 2)]; Fs = [e(1, 0), e(2, 1)]
def dE(E, Kk): return kron(E, Kk, Kk) + kron(I3, E, Kk) + kron(I3, I3, E)
def dF(F, Kki): return kron(F, I3, I3) + kron(Kki, F, I3) + kron(Kki, Kki, F)
def inv3(Kk): return dg([one_/Kk[i, i].element for i in range(3)])
E1, E2 = dE(Es[0], Ks[0]), dE(Es[1], Ks[1])
F1, F2 = dF(Fs[0], inv3(Ks[0])), dF(Fs[1], inv3(Ks[1]))
K1, K2 = kron(Ks[0], Ks[0], Ks[0]), kron(Ks[1], Ks[1], Ks[1])
K1i, K2i = kron(*[inv3(Ks[0])]*3), kron(*[inv3(Ks[1])]*3)
for X in (E1, E2, F1, F2):
    assert eq(X*S1, S1*X) and eq(X*S2, S2*X)

def isospin_sl2(U, D):
    a, b = sorted((U, D))
    if (a, b) == (0, 1): return E1, F1, K1, K1i
    if (a, b) == (1, 2): return E2, F2, K2, K2i
    for c in (Q_, one_/Q_):
        for cp in (Q_, one_/Q_):
            Et = E1*E2 - E2*E1*c; Ft = F2*F1 - F1*F2*cp
            Kt, Kti = K1*K2, K1i*K2i
            if eq(Et*Ft - Ft*Et, (Kt - Kti)*(one_/h)):
                return Et, Ft, Kt, Kti
    raise RuntimeError('no root sl2 normalisation')

def run(U, D, S, rev):
    L = Lr if rev else Lf
    E, F, Kt, Kti = isospin_sl2(U, D)
    for X in (E, F):
        assert eq(X*S1, S1*X) and eq(X*S2, S2*X) and eq(X*POCT, POCT*X)
    cas = F*E + (Kt*Q_ + Kti*(one_/Q_))*(one_/h**2)
    lam = lambda i2: (Q_**(i2+1) + Q_**(-(i2+1)))/h**2
    Mf = {}
    for f in range(3):
        M = Z()
        for k in range(3):
            Dk = DM([[one_ if (i == j and WORDS[i][k] == f) else zero_ for j in range(N)] for i in range(N)])
            M = M + Dk*L[k]
        Mf[f] = M
    def wsp(ms):
        return DM([[one_ if (i == j and sorted(WORDS[i]) == sorted(ms)) else zero_ for j in range(N)] for i in range(N)])
    def mass(ms, i2):
        Qp = POCT*wsp(ms)
        for o in [lam(j) for j in range(4) if j != i2]:
            Qp = Qp*(cas - I()*o)*(one_/(lam(i2) - o))
        assert eq(Qp*Qp, Qp)
        tq = tr(Qp)
        assert tq == 2*one_, tq
        return {f: tr(Qp*Mf[f])/tq for f in range(3)}
    return {'N': mass((U, U, D), 1), 'Sigma': mass((U, U, S), 2), 'Xi': mass((U, S, S), 1),
            'Lambda': mass((U, D, S), 0), 'Sigma0': mass((U, D, S), 2)}, (U, D, S)

a, b = symbols('a b')
def sym(m, uds):
    U, D, S = uds
    return {k: K.to_sympy(v[U] + v[D])*a + K.to_sympy(v[S])*b for k, v in m.items()}

if __name__ == '__main__':
    q0 = Rational('1.1099785827513808')
    orders = {'u<d<s': (0, 1, 2), 's<u<d': (1, 2, 0), 'u<s<d': (0, 2, 1), 'd<s<u': (2, 0, 1)}
    for lab, uds in orders.items():
        for rev in (False, True):
            m, _ = run(*uds, rev)
            s = sym(m, uds)
            xn = cancel(s['Xi'] - s['N'])
            gmo = cancel(2*(s['N'] + s['Xi']) - 3*s['Lambda'] - s['Sigma'])
            sl = cancel(s['Sigma0'] - s['Lambda'])
            print(f"== {lab} {'reversed' if rev else 'forward'}")
            print('  Xi-N =', factor(xn))
            print('  GMO =', factor(gmo))
            print('  Sigma0-Lambda =', factor(sl))
            print('  GMO/(Xi-N) at q0 =', (gmo/xn).subs(q, q0).evalf(6),
                  ' (Sigma0-Lambda)/(Xi-N) at q0 =', (sl/xn).subs(q, q0).evalf(6), flush=True)
    mN, mS, mX, mL = (Rational(v) for v in ('938.92', '1193.15', '1318.29', '1115.68'))
    print('== comparison (PDG): GMO/(Xi-N) =', ((2*(mN+mX) - 3*mL - mS)/(mX - mN)).evalf(4))
