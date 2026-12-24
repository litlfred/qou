"""Exact transfer-matrix evaluation of the engine's M functional (lowest-spin weight) -- no d x d sums.

The word is W = J.N with N = prod_i N_i (gens 3i,3i+1) and J = prod_i J_i (gens 3i+2,3i+3).  Each
generator changes one path label given its two neighbours, so every block N_i, J_i is a small matrix on the
two labels it changes with the labels either side as fixed context, and the blocks of one layer commute.
Hence  tr W = tr(J N)  and  ||W||_F^2 = tr(W^T W) = tr((J^T J)(N N^T)), both sums over pairs of paths with
purely local factors, evaluated by a sweep along the path (state = last 4 label pairs).  Cost is polynomial in n,
not d^2.  Same Arb arithmetic and the same local entries as sparse_lowspin_engine.py (imported), so the
results are comparable digit for digit.  No AME value."""
import sys, os, time, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sparse_lowspin_engine as E
from flint import ctx, arb
import mpmath as mp
from qou_substrate.exact import ball_to_mpf
from qou_substrate.witness import _mpf_strict_json_default as _j

def build(S):
    _tri, qint, sixj, lam1, one, zero = S["_tri"], S["_qint"], S["_sixj"], S["_lam1"], S["_one"], S["_zero"]
    bfr = S["_b"]
    vc = {}
    def v(a, e, jr, e2, sign):
        k = (a, e, jr, e2, sign)
        if k not in vc:
            val = zero
            for c in (0, 2):
                if not _tri(a, c, jr): continue
                ph = -one if ((a + 2 + jr) // 2) % 2 else one
                u1 = ph * (qint(e2 + 1) * qint(c + 1)).sqrt() * sixj(a, 1, e2, 1, jr, c)
                u0 = ph * (qint(e + 1) * qint(c + 1)).sqrt() * sixj(a, 1, e, 1, jr, c)
                val += u1 * lam1(c, sign) * u0
            vc[k] = val
        return vc[k]
    def gen(a, e, jr, sign):   # label e (between a and jr) -> list of (e2, value incl. scale)
        sc = bfr if sign == 1 else 1 / bfr
        out = []
        for e2 in range(abs(a - 1), a + 2, 2):
            if not _tri(e2, 1, jr): continue
            val = v(a, e, jr, e2, sign)
            if not val.is_zero(): out.append((e2, sc * val))
        return out
    mc = {}
    def block(g, a, c, nmax):
        """matrix M[old][new] for ((g,+),(g+1,-))^3 on window (x,y)=(p[g],p[g+1]), contexts a=p[g-1] (None if g=0), c=p[g+2]."""
        key = (g, a, c)
        if key in mc: return mc[key]
        states = []
        for x in ([1] if g == 0 else [x for x in (a - 1, a + 1) if x >= 0]):
            for y in (x - 1, x + 1):
                if y < 0 or abs(y - c) != 1: continue
                states.append((x, y))
        M = {}
        for st in states:
            vec = {st: one}
            for _ in range(3):
                for sign, which in ((1, 0), (-1, 1)):
                    nv = {}
                    for (x, y), val in vec.items():
                        if which == 0:
                            if g == 0:
                                sc = bfr if sign == 1 else 1 / bfr
                                nl = [(x, sc * lam1(y, sign))]
                                nl = [(x2, w) for x2, w in nl]
                                outs = [((x, y), nl[0][1])]
                            else:
                                outs = [((x2, y), w) for x2, w in gen(a, x, y, sign)]
                        else:
                            outs = [((x, y2), w) for y2, w in gen(x, y, c, sign)]
                        for ns_, w in outs:
                            nv[ns_] = nv[ns_] + val * w if ns_ in nv else val * w
                    vec = nv
            M[st] = vec
        mc[key] = M
        return M
    return block

def small_mats(M):   # transpose and products as dicts old->{new:val}
    T = {}
    for o, row in M.items():
        for nw, val in row.items(): T.setdefault(nw, {})[o] = val
    return T

def mm(A, B):   # (A then B): result[o][n] = sum_k A[o][k] B[k][n]
    R = {}
    for o, row in A.items():
        for k, v1 in row.items():
            for n_, v2 in B.get(k, {}).items():
                R.setdefault(o, {})[n_] = R.get(o, {}).get(n_, 0) + v1 * v2 if n_ in R.get(o, {}) else v1 * v2
    return R

def tr_pair(S, n, kind, jfin=None):
    """kind 'tr': tr(J N);  kind 'fro': tr((J^T J)(N N^T)).  Returns Arb."""
    block = build(S)
    m = n // 3
    Nb = [3 * i for i in range(m)]; Jb = [3 * i + 2 for i in range(m - 1)]
    jmin = n % 2 if jfin is None else jfin
    SN = set(); SJ = set()
    for g in Nb: SN |= {g, g + 1}
    for g in Jb: SJ |= {g, g + 1}
    def Amat(g, a, c):   # layer A = J (tr) or J^T J (fro); returns old->{new:val}, acting as A[new|old]
        M = block(g, a, c, n)
        if kind == "tr": return M
        # G = J^T J : G[p|q] = sum_k J[k|p] J[k|q]; as old->{new} (old=q, new=p)
        T = small_mats(M)           # T[new_J][old_J]: row index k -> {p..}
        # J as old->{new}: M[q][k]; J^T: k->{p}: T[?]
        # G[q][p] = sum_k M[q][k] * M[p][k]
        G = {}
        for q, rq in M.items():
            for p, rp in M.items():
                s = None
                for k, v1 in rq.items():
                    v2 = rp.get(k)
                    if v2 is not None: s = v1 * v2 if s is None else s + v1 * v2
                if s is not None: G.setdefault(q, {})[p] = s
        return G
    def Bmat(g, a, c):   # B[q|p] as old(p)->{new(q)}: N (tr) or H = N N^T: H[q|p] = sum_k N[q|k] N[p|k]
        M = block(g, a, c, n)
        if kind == "tr": return M
        H = {}
        for p, rp in M.items():
            pass
        # H[p][q] = sum_k Nrow: N[q|k]=M[k][q]; N[p|k]=M[k][p]
        for k, rk in M.items():
            for p, v1 in rk.items():
                for q, v2 in rk.items():
                    H.setdefault(p, {})
                    H[p][q] = H[p][q] + v1 * v2 if q in H[p] else v1 * v2
        return H
    A_is, B_is = Jb, Nb
    if kind == "tr": pass
    # factors keyed by last position g+2
    facs = {}
    for g in A_is: facs.setdefault(g + 2, []).append(("A", g))
    for g in B_is: facs.setdefault(g + 2, []).append(("B", g))
    SA, SB = SJ, SN
    cA, cB = {}, {}
    def Aget(g, a, c):
        k = (g, a, c)
        if k not in cA: cA[k] = Amat(g, a, c)
        return cA[k]
    def Bget(g, a, c):
        k = (g, a, c)
        if k not in cB: cB[k] = Bmat(g, a, c)
        return cB[k]
    zero = arb(0)
    # state: tuple of last 4 (p,q) pairs, value Arb
    states = {((1, 1),): arb(1)}
    for k in range(1, n):
        new = {}
        for st, val in states.items():
            pk, qk = st[-1]
            for p in (pk - 1, pk + 1):
                if p < 0: continue
                for q in (qk - 1, qk + 1):
                    if q < 0: continue
                    if k == n - 1 and not (p == jmin and q == jmin): continue
                    if (k not in SA or k not in SB) and p != q: continue
                    # positions inside only one of SA,SB: p=q forced by the other layer being identity there
                    w = val
                    win = (st + ((p, q),))[-4:]
                    ok = True
                    for kind_, g in facs.get(k, []):
                        # window positions g-1..g+2 (g=0: 0..2)
                        pos0 = g - 1 if g >= 1 else 0
                        full = (st + ((p, q),))
                        pairs = {kk: full[kk - (k - len(full) + 1)] for kk in range(max(pos0, k - len(full) + 1), k + 1)}
                        if g >= 1:
                            (pa, qa) = pairs[g - 1]
                            if pa != qa: ok = False; break
                            a = pa
                        else: a = None
                        (pc, qc) = pairs[g + 2]
                        if pc != qc: ok = False; break
                        c = pc
                        (px, qx), (py, qy) = pairs[g], pairs[g + 1]
                        if kind_ == "A":
                            Mx = Aget(g, a, c); f = Mx.get((qx, qy), {}).get((px, py))   # A[p|q]
                        else:
                            Mx = Bget(g, a, c); f = Mx.get((px, py), {}).get((qx, qy))   # B[q|p]
                        if f is None: ok = False; break
                        w = w * f
                    if not ok: continue
                    nst = (st + ((p, q),))[-4:] if len(st) >= 4 else st + ((p, q),)
                    new[nst] = new[nst] + w if nst in new else w
        states = new
    tot = zero
    for v in states.values(): tot += v
    return tot

def count_paths(n, jfin=None):
    jmin = n % 2 if jfin is None else jfin; cur = {1: 1}
    for k in range(1, n):
        nx = {}
        for j, c in cur.items():
            for jj in (j - 1, j + 1):
                if jj >= 0: nx[jj] = nx.get(jj, 0) + c
        cur = nx
    return cur.get(jmin, 0)

def M_of(S, m):
    n = 3 * m; afr = S["_a"]
    d = count_paths(n)
    diag = tr_pair(S, n, "tr"); sq = tr_pair(S, n, "fro")
    tr_w = afr ** n * diag; tr_dw = afr ** (2 * n) * sq
    r_val = arb(d) * tr_dw / (tr_w * tr_w)
    return S["_ftower"](1 / r_val) - S["_f1"], d

def M_markov(S, m):
    """All-sector Markov weight [j+1]_q (the engine's markov_fn), same sum as eval_word_m1."""
    n = 3 * m; afr = S["_a"]; qint = S["_qint"]
    one_sum = tw = tdw = arb(0)
    for j in range(n % 2, n + 1, 2):
        d = count_paths(n, j)
        if d == 0: continue
        wj = qint(j + 1)
        one_sum += wj * d
        tw += wj * afr ** n * tr_pair(S, n, "tr", j)
        tdw += wj * afr ** (2 * n) * tr_pair(S, n, "fro", j)
    r_val = one_sum * tdw / (tw * tw)
    return S["_ftower"](1 / r_val) - S["_f1"]

if __name__ == "__main__":
    if sys.argv[1] == "markov":
        ms = [int(x) for x in sys.argv[2:]]
        with ctx.workprec(E.PREC):
            S = E.ns["_k2_slot1_balls"](E.qf); res = {}
            for m in ms:
                t = time.time(); res[m] = M_markov(S, m)
                print(f"M1markov(chain{m}) n={3*m} {time.time()-t:.1f}s {ball_to_mpf(res[m], 30)}", flush=True)
            json.dump({str(k): mp.nstr(ball_to_mpf(v, 40), 25) for k, v in res.items()},
                      open(os.path.join(E.HERE, "transfer_M1markov_%s_dps%d.json" % ("_".join(map(str, ms)), E.DPS)), "w"), default=_j)
        sys.exit()
    ms = [int(x) for x in sys.argv[1:]]
    with ctx.workprec(E.PREC):
        S = E.ns["_k2_slot1_balls"](E.qf)
        res = {}
        for m in ms:
            t = time.time(); val, d = M_of(S, m); res[m] = val
            print(f"M(chain{m}) n={3*m} d={d} {time.time()-t:.1f}s  {ball_to_mpf(val, 30)}", flush=True)
        json.dump({str(k): mp.nstr(ball_to_mpf(v, 40), 25) for k, v in res.items()},
                  open(os.path.join(E.HERE, "transfer_M_values_%s_dps%d.json" % ("_".join(map(str, ms)), E.DPS)), "w"), default=_j)
