"""Stage 2: (q-1)-adic ladder for the reading-2 matrix test of the three-particle chain.
State s = (k0,k1,k2;m0,m1), k in 0..6, m in 1..3 (3087 states); cost 2(k0+k1+k2) + 4(m0+m1).
Test: on each two-row block of H_9, S_s = G W_s + (G W_s)^T is PSD (congruent to the orthogonal
symmetric part), and the H_3 alone conditions chi_(2,1)(V^k) >= 0 hold.

Per state and block, after a positive scalar q^N, S_s(t) = sum_j S_{s,j} t^j with integer
matrices S_{s,j} (t = q - 1). At order K:
    X_K = sum_{j<=K} S_{s,j} t0^j,   tau_K = sum_abc sum_{i+j>K} |gamma_{abc,i}| ||Stilde_{abc,j}||_inf t0^{i+j}
with ||.||_inf the max absolute row sum (>= spectral norm for symmetric matrices). Weyl:
    lambda_min(X_K) > tau_K  => S_s(t0) positive definite  (certified pass),
    lambda_min(X_K) < -tau_K => S_s(t0) has a negative eigenvalue (certified fail).
lambda_min is located exactly: X_K is rounded to an integer matrix Y with a rigorous rounding
bound, and the number of eigenvalues of Y above a rational c is the number of sign changes of
charpoly(Y)(mu + c) (Descartes' rule is exact for real-rooted polynomials). No floating point."""
import sys, pickle, time, json
from itertools import product
from flint import fmpz_mat, fmpz_poly, fmpq_poly, fmpz, fmpq
from multiprocessing import Pool
import os
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
SCR = os.environ.get('HADIC_WORKDIR', HERE)   # holds Sbasis_512.pkl from build_basis.py
from tlpoly import L

Q50 = "1.1099785827513808075916690956107688798744991218736"   # Q_50_DIGIT_STR at qou 9110e4a
a_, _, b_ = Q50.partition('.'); q0 = fmpq(int(a_ + b_), 10 ** len(b_)); t0 = q0 - 1
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 8
BLOCKS = [(9,), (8, 1), (7, 2), (6, 3), (5, 4)]
EXTRA_BITS = 160

# ---- per-particle coefficients V^k = A + B V + C V^2, x = h^2 = q^-2 (q^2-1)^2
X = L(fmpz_poly([1, 0, -2, 0, 1]), 2)
def coeffs(k):
    A, B, C = L(fmpz_poly([1])), L(fmpz_poly([])), L(fmpz_poly([]))
    for _ in range(k): A, B, C = C, A + X * C, B - X * C
    return (A, B, C)
def to_poly_q(Lv, shift):
    """q^shift * Lv as an fmpz_poly in q (asserts no negative powers)"""
    p, s = Lv.norm()
    if p.degree() < 0: return fmpz_poly([])
    assert shift - s >= 0
    return p * fmpz_poly([0] * (shift - s) + [1])
QT = fmpz_poly([1, 1])   # q = 1 + t
def q_to_t(p): return p(QT) if p.degree() >= 0 else fmpz_poly([])
CH = {k: [to_poly_q(c, 2 * k) for c in coeffs(k)] for k in range(7)}       # q^{2k} * (A,B,C)
def gamma_t(k3, abc):
    p = fmpz_poly([1])
    for k, a in zip(k3, abc): p *= CH[k][a]
    p *= fmpz_poly([0] * (12 - 2 * sum(abc)) + [1])
    return [int(c) for c in q_to_t(p).coeffs()]

def alone_t(k):
    """t-coefficients of q^{2k+2} chi_(2,1)(V^k), a positive multiple of 2 cos(k theta)"""
    A, B, C = coeffs(k); one = L(fmpz_poly([1]))
    chi = 2 * A + B * (-(one + X)) + C * ((one + X) * (one + X) - 2)
    return [int(c) for c in q_to_t(to_poly_q(chi, 2 * k + 2)).coeffs()]
    # (content stripped below)
def scalar_order(cs):
    """smallest K with |sum_{j<=K} c_j t0^j| > sum_{j>K} |c_j| t0^j; (K, sign)"""
    if not cs or all(c == 0 for c in cs): return (0, 0)
    pw = [fmpq(1)]
    for _ in cs: pw.append(pw[-1] * t0)
    tail = sum((abs(c) * pw[j] for j, c in enumerate(cs)), fmpq(0)); part = fmpq(0)
    for K, c in enumerate(cs):
        part += c * pw[K]; tail -= abs(c) * pw[K]
        if abs(part) > tail: return (K, 1 if part > 0 else -1)
    return (len(cs) - 1, 0)

