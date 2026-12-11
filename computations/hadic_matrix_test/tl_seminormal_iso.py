"""Exact proof of hypothesis H-TL at the rational pin q0 (no floating point).

For each two-row block lambda = (9-k, k), k = 0..4, this script constructs an explicit
invertible matrix U over Q with

    sigma_g^TL  U  =  U  sigma_g^SN          for every generator g = 1..8,

where sigma^TL = q - E_g is the Temperley-Lieb link-pattern action used by build_basis.py
and sigma^SN is the corpus's natural (asymmetric) Hoefsmit seminormal form
(computations/derived_chi_catalogue_matrix_m.py::seminormal_matrices_qrat, the asymmetric
form of tools/hecke-engine seminormal.rs).  It then checks that the pulled-back meander
form G' = U^T G U is diagonal, positive and sigma^SN-invariant.

Consequence (the congruence step of the matrix test, now an identity, not a hypothesis):
for every word W,  U^T (G W_TL + W_TL^T G) U = G' W_SN + W_SN^T G',  and G' is the
diagonal metric whose square root conjugates the natural form into the orthogonal
(symmetric b, b) form.  Hence PSD of the link-pattern symmetric part is equivalent to PSD
of the orthogonal symmetric part, block by block, at q0.

U is built from Jucys-Murphy data: u_T0 is a projected joint eigenvector of
L_{j+1} = sigma_j L_j sigma_j for the first tableau, and the other columns follow from the
2x2 seminormal blocks along the s_k-move graph.  How U is found does not matter; the
asserted identities are the proof."""
import os, sys
from flint import fmpq, fmpq_mat
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..'))
from tlpoly import patterns, E_act
from derived_chi_catalogue_matrix_m import standard_young_tableaux

Q50 = "1.1099785827513808075916690956107688798744991218736"   # Q_50_DIGIT_STR at qou 9110e4a
a_, _, b_ = Q50.partition('.'); q = fmpq(int(a_ + b_), 10 ** len(b_)); qi = 1 / q
delta = q + qi; h = q - qi
N = 9

def eye(d):
    M = fmpq_mat(d, d)
    for i in range(d): M[i, i] = 1
    return M

def tl_sigma(P):
    idx = {p: i for i, p in enumerate(P)}; d = len(P); out = []
    for g in range(N - 1):
        M = eye(d) * q
        for j, p in enumerate(P):
            r = E_act(g, p)
            if r is None: continue
            kind, pp = r
            M[idx[pp], j] -= delta if kind == "d" else 1
        out.append(M)
    return out

def tl_gram(P, n):
    d = len(P); G = fmpq_mat(d, d)
    for i, a in enumerate(P):
        for j, b in enumerate(P):
            par = list(range(n))
            def f(x):
                while par[x] != x: par[x] = par[par[x]]; x = par[x]
                return x
            deg = [0] * n
            for (u, v) in list(a) + list(b):
                par[f(u)] = f(v); deg[u] += 1; deg[v] += 1
            da = set(range(n)) - {x for e in a for x in e}
            db = set(range(n)) - {x for e in b for x in e}
            comps = {}
            for x in range(n): comps.setdefault(f(x), []).append(x)
            ok = True; loops = 0
            for c in comps.values():
                ends = [x for x in c if deg[x] < 2]
                if not ends: loops += 1; continue
                if len(c) == 1 and deg[c[0]] == 0: continue
                tops = sum(1 for x in ends if x in da); bots = sum(1 for x in ends if x in db)
                if tops != 1 or bots != 1: ok = False; break
            if ok: G[i, j] = delta ** loops
    return G

content = lambda cell: cell[1] - cell[0]

def sn_sigma(shape):
    T = standard_young_tableaux(shape); idx = {t: i for i, t in enumerate(T)}; d = len(T)
    out = []; pairs = []
    for k in range(1, N):
        M = fmpq_mat(d, d); done = [False] * d; pk = []
        for i in range(d):
            if done[i]: continue
            rho = content(T[i][k]) - content(T[i][k - 1])
            a = h / (1 - q ** (-2 * rho))
            sw = list(T[i]); sw[k - 1], sw[k] = sw[k], sw[k - 1]
            j = idx.get(tuple(sw))
            if j is None:
                M[i, i] = a; done[i] = True; continue
            ap = h / (1 - q ** (2 * rho)); bsq = a * ap + 1
            lo, hi = (i, j) if i < j else (j, i)
            alo, ahi = (a, ap) if i < j else (ap, a)
            M[lo, lo] = alo; M[lo, hi] = 1; M[hi, lo] = bsq; M[hi, hi] = ahi
            done[lo] = done[hi] = True; pk.append((lo, hi, alo, ahi, bsq))
        out.append(M); pairs.append(pk)
    return T, out, pairs

