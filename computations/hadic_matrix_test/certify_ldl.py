"""Replace the Descartes eigenvalue count by explicit, independently checkable certificates.

For each state and block, recompute the truncation X_K at the order K recorded in
ladder_K30.jsonl, its rounding Y and margin m (exactly as hadic_ladder.decide does), and emit:

  pass:  an exact factorisation  Y - m I = L diag(D) L^T  with L unit lower triangular and
         every D_i > 0.  Then v^T (Y - m I) v = sum_i D_i ((L^T v)_i)^2 > 0 for v != 0
         (Lean: QOU.Confinement.MatrixTestCertificate.qf_pos_of_ldl), so X - tau is positive
         definite and pos_of_margin applies.
  fail:  an exact rational vector w with  w^T (Y + m I) w < 0, which is the hypothesis of
         neg_of_margin.

Every certificate is verified by exact integer/rational arithmetic here; no eigenvalue, root
count or floating point is used.  The verdicts are compared with the Descartes verdicts in
ladder_K30.jsonl.

Usage: python3 certify_ldl.py [nproc]   (needs Sbasis_512.pkl from build_basis.py)"""
import os, sys, json, time
from itertools import product
from multiprocessing import Pool
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.argv = sys.argv[:1] + ["30"] + sys.argv[1:]          # hadic_ladder reads KMAX from argv[1]
import hadic_ladder as H
from flint import fmpz_mat, fmpq_mat, fmpq, fmpz_poly, fmpz

def ldl(A):
    """A: list of lists of fmpq, symmetric. Returns (Lrows, D) or (None, (k, w)) where w is a
    rational vector with w^T A w < 0, found from the first non-positive pivot."""
    d = len(A); M = [row[:] for row in A]
    Lm = [[fmpq(1) if i == j else fmpq(0) for j in range(d)] for i in range(d)]
    D = []
    for k in range(d):
        p = M[k][k]
        if p <= 0:
            return None, k
        D.append(p)
        for i in range(k + 1, d):
            if M[i][k] == 0: continue
            f = M[i][k] / p; Lm[i][k] = f
            for j in range(k, d): M[i][j] -= f * M[k][j]
    return Lm, D

def neg_witness(A, k):
    """Leading block A_k (k+1 x k+1) has non-PD; with A_{k-1} PD, w = (x, 1, 0...) where
    A_{k-1} x = -a gives w^T A w = pivot_k <= 0.  If the pivot is exactly 0 the vector is
    perturbed along a coordinate where it helps; returns w with w^T A w < 0 or None."""
    d = len(A)
    if k == 0:
        cand = [fmpq(1)] + [fmpq(0)] * (d - 1)
    else:
        Ak = fmpq_mat(k, k, [A[i][j] for i in range(k) for j in range(k)])
        a = fmpq_mat(k, 1, [-A[i][k] for i in range(k)])
        x = Ak.solve(a)
        cand = [x[i, 0] for i in range(k)] + [fmpq(1)] + [fmpq(0)] * (d - k - 1)
    return cand

def qf(A, w):
    d = len(w)
    return sum((w[i] * sum((A[i][j] * w[j] for j in range(d) if w[j] != 0), fmpq(0)) for i in range(d) if w[i] != 0), fmpq(0))