# ---- exact eigenvalue location
def count_above(Y, c):
    """number of eigenvalues (with multiplicity) of the symmetric integer matrix Y strictly above rational c"""
    p = fmpq_poly(Y.charpoly().coeffs())
    r = p(fmpq_poly([c, 1]))
    cs = [x for x in r.coeffs() if x != 0]
    return sum(1 for i in range(len(cs) - 1) if (cs[i] > 0) != (cs[i + 1] > 0))
def round_mat(Xnum, den):
    """Xnum/den (integer matrix / positive integer) -> (Y, scale, err): X = Y/scale + E, ||E||_inf <= err/scale"""
    d = Xnum.nrows(); mx = max(abs(int(e)) for e in Xnum.entries()) or 1
    sh = mx.bit_length() - EXTRA_BITS
    # Y = round(Xnum * 2^-sh), scale = den * 2^-sh
    if sh <= 0:
        return Xnum, fmpq(den), fmpq(0)
    half = 1 << (sh - 1)
    Y = fmpz_mat(d, d, [((int(e) + half) >> sh) for e in Xnum.entries()])
    return Y, fmpq(den, 1 << sh), fmpq(d, 2)          # each entry off by <= 1/2 unit of Y
def decide(Xnum, den, tau):
    """-1 certified negative eigenvalue of X +- tau, +1 certified X - tau PD, 0 undecided.
    X = Xnum/den; tau >= 0 bounds the spectral norm of S - X."""
    d = Xnum.nrows()
    Y, scale, err = round_mat(Xnum, den)
    m = tau * scale + err                 # margin in Y units (Weyl, ||.||_2 <= ||.||_inf)
    if m == 0:
        m = fmpq(0)
        n_pos = count_above(Y, m);
        if n_pos == d: return 1
        p = fmpq_poly(Y.charpoly().coeffs()); r = p(fmpq_poly([0, 1]))
        # count eigenvalues >= 0: d - (# strictly negative)
        neg = count_above(-Y, fmpq(0))
        return -1 if neg > 0 else 0       # PSD-singular: 0 = boundary
    if count_above(Y, m) == d: return 1
    if count_above(Y, -m) < d: return -1
    return 0

def load():
    raw = pickle.load(open(f'{SCR}/Sbasis_512.pkl', 'rb'))
    S = {}
    for key, mats in raw.items():
        lam = key[0]; d = int(round(len(mats[0]) ** 0.5))
        S[key] = [fmpz_mat(d, d, m) for m in mats]
    return S
S = None; NRM = None; TPOW = None; SAT = None; VAL = {}
def strip_q(mats):
    """divide a t-polynomial matrix by the largest power (1+t)^e = q^e dividing every entry"""
    e = 0
    while True:
        r = mats[0] * 0
        for j, M in enumerate(mats): r += M if j % 2 == 0 else -M
        if not r.is_zero() or len(mats) == 1: break
        R = []; prev = None
        for j, M in enumerate(mats[:-1]):
            prev = M if prev is None else M - prev
            R.append(prev)
        mats = R; e += 1
    return mats, e
def strip_q_scalar(cs):
    e = 0
    while len(cs) > 1 and sum(c if j % 2 == 0 else -c for j, c in enumerate(cs)) == 0:
        R = []; prev = 0
        for c in cs[:-1]: prev = c - prev; R.append(prev)
        cs = R; e += 1
    return cs, e
GDEN = 160; SDEN = 100
def init():
    global S, NRM, TPOW, SAT
    S = load()
    for k in list(S):
        S[k], VAL[k] = strip_q(S[k])
    u, v = t0.p, t0.q
    SAT = {}
    for k, mats in S.items():
        assert len(mats) <= SDEN + 1
        d = mats[0].nrows(); acc = fmpz_mat(d, d)
        for j, M in enumerate(mats): acc += M * (u ** j * v ** (SDEN - j))
        SAT[k] = acc
    from math import isqrt
    def nrm(M):
        e = [int(x) for x in M.entries()]; d = M.nrows()
        inf = max(sum(abs(x) for x in e[i * d:(i + 1) * d]) for i in range(d))
        f2 = sum(x * x for x in e); fro = isqrt(f2) + (0 if isqrt(f2) ** 2 == f2 else 1)
        return min(inf, fro)              # both bound the spectral norm from above
    NRM = {k: [nrm(M) for M in v] for k, v in S.items()}
    TPOW = [fmpq(1)]
    for _ in range(400): TPOW.append(TPOW[-1] * t0)

