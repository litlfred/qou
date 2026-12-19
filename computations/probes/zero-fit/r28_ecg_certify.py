# R28 certification: rigorous brackets for the ECG node energies; see the "Certification step" section of
# docs/audits/2026-12-11-vibrational-ladder/preregistration-R28-operator-balance-h2.md.
#
# Usage: python3 r28_ecg_certify.py r28_basis_N250.pkl r28_ecg_certified.json [prec_bits]
#
# Every number is an Arb ball (python-flint): a midpoint with a rigorous radius. Nothing is computed in float64.
# - Each basis parameter is a float64 in the pickle; it is read as the exact rational of its binary value.
# - S and H are the same matrix elements as r28_ecg.pair/matrices, evaluated in ball arithmetic, so each entry is an
#   enclosure of the exact Gaussian integral for that basis.
# - Upper bound: for any trial vector x, the Rayleigh quotient x^T H x / x^T S x is >= lambda_min of the pencil
#   (H, S). x is found by shift-invert iteration from the float64 estimate; the bound is the upper end of the ball.
# - Lower bound: if H - sigma S is positive definite then lambda_min > sigma. Positive definiteness is shown by an
#   LDL^T factorisation in ball arithmetic whose every pivot ball lies strictly above zero (Sylvester's law of
#   inertia; a ball pivot above zero holds for every matrix inside the entry balls, so the exact one included).
# The node value lies in [sigma, theta_hi]; both ends are printed and written.
import sys, os, json, pickle
from multiprocessing import Pool
import flint
from flint import arb, arb_mat, fmpq

HERE = os.path.dirname(os.path.abspath(__file__))
PREC = int(sys.argv[3]) if len(sys.argv) > 3 else 320


def q(x):
    """Exact rational of a float64 (the pickle stores float64)."""
    n, d = float(x).as_integer_ratio()
    return arb(fmpq(n, d))


def load_basis(path):
    raw = pickle.load(open(path, 'rb'))
    out = []
    for a, c in raw:
        A = [[q(a[0][0]), q(a[0][1])], [q(a[1][0]), q(a[1][1])]]
        C = [q(c[0]), q(c[1])]
        out.append((A, C))
    return out


def mv(A, v):
    return [A[0][0]*v[0] + A[0][1]*v[1], A[1][0]*v[0] + A[1][1]*v[1]]


def dot(u, v):
    return u[0]*v[0] + u[1]*v[1]


def transforms(A, C):
    """(1 + P12)(1 + inversion) images, as in r28_ecg.transforms."""
    out = []
    for perm in (False, True):
        for inv in (False, True):
            if perm:
                AA = [[A[1][1], A[1][0]], [A[0][1], A[0][0]]]
                CC = [C[1], C[0]]
            else:
                AA, CC = A, list(C)
            if inv:
                CC = [-CC[0], -CC[1]]
            out.append((AA, CC))
    return out


def pair(ak, ck, al, cl, R, PI):
    ckR = [ck[0]*R, ck[1]*R]; clR = [cl[0]*R, cl[1]*R]
    sk = mv(ak, ckR); sl = mv(al, clR)
    a = [[ak[0][0] + al[0][0], ak[0][1] + al[0][1]], [ak[1][0] + al[1][0], ak[1][1] + al[1][1]]]
    s = [sk[0] + sl[0], sk[1] + sl[1]]
    det = a[0][0]*a[1][1] - a[0][1]*a[1][0]
    ai = [[a[1][1]/det, -a[0][1]/det], [-a[1][0]/det, a[0][0]/det]]
    const = -dot(ckR, mv(ak, ckR)) - dot(clR, mv(al, clR))
    mu = mv(ai, s)
    S = (PI*PI/det)**arb(fmpq(3, 2)) * (dot(s, mu) + const).exp()
    Sig = [[ai[0][0]/2, ai[0][1]/2], [ai[1][0]/2, ai[1][1]/2]]
    u = [mv(ak, mu)[0] - sk[0], mv(ak, mu)[1] - sk[1]]
    w = [mv(al, mu)[0] - sl[0], mv(al, mu)[1] - sl[1]]
    # tr(ak Sig al)
    t = 0
    for i in range(2):
        for j in range(2):
            for k in range(2):
                t += ak[i][j]*Sig[j][k]*al[k][i]
    T = 2*S*(dot(u, w) + 3*t)
    sqrt2 = arb(2).sqrt()
    c0 = (arb(2)/PI).sqrt()

    def inv_r(wv, Cpt):
        m = dot(wv, mu) - Cpt
        sig = dot(wv, mv(Sig, wv)).sqrt()
        x = m/(sqrt2*sig)
        # erf(x)/m = (2/sqrt(pi))/(sqrt2 sig) * erf(x)/(2x/sqrt(pi)); near 0 use the alternating series
        # 1 - x^2/3 + x^4/10 - ..., whose tail after x^2/3 is bounded by x^4/10 for |x| < 1.
        xr = abs(x).upper()
        if xr < arb('1e-6'):
            x2 = x*x
            return (c0/sig)*(1 - x2/3 + arb(0, (xr**4/10).upper()))
        return x.erf()/m          # erf is odd: erf(x)/m = erf(|x|)/|m|

    half = R/2
    V = -(inv_r([arb(1), arb(0)], half) + inv_r([arb(1), arb(0)], -half)
          + inv_r([arb(0), arb(1)], half) + inv_r([arb(0), arb(1)], -half))
    V += inv_r([arb(1), arb(-1)], arb(0))
    return S, T, S*V