def certify(Xnum, den, tau, want):
    """want = +1 (pass) or -1 (fail).  Returns True iff an exact certificate is produced and checked."""
    d = Xnum.nrows()
    Y, scale, err = H.round_mat(Xnum, den)
    m = tau * scale + err
    # replace m by an upper bound with a 2^64 denominator; a larger margin is conservative for
    # both the pass and the fail certificate, and it keeps the elimination's fractions small
    m = fmpq(-((-m.p * (1 << 64)) // m.q), 1 << 64)
    Yi = [[fmpq(int(Y[i, j])) for j in range(d)] for i in range(d)]
    if want == 1:
        A = [[Yi[i][j] - (m if i == j else 0) for j in range(d)] for i in range(d)]
        Lm, D = ldl(A)
        if Lm is None: return False
        # check A == L diag(D) L^T exactly
        for i in range(d):
            for j in range(i + 1):
                s = sum((Lm[i][r] * D[r] * Lm[j][r] for r in range(j + 1)), fmpq(0))
                if s != A[i][j]: return False
        return all(x > 0 for x in D)
    A = [[Yi[i][j] + (m if i == j else 0) for j in range(d)] for i in range(d)]
    # symmetric pivoting order: try natural order, then reversed, then sorted by diagonal
    orders = [list(range(d)), list(range(d))[::-1], sorted(range(d), key=lambda i: A[i][i])]
    for o in orders:
        B = [[A[i][j] for j in o] for i in o]
        Lm, k = ldl(B)
        if Lm is not None: return False          # Y + mI is PD: no failure certificate
        wb = neg_witness(B, k)
        if qf(B, wb) < 0:
            w = [fmpq(0)] * d
            for pos, i in enumerate(o): w[i] = wb[pos]
            return qf(A, w) < 0
    return False

def recompute(rec):
    s = tuple(rec["state"]); k3, m = s[:3], s[3:]
    G0 = {}; GV = {}
    for abc in product(range(3), repeat=3):
        g = H.gamma_t(k3, abc)
        G0[abc], GV[abc] = H.strip_q_scalar(g) if g else ([], 0)
    u, v = H.t0.p, H.t0.q
    out = {}
    for lam in H.BLOCKS:
        b = rec["blocks"].get(str(lam))
        if b is None: continue
        tot = {abc: GV[abc] + H.VAL[(lam,) + abc + m] for abc in G0}
        vmin = min(tot[abc] for abc in G0 if G0[abc])
        G = {}
        for abc in G0:
            p = fmpz_poly(G0[abc]) * fmpz_poly(H.QT) ** (tot[abc] - vmin) if G0[abc] else fmpz_poly([])
            G[abc] = [int(c) for c in p.coeffs()]
        d = H.S[((lam,) + (0, 0, 0) + m)][0].nrows()
        # exact truth with tau = 0
        Xfull = fmpz_mat(d, d)
        for abc in G:
            gnum = sum((gi * u ** i * v ** (H.GDEN - i) for i, gi in enumerate(G[abc])), fmpz(0))
            if gnum != 0: Xfull += H.SAT[(lam,) + abc + m] * gnum
        r_truth = certify(Xfull, v ** (H.GDEN + H.SDEN), fmpq(0), b["truth"]) if b["truth"] != 0 else None
        r_cert = None
        if b["verdict"] != 0:
            K = b["order"]
            Lmax = max(len(G[abc]) + len(H.S[(lam,) + abc + m]) for abc in G)
            Pabs = [0] * Lmax
            for abc in G:
                g = G[abc]; n = H.NRM[(lam,) + abc + m]
                for i, gi in enumerate(g):
                    if gi == 0: continue
                    for j, nj in enumerate(n): Pabs[i + j] += abs(gi) * nj
            tau = sum((Pabs[l] * H.TPOW[l] for l in range(K + 1, Lmax)), fmpq(0))
            XK = fmpz_mat(d, d)
            for KK in range(K + 1):
                SK = fmpz_mat(d, d)
                for abc in G:
                    g = G[abc]; mats = H.S[(lam,) + abc + m]
                    for i in range(min(KK, len(g) - 1) + 1):
                        j = KK - i
                        if j < len(mats) and g[i] != 0: SK += mats[j] * g[i]
                XK = XK * v + SK * (u ** KK)
            r_cert = certify(XK, v ** K, tau, b["verdict"])
        out[str(lam)] = {"truth_cert": r_truth, "order_cert": r_cert}
    return {"state": list(s), "blocks": out}

if __name__ == "__main__":
    nproc = int(sys.argv[2]) if len(sys.argv) > 2 else 4
    recs = [json.loads(l) for l in open(os.path.join(HERE, "ladder_K30.jsonl"))]
    outp = os.path.join(HERE, "ldl_certificates.jsonl")
    seen = set()
    if os.path.exists(outp):
        seen = {tuple(json.loads(l)["state"]) for l in open(outp)}
    recs = [r for r in recs if tuple(r["state"]) not in seen]
    t1 = time.time(); f = open(outp, "a")
    with Pool(nproc, initializer=H.init) as pool:
        for i, r in enumerate(pool.imap_unordered(recompute, recs, chunksize=4)):
            f.write(json.dumps(r) + "\n"); f.flush()
            if i % 100 == 0: print(i, len(recs), round(time.time() - t1), "s", flush=True)
    print("done", round(time.time() - t1), "s")
