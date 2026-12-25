"""Exact-target snapshot for simulators/torus_at_q.html (the page's `mirrors`).

Bring's systole one-holed torus in shear coordinates s_a, s_b, s_c with u = e^{s_a/2}, v = e^{s_b/2},
w = e^{s_c/2}. The traces of the three simple closed curves are T(x, y) = xy + 1/(xy) + y/x:
  tr(gamma_ab) = tr(gamma_bc) = 2 + 5 phi,  tr(gamma_ca) = 12 + 20 phi,
and the hole has m + 1/m = 648 + 1050 phi with m = (uvw)^2. The shears u = e^{s_a/2}, v = e^{s_b/2}, w = e^{s_c/2} are evaluated in closed-form quadratic radicals over Q(phi)
(3249 u^4 - (60004 + 113688 phi) u^2 + (8852 + 768 phi) = 0, w = (147 - 6 phi) u / 242,
1213872 v = (355167 phi - 642447) u^3 + (2541242 phi + 1133770) u) at 85-dps working precision
and compared with the constants the page hard-codes. For odd N the page builds
the N x N quantum trace rho(gamma) = e(1,1) + e(-1,-1) + e(-1,1) (Weyl ordered, h = e^{i pi/N}, q = h^2);
here the same matrices are built in mpmath and the Chebyshev identity T_N(rho(gamma)) = -tr(gamma) I is
checked, with the eigenvalues recorded. Floats appear only in the page; this file uses mpmath throughout.
Writes torus-at-q.snapshot.json beside this script."""
import os, sys
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json, q0_stamped  # q0-anchor refill ratchet
set_compute_dps(85)
HERE = os.path.dirname(os.path.abspath(__file__))
PHI = (1 + mp.sqrt(5)) / 2
TARGET = {'ab': 2 + 5 * PHI, 'bc': 2 + 5 * PHI, 'ca': 12 + 20 * PHI}
HOLE = 648 + 1050 * PHI
PAGE = {'a': mp.mpf('4.3180851779638763243'), 'b': mp.mpf('0.25835359037439133311'), 'c': mp.mpf('3.184426843877024188')}
T = lambda x, y: x * y + 1 / (x * y) + y / x

def solve():
    b_q = 60004 + 113688 * PHI
    c_q = 8852 + 768 * PHI
    u_ex = mp.sqrt((b_q + mp.sqrt(b_q * b_q - 4 * 3249 * c_q)) / (2 * 3249))
    w_ex = (147 - 6 * PHI) * u_ex / 242
    v_ex = ((355167 * PHI - 642447) * u_ex ** 3 + (2541242 * PHI + 1133770) * u_ex) / 1213872
    return {'a': 2 * mp.log(u_ex), 'b': 2 * mp.log(v_ex), 'c': 2 * mp.log(w_ex)}

def rho(x, y, N):
    h = mp.expjpi(mp.mpf(1) / N)
    X = mp.diag([x ** (mp.mpf(1) / N) * mp.expjpi(mp.mpf(2 * i) / N) for i in range(N)])
    Y = mp.zeros(N); Yi = mp.zeros(N)
    for i in range(N): Y[(i + 1) % N, i] = y ** (mp.mpf(1) / N); Yi[i, (i + 1) % N] = 1 / y ** (mp.mpf(1) / N)
    Xi = mp.diag([1 / X[i, i] for i in range(N)])
    return X * Y * h ** -1 + Xi * Yi * h ** -1 + Xi * Y * h

def cheb(A, N):
    a, b = 2 * mp.eye(N), A
    for _ in range(1, N): a, b = b, A * b - a
    return b

S = solve()
u, v, w = (mp.e ** (S[k] / 2) for k in 'abc')
tr = {'ab': T(u, v), 'bc': T(v, w), 'ca': T(w, u)}
m = (u * v * w) ** 2
out = {'shears': {k: mp.nstr(S[k], 40) for k in 'abc'},
       'page_constants_agree_to': mp.nstr(max(abs(S[k] - PAGE[k]) for k in 'abc'), 3),
       'traces': {k: mp.nstr(tr[k], 40) for k in tr}, 'trace_targets': {'ab': '2 + 5 phi', 'bc': '2 + 5 phi', 'ca': '12 + 20 phi'},
       'trace_residual': mp.nstr(max(abs(tr[k] - TARGET[k]) for k in tr), 3),
       'hole_m_plus_inverse': mp.nstr(m + 1 / m, 40), 'hole_target': '648 + 1050 phi', 'hole_residual': mp.nstr(abs(m + 1 / m - HOLE), 3),
       'quantum': {}}
bad = []
if abs(m + 1 / m - HOLE) > mp.mpf(10) ** -40: bad.append('hole')
if max(abs(tr[k] - TARGET[k]) for k in tr) > mp.mpf(10) ** -40: bad.append('traces')
if max(abs(S[k] - PAGE[k]) for k in 'abc') > mp.mpf(10) ** -15: bad.append('page constants')
for N in (3, 5, 7):
    qn = {}
    for p, x, y in (('ab', u, v), ('bc', v, w), ('ca', w, u)):
        A = rho(x, y, N); R = cheb(A, N) + tr[p] * mp.eye(N)
        res = max(abs(R[i, j]) for i in range(N) for j in range(N)) / tr[p]
        ev = mp.eig(A, left=False, right=False)
        qn[p] = {'chebyshev_residual': mp.nstr(res, 3), 'eigenvalues': sorted([[mp.nstr(z.real, 20), mp.nstr(z.imag, 20)] for z in ev])}
        if res > mp.mpf(10) ** -40: bad.append(f'chebyshev N={N} {p}')
    out['quantum'][str(N)] = qn
out['empiricalInputs'] = False
atomic_write_json(os.path.join(HERE, 'torus-at-q.snapshot.json'), q0_stamped(out, 'independent', 'producer reads no q0: hyperbolic shear coordinates and root-of-unity matrices only'), indent=1)
if bad: print('MISMATCH', bad); sys.exit(1)
print('ok: traces, hole and Chebyshev identity hold in closed-form radicals at 85 digits; page constants agree to', out['page_constants_agree_to'])