def run_state(s):
    k3, m = s[:3], s[3:]
    out = {"state": s, "cost": 2 * sum(k3) + 4 * sum(m)}
    al = [scalar_order(strip_q_scalar(alone_t(k))[0]) if k > 0 else (0, 1) for k in k3]
    out["alone"] = al
    G0 = {}; GV = {}
    for abc in product(range(3), repeat=3):
        g = gamma_t(k3, abc)
        G0[abc], GV[abc] = strip_q_scalar(g) if g else ([], 0)
    assert all(len(g) <= GDEN + 1 for g in G0.values())
    blk = {}
    u, v = t0.p, t0.q
    # a state's certification order is the first K at which some component certifies a failure,
    # so once a failure is certified at order c no later component needs a ladder beyond c
    cap = min([K for K, sg in al if sg == -1], default=KMAX)
    for lam in BLOCKS:
        keys = [(lam,) + abc + m for abc in G0]
        tot = {abc: GV[abc] + VAL[(lam,) + abc + m] for abc in G0}
        vmin = min(tot[abc] for abc in G0 if G0[abc])
        G = {}
        for abc in G0:
            p = fmpz_poly(G0[abc]) * fmpz_poly(QT) ** (tot[abc] - vmin) if G0[abc] else fmpz_poly([])
            G[abc] = [int(c) for c in p.coeffs()]
        d = S[keys[0]][0].nrows()
        # tail polynomial coefficients P_l = sum_abc sum_{i+j=l} |gamma_i| n_j
        Lmax = max(len(G[abc]) + len(S[(lam,) + abc + m]) for abc in G)
        Pabs = [0] * Lmax
        for abc in G:
            g = G[abc]; n = NRM[(lam,) + abc + m]
            for i, gi in enumerate(g):
                if gi == 0: continue
                for j, nj in enumerate(n): Pabs[i + j] += abs(gi) * nj
        tailK = [fmpq(0)] * (Lmax + 1)
        acc = fmpq(0)
        for l in range(Lmax - 1, -1, -1):
            tailK[l] = acc                      # sum_{l' > l}
            acc += Pabs[l] * TPOW[l]
        # exact truth at q0: X = sum_abc gamma_abc(t0) * Stilde_abc(t0), common denominator v^DEN
        Xfull = fmpz_mat(d, d)
        for abc in G:
            g = G[abc]
            gnum = sum((gi * u ** i * v ** (GDEN - i) for i, gi in enumerate(g)), fmpz(0))
            if gnum != 0: Xfull += SAT[(lam,) + abc + m] * gnum
        truth = decide(Xfull, v ** (GDEN + SDEN), fmpq(0))
        # truncated ladder
        hist = []
        XK = fmpz_mat(d, d)        # numerator over v^K
        decided_at = None; verdict = 0
        for K in range(cap + 1):
            SK = fmpz_mat(d, d)
            for abc in G:
                g = G[abc]; mats = S[(lam,) + abc + m]
                for i in range(min(K, len(g) - 1) + 1):
                    j = K - i
                    if j < len(mats) and g[i] != 0: SK += mats[j] * g[i]
            XK = XK * v + SK * (u ** K)        # sum_{j<=K} S_j u^j v^{K-j}
            r = decide(XK, v ** K, tailK[K] if K < len(tailK) else fmpq(0))
            hist.append(r)
            if r != 0: decided_at, verdict = K, r; break
        if verdict == -1: cap = min(cap, decided_at)
        blk[str(lam)] = {"order": decided_at, "verdict": verdict, "truth": truth, "ladder": hist}
    out["blocks"] = blk
    return out

if __name__ == "__main__":
    states = [k3 + m for k3 in product(range(7), repeat=3) for m in product(range(1, 4), repeat=2)]
    if len(sys.argv) > 2: states = [tuple(json.loads(sys.argv[2]))]
    t1 = time.time()
    with Pool(4, initializer=init) as pool:
        res = []
        outf = open(f'{HERE}/ladder_K{KMAX}.jsonl', 'a')
        import os
        donef = f'{HERE}/ladder_K{KMAX}.jsonl'
        seen = set()
        for line in open(donef):
            seen.add(tuple(json.loads(line)["state"]))
        states = [s for s in states if s not in seen]
        for i, r in enumerate(pool.imap_unordered(run_state, states, chunksize=4)):
            res.append(r); outf.write(json.dumps(r) + "\n"); outf.flush()
            if i % 200 == 0: print(i, round(time.time() - t1), "s", flush=True)
    json.dump(res, open(f'{HERE}/ladder_K{KMAX}.json', 'w'))
    print("done", len(res), round(time.time() - t1), "s")