def col(M, j): return [M[i, j] for i in range(M.nrows())]
def mv(M, v): return [sum((M[i, j] * v[j] for j in range(len(v)) if v[j] != 0), fmpq(0)) for i in range(M.nrows())]

def check_block(k):
    shape = (N - k, k) if k else (N,)
    P = patterns(N, k); d = len(P)
    S_tl = tl_sigma(P); G = tl_gram(P, N)
    T, S_sn, pairs = sn_sigma(shape)
    assert len(T) == d
    I = eye(d)
    # Jucys-Murphy elements in the TL module
    Ls = [I]
    for g in range(N - 1): Ls.append(S_tl[g] * Ls[-1] * S_tl[g])
    # projected joint eigenvector for tableau 0: L_{j} has eigenvalue q^{2 c_T(j)}
    v = [fmpq(1)] * d
    for j in range(1, N):
        c0 = content(T[0][j])
        for c in sorted({content(t[j]) for t in T}):       # the eigenvalues of L_j that occur
            if c != c0:
                v = [x - (q ** (2 * c)) * y for x, y in zip(mv(Ls[j], v), v)]
                piv = next((x for x in v if x != 0), None)
                if piv is not None: v = [x / piv for x in v]   # rescale: keeps sizes bounded
    assert any(x != 0 for x in v), "projected vector vanished"
    for j in range(1, N):                                      # v is a joint eigenvector
        assert mv(Ls[j], v) == [(q ** (2 * content(T[0][j]))) * x for x in v], "not a JM eigenvector"
    cols = {0: v}; frontier = [0]
    while frontier:
        nf = []
        for t in frontier:
            for g, pk in enumerate(pairs):
                for lo, hi, alo, ahi, bsq in pk:
                    if t == lo and hi not in cols:
                        cols[hi] = [(x - alo * y) / bsq for x, y in zip(mv(S_tl[g], cols[lo]), cols[lo])]; nf.append(hi)
                    elif t == hi and lo not in cols:
                        cols[lo] = [x - ahi * y for x, y in zip(mv(S_tl[g], cols[hi]), cols[hi])]; nf.append(lo)
        frontier = nf
    assert len(cols) == d, "s_k-move graph not connected"
    U = fmpq_mat(d, d)
    for j, cv in cols.items():
        for i in range(d): U[i, j] = cv[i]
    assert U.rank() == d, "U singular"
    for g in range(N - 1):
        assert S_tl[g] * U == U * S_sn[g], f"intertwining fails at generator {g + 1}"
    Gp = U.transpose() * G * U
    for i in range(d):
        for j in range(d):
            if i != j: assert Gp[i, j] == 0, "pulled-back form not diagonal"
        assert Gp[i, i] > 0, "pulled-back form not positive"
    for g in range(N - 1):
        assert S_sn[g].transpose() * Gp == Gp * S_sn[g], "pulled-back form not invariant"
    # the corpus metric: D_hi / D_lo = 1 / b^2 on every 2x2 block (forced by invariance)
    for pk in pairs:
        for lo, hi, alo, ahi, bsq in pk:
            assert Gp[hi, hi] * bsq == Gp[lo, lo]
            assert bsq > 0
    return shape, d

def crosscheck_corpus(k):
    """sn_sigma reproduces the corpus's own sympy construction exactly at q0 (small blocks)."""
    import sympy as sp
    from derived_chi_catalogue_matrix_m import seminormal_matrices_qrat
    shape = (N - k, k) if k else (N,)
    x = sp.Symbol('q'); qq = sp.Rational(int(a_ + b_), 10 ** len(b_))
    ref = seminormal_matrices_qrat(shape, x)
    _, mine, _ = sn_sigma(shape)
    for g, (R, M) in enumerate(zip(ref, mine)):
        Rq = R.subs(x, qq)
        for i in range(M.nrows()):
            for j in range(M.ncols()):
                e = sp.Rational(Rq[i, j]); assert fmpq(int(e.p), int(e.q)) == M[i, j], (shape, g, i, j)

if __name__ == "__main__":
    for k in range(3):
        crosscheck_corpus(k)
    print("seminormal construction agrees with derived_chi_catalogue_matrix_m.seminormal_matrices_qrat at q0 on (9), (8,1), (7,2)")
    for k in range(5):
        shape, d = check_block(k)
        print(f"block {shape} dim {d}: U invertible, sigma^TL U = U sigma^SN for g = 1..8, "
              f"U^T G U diagonal positive invariant", flush=True)
    print("H-TL holds at q0 on all five blocks (exact).")