def matrices(basis, R):
    PI = arb.pi()
    n = len(basis)
    S = [[None]*n for _ in range(n)]
    H = [[None]*n for _ in range(n)]
    for k in range(n):
        ak, ck = basis[k]
        for l in range(k, n):
            s = arb(0); h = arb(0)
            for al, cl in transforms(*basis[l]):
                s1, t1, v1 = pair(ak, ck, al, cl, R, PI)
                s += s1; h += t1 + v1
            S[k][l] = S[l][k] = s
            H[k][l] = H[l][k] = h
    return S, H


def ldl_positive(M):
    """LDL^T in ball arithmetic; returns (True, min pivot lower bound) if every pivot ball is > 0."""
    n = len(M)
    L = [[arb(0)]*n for _ in range(n)]
    D = [arb(0)]*n
    minpiv = None
    for j in range(n):
        d = M[j][j] - sum((L[j][k]*L[j][k]*D[k] for k in range(j)), arb(0))
        if not d > 0:
            return False, j, d
        D[j] = d
        lo = d.lower()
        minpiv = lo if minpiv is None or lo < minpiv else minpiv
        for i in range(j + 1, n):
            L[i][j] = (M[i][j] - sum((L[i][k]*L[j][k]*D[k] for k in range(j)), arb(0)))/d
    return True, n, minpiv


def certify(args):
    basis_path, Rq, e64 = args
    flint.ctx.prec = PREC
    basis = load_basis(basis_path)
    R = arb(fmpq(*Rq))
    S, H = matrices(basis, R)
    n = len(basis)
    Sm = arb_mat(S); Hm = arb_mat(H)
    # shift-invert from just below the float64 estimate
    sigma0 = q(e64) - arb('1e-6')
    A = Hm - sigma0*Sm
    x = arb_mat([[1]]*n)
    for _ in range(6):
        y = A.solve(Sm*x)
        mx = max(abs(y[i, 0].mid()) for i in range(n))
        x = arb_mat([[arb(y[i, 0].mid()/mx)] for i in range(n)])   # exact trial vector (midpoints)
    num = (x.transpose()*Hm*x)[0, 0]
    den = (x.transpose()*Sm*x)[0, 0]
    theta = num/den
    theta_hi = theta.upper()
    delta = arb('1e-25')
    sigma = arb(theta.mid()) - delta
    Mlow = Hm - sigma*Sm
    ok, idx, piv = ldl_positive([[Mlow[i, j] for j in range(n)] for i in range(n)])
    return {
        'R': '%d/%d' % Rq,
        'e_float64': repr(float(e64)),
        'theta_upper': theta_hi.str(40, radius=False),
        'sigma_lower': sigma.str(40, radius=False) if ok else None,
        'bracket_ok': bool(ok),
        'min_pivot_lower': (piv.str(8, radius=False) if ok else 'failed at %d: %s' % (idx, piv.str(8))),
        'theta_minus_float64': (theta - q(e64)).str(8, radius=False),
        'rayleigh_radius': arb(theta.rad()).str(4, radius=False),
    }


if __name__ == '__main__':
    import sympy as sp
    from sympy.polys.domains import QQ
    sys.path.insert(0, HERE)
    from r28_operator_balance_h2 import Rn
    from r28_ecg import matrices as m64, energy as e64f
    basis_path = sys.argv[1]
    raw = pickle.load(open(basis_path, 'rb'))
    nodes = list(Rn) + [QQ(7, 5)]
    only = os.environ.get('R28_ONLY')
    if only:
        nodes = nodes[:int(only)]
    jobs = []
    for Rv in nodes:
        Rq = (int(Rv.numerator), int(Rv.denominator))
        e = e64f(*m64(raw, float(Rv.numerator)/float(Rv.denominator)))
        jobs.append((basis_path, Rq, e))
    with Pool(int(os.environ.get('R28_PROCS', '4'))) as pool:
        out = []
        for r in pool.imap(certify, jobs):
            print(json.dumps(r), flush=True)
            out.append(r)
    json.dump({'prec_bits': PREC, 'nodes': out}, open(sys.argv[2], 'w'), indent=1)
    print('bracketed %d of %d nodes' % (sum(r['bracket_ok'] for r in out), len(out)))
