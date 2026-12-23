"""Chain transfer and h-adic certification for the three-particle photon-pair chain.

Owner (2026-11-29): "Do the transfer matrix along the chain"; "nature is linear ... a rule
that may depend on q, executed in linear time"; "need to show ILP constraints stable on these
successive iterations so we can justify accuracy level".  Lean: QOU.Confinement.ChainTransfer.

No float.  q0 is the exact rational of the 50-digit proton pin.
  1. Two-row block characters of H_9 as integer Laurent polynomials in q, from Temperley-Lieb
     link-pattern modules (sigma = q - E, sigma^-1 = q^-1 - E).  Cross-checked at q0 against
     an independent Bratteli path-sum transfer in Young's seminormal form (exact fmpq).
  2. Reading-3 ILP (k in 1..6, m in 1..3, 1944 states): every constraint is an integer Laurent
     polynomial.  Chamber of q0 = gap between consecutive real roots, isolated with arb balls
     at 300 bits (a rigorous enclosure, used one-sidedly: a spurious root only shrinks the chamber).
  3. Progressive (q-1)-adic ladder: at order K a constraint's sign is certified only when the
     truncated sum beats the exact rational tail bound sum_{j>K} |c_j| (q0-1)^j.  Reports the
     first K at which the ILP optimum is certified (every state of cost <= optimum decided).
  4. Markov trace (convention D) cut ranks of the N=3 chain: singular values at 60 dps
     (mpmath; a cross-check, not a proof).
Mathematics only; model units.
"""
from __future__ import annotations

import collections
import sys
import time
from fractions import Fraction
from itertools import product
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in ("tools/pyhecke/python", "tools/qou-substrate/python", "computations/substrate",
           "computations/hecke", "computations", "computations/probes"):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
from flint import arb, ctx, fmpq, fmpq_mat, fmpz_poly  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from y_lambda_su_n import y_lambda_su_n  # noqa: E402

_A, _, _B = Q_50_DIGIT_STR.strip().partition(".")
Q0 = fmpq(int(_A + _B), 10 ** len(_B))
H0 = Q0 - 1 / Q0
class L:
    """q^{-s} * P(q)"""
    __slots__=("P","s")
    def __init__(s_,P,s=0): s_.P=P; s_.s=s
    def _al(a,b):
        if a.s==b.s: return a.P,b.P,a.s
        if a.s<b.s: return a.P*fmpz_poly([0]*(b.s-a.s)+[1]),b.P,b.s
        return a.P,b.P*fmpz_poly([0]*(a.s-b.s)+[1]),a.s
    def __add__(a,b):
        if not isinstance(b,L): b=L(fmpz_poly([b]))
        x,y,s=a._al(b); return L(x+y,s)
    __radd__=__add__
    def __neg__(a): return L(-a.P,a.s)
    def __sub__(a,b): return a+(-b)
    def __mul__(a,b):
        if not isinstance(b,L): b=L(fmpz_poly([b]))
        return L(a.P*b.P,a.s+b.s)
    __rmul__=__mul__
    def ev(a,q):  # exact rational evaluation (Horner)
        cs = a.P.coeffs()
        if not cs: return fmpq(0)
        v = fmpq(int(cs[-1]))
        for c in reversed(cs[:-1]): v = v * q + int(c)
        return v / q**a.s if a.s else v
    def norm(a):
        cs=a.P.coeffs(); k=0
        while k<len(cs) and cs[k]==0: k+=1
        return (fmpz_poly(cs[k:]) if k<len(cs) else fmpz_poly([])), a.s-k
def patterns(n,k):
    """noncrossing link patterns on n points with k arcs and no defect under an arc"""
    res=[]
    def rec(i,stack,pairs,defects_open):
        if i==n:
            if not stack and sum(1 for _ in pairs)==k: res.append(tuple(pairs))
            return
        # open an arc
        if not defects_open: pass
        rec_open = len([p for p in pairs])+len(stack) < k
        if rec_open: rec(i+1,stack+[i],pairs,defects_open)
        if stack: rec(i+1,stack[:-1],pairs+[(stack[-1],i)],defects_open)
        if not stack: rec(i+1,stack,pairs,True)   # defect
    rec(0,[],[],False)
    return [tuple(sorted(p)) for p in res]
def E_act(i,p):
    """E_i on pattern p (tuple of arcs). Returns (coeff_is_delta, newpattern) or None."""
    m={}
    for a,b in p: m[a]=b; m[b]=a
    if m.get(i)==i+1: return ("d",p)
    a=m.get(i); b=m.get(i+1)
    if a is None and b is None: return None
    arcs=[x for x in p if i not in x and i+1 not in x]
    if a is not None and b is not None: arcs+= [tuple(sorted((a,b)))]
    arcs.append((i,i+1))
    return ("1",tuple(sorted(arcs)))
def char(n,k,word):
    """word: list of (g,inv). chi_{(n-k,k)}(word) as Laurent L."""
    P=patterns(n,k); tot=L(fmpz_poly([]))
    for p0 in P:
        vec={p0:ONE}
        for g,inv in reversed(word):     # apply rightmost letter first (left module)
            nv={}
            sc=QI if inv else Q
            for p,c in vec.items():
                nv[p]=nv.get(p,L(fmpz_poly([])))+c*sc
                r=E_act(g,p)
                if r is None: continue
                kind,pp=r
                cc=c*DELTA if kind=="d" else c
                nv[pp]=nv.get(pp,L(fmpz_poly([])))-cc
            vec=nv
        tot=tot+vec.get(p0,L(fmpz_poly([])))
    return tot


Q = L(fmpz_poly([0, 1])); QI = L(fmpz_poly([1]), 1); ONE = L(fmpz_poly([1])); ZERO = L(fmpz_poly([]))
DELTA = Q + QI
BLOCKS = [(9,), (8, 1), (7, 2), (6, 3), (5, 4)]
KS = range(1, 7); MS = range(1, 4)


def Vw(g): return [(g, 0), (g + 1, 1)]          # sigma_g sigma_{g+1}^{-1}
def bondw(i): return Vw(3 * i + 2) + Vw(3 * i + 1)


# ---- independent cross-check: Bratteli path-sum transfer in Young's seminormal form (exact) ----
def _addable(sh):
    out = []
    for r in range(min(len(sh) + 1, 2)):
        if r == len(sh): out.append((r, 0))
        elif r == 0 or sh[r - 1] > sh[r]: out.append((r, sh[r]))
    return out


def _add(sh, cell):
    r, _ = cell; s = list(sh)
    if r == len(s): s.append(1)
    else: s[r] += 1
    return tuple(s)


def _paths(start, n):
    res = [((start,), ())]
    for _ in range(n):
        res = [(s + (_add(s[-1], c),), cs + (c,)) for s, cs in res for c in _addable(s[-1])]
    return res


_CACHE: dict = {}


def _local(start, n):
    if (start, n) in _CACHE: return _CACHE[(start, n)]
    P = _paths(start, n); idx = {p[0]: i for i, p in enumerate(P)}; d = len(P); ops = []
    for t in range(n - 1):
        M = fmpq_mat(d, d)
        for i, (shs, cells) in enumerate(P):
            b1, b2 = cells[t], cells[t + 1]
            rho = (b2[1] - b2[0]) - (b1[1] - b1[0])
            a = H0 / (1 - Q0 ** (-2 * rho)); M[i, i] = a
            if b1[0] != b2[0] and b1[1] != b2[1]:
                ns = list(shs); ns[t + 1] = _add(shs[t], b2); j = idx.get(tuple(ns))
                if j is not None:
                    ap = H0 / (1 - Q0 ** (2 * rho)); M[j, i] = 1 if b1[0] < b2[0] else a * ap + 1
        ops.append(M)
    _CACHE[(start, n)] = (P, ops); return _CACHE[(start, n)]


_WMAT_CACHE: dict = {}


def _wmat(word, start, n, off):
    key = (tuple(word), start, n, off)
    if key in _WMAT_CACHE:
        return _WMAT_CACHE[key]
    P, ops = _local(start, n); d = len(P); M = fmpq_mat(d, d)
    for i in range(d): M[i, i] = 1
    for g, inv in word:
        G = ops[g - off]
        if inv:
            I = fmpq_mat(d, d)
            for i in range(d): I[i, i] = 1
            G = G - H0 * I
        M = M * G
    _WMAT_CACHE[key] = (P, M)
    return P, M


_P_BY_12_CACHE: dict = {}


def _p_by_12(P, key):
    res = _P_BY_12_CACHE.get(key)
    if res is not None:
        return res
    d: dict = {}
    for idx, (s, _) in enumerate(P):
        d.setdefault((s[1], s[2]), []).append((idx, s[3], s[4], s[5]))
    _P_BY_12_CACHE[key] = d
    return d


def _step_transfer(R, word, off):
    R2: dict = {}
    by_kap: dict = {}
    for (k, nu, nup, mu), r in R.items():
        by_kap.setdefault(k, []).append((nu, nup, mu, r))
    for kap, items in by_kap.items():
        P, Y = _wmat(word, kap, 5, off)
        idx_map = _p_by_12(P, (kap, 5))
        for nu, nup, mu, r in items:
            i_list = idx_map.get((nup, mu))
            j_list = idx_map.get((nu, mu))
            if not i_list or not j_list:
                continue
            for i, s3, s4, s5 in i_list:
                for j, s23, s24, s25 in j_list:
                    if s23 != s3 or s25 != s5:
                        continue
                    yij = Y[i, j]
                    if yij == 0:
                        continue
                    key = (s3, s4, s24, s5)
                    R2[key] = R2.get(key, fmpq(0)) + r * yij
    return R2


def chain_chars_pathsum(av, mv):
    """chi_lambda of V0^a0 (V1^a1 B0^m0)(V2^a2 B1^m1)... by a transfer over Bratteli states
    (kappa, nu, nu', mu) at the two-strand overlap of consecutive steps."""
    P, M = _wmat(Vw(0) * av[0], (), 3, 0); R: dict = {}
    for i, (s, _) in enumerate(P):
        for j, (s2, _) in enumerate(P):
            if s[1] == s2[1] and s[3] == s2[3] and M[i, j] != 0:
                k = (s[1], s[2], s2[2], s[3]); R[k] = R.get(k, fmpq(0)) + M[i, j]
    for st in range(1, len(av)):
        word = Vw(3 * st) * av[st] + bondw(st - 1) * mv[st - 1]
        R = _step_transfer(R, word, 3 * st - 2)
    chi: dict = {}
    for (_, nu, nup, mu), r in R.items():
        if nu == nup: chi[mu] = chi.get(mu, fmpq(0)) + r
    return chi


def _apply_tl_word(vec, word, e_cache):
    for g, inv in reversed(word):
        nv = {}
        sc = QI if inv else Q
        for p, c in vec.items():
            nv[p] = nv.get(p, ZERO) + c * sc
            ek = (g, p)
            r = e_cache.get(ek)
            if r is None and ek not in e_cache:
                r = E_act(g, p)
                e_cache[ek] = r
            if r is None:
                continue
            kind, pp = r
            cc = c * DELTA if kind == "d" else c
            nv[pp] = nv.get(pp, ZERO) - cc
        vec = nv
    return vec


def _tl_word_cols(P_list, word, e_cache):
    """Return sparse column map {col_p: {row_p: L}} for left action of `word`."""
    return {p0: _apply_tl_word({p0: ONE}, word, e_cache) for p0 in P_list}


def _tl_matmul(M_left, M_right):
    """Multiply two sparse column-major matrices M_left * M_right."""
    out = {}
    for c_p, col in M_right.items():
        acc = {}
        for mid_p, v_r in col.items():
            for r_p, v_l in M_left[mid_p].items():
                acc[r_p] = acc.get(r_p, ZERO) + v_l * v_r
        out[c_p] = acc
    return out


def _tl_trace_prod(A_cols, B_cols):
    """Exact trace tr(A * B) = sum_{i,j} A[i,j] * B[j,i] for column-major sparse dicts."""
    tot = ZERO
    for i, col_b in B_cols.items():
        for j, b_ji in col_b.items():
            a_ij = A_cols[j].get(i)
            if a_ij is not None:
                tot = tot + a_ij * b_ji
    return tot


def main() -> int:
    t0 = time.time(); ctx.prec = 300
    # 1. basis polynomials + path-sum cross-check (factored along chain stages; exact)
    # 1a. Precompute path-sum transfer states staged by (a) -> (a, b, m0) -> (a, b, c, m0, m1)
    R0 = {}
    for a in range(3):
        P, M = _wmat(Vw(0) * a, (), 3, 0); R: dict = {}
        for i, (s, _) in enumerate(P):
            for j, (s2, _) in enumerate(P):
                if s[1] == s2[1] and s[3] == s2[3] and M[i, j] != 0:
                    k = (s[1], s[2], s2[2], s[3]); R[k] = R.get(k, fmpq(0)) + M[i, j]
        R0[a] = R
    R1 = {}
    for a, b in product(range(3), repeat=2):
        for m0 in MS:
            R1[(a, b, m0)] = _step_transfer(R0[a], Vw(3) * b + bondw(0) * m0, 1)
    ps_all = {}
    for a, b, c in product(range(3), repeat=3):
        for m0, m1 in product(MS, repeat=2):
            R2 = _step_transfer(R1[(a, b, m0)], Vw(6) * c + bondw(1) * m1, 4)
            chi_d: dict = {}
            for (_, nu, nup, mu), r in R2.items():
                if nu == nup: chi_d[mu] = chi_d.get(mu, fmpq(0)) + r
            ps_all[(a, b, c, m0, m1)] = chi_d
    # 1b. Factored exact Temperley-Lieb traces: tr((V0^a V3^b V6^c) * (B0^m0 B1^m1))
    Bp = {}; e_cache: dict = {}
    b1w = bondw(1); b0w = bondw(0); v6w = Vw(6); v3w = Vw(3); v0w = Vw(0)
    for k in range(5):
        lam = BLOCKS[k]
        P_list = patterns(9, k)
        I_cols = {p0: {p0: ONE} for p0 in P_list}
        M_v0 = _tl_word_cols(P_list, v0w, e_cache)
        M_v3 = _tl_word_cols(P_list, v3w, e_cache)
        M_v6 = _tl_word_cols(P_list, v6w, e_cache)
        M_b0 = _tl_word_cols(P_list, b0w, e_cache)
        M_b1 = _tl_word_cols(P_list, b1w, e_cache)
        # 27 matrices A_{a,b,c} = V0^a V3^b V6^c (built by single-word steps)
        A_c = {0: I_cols, 1: M_v6, 2: _tl_matmul(M_v6, M_v6)}
        A_bc = {}
        for c in range(3):
            A_bc[(0, c)] = A_c[c]
            A_bc[(1, c)] = _tl_matmul(M_v3, A_c[c])
            A_bc[(2, c)] = _tl_matmul(M_v3, A_bc[(1, c)])
        A_abc = {}
        for b, c in product(range(3), repeat=2):
            A_abc[(0, b, c)] = A_bc[(b, c)]
            A_abc[(1, b, c)] = _tl_matmul(M_v0, A_bc[(b, c)])
            A_abc[(2, b, c)] = _tl_matmul(M_v0, A_abc[(1, b, c)])
        # 9 matrices B_{m0,m1} = B0^m0 B1^m1
        B_m1 = {1: M_b1}
        B_m1[2] = _tl_matmul(M_b1, M_b1)
        B_m1[3] = _tl_matmul(M_b1, B_m1[2])
        B_m = {}
        for m1 in MS:
            cur = B_m1[m1]
            for m0 in MS:
                cur = _tl_matmul(M_b0, cur)
                B_m[(m0, m1)] = cur
        for a, b, c in product(range(3), repeat=3):
            Aa = A_abc[(a, b, c)]
            for m0, m1 in product(MS, repeat=2):
                Bp[(lam, a, b, c, m0, m1)] = _tl_trace_prod(Aa, B_m[(m0, m1)])
    agree = 0
    for a, b, c in product(range(3), repeat=3):
        for m in product(MS, repeat=2):
            ps = ps_all[(a, b, c) + m]
            for k in range(5):
                lam = BLOCKS[k]
                agree += Bp[(lam, a, b, c) + m].ev(Q0) == ps.get(lam, fmpq(0))
    n_basis = len(Bp)
    print(f"TL polynomials vs path-sum transfer at q0: {agree}/{n_basis}, {time.time()-t0:.0f} s", flush=True)
    assert agree == n_basis
    # 2. state polynomials (factored 3D contraction over l, j, i; exact)
    X = L(fmpz_poly([1, 0, -2, 0, 1]), 2)
    def coeffs(k):
        A, Bc, C = ONE, ZERO, ZERO
        for _ in range(k): A, Bc, C = C, A + X * C, Bc - X * C
        return A, Bc, C
    CO = {k: coeffs(k) for k in range(7)}
    def cheb2(k):
        A, Bc, C = CO[k]; return 2 * A + Bc * (-(ONE + X)) + C * ((ONE + X) * (ONE + X) - 2)
    CHEB = {k: cheb2(k) for k in KS}
    states = [(k0, k1, k2, m0, m1) for k0, k1, k2 in product(KS, repeat=3) for m0, m1 in product(MS, repeat=2)]
    # Stage 1: contract l with CO[k2]
    T1 = {}
    for lam in BLOCKS:
        for m in product(MS, repeat=2):
            for k2 in KS:
                c2 = CO[k2]
                for i, j in product(range(3), repeat=2):
                    T1[(lam, i, j, k2) + m] = (
                        c2[0] * Bp[(lam, i, j, 0) + m]
                        + c2[1] * Bp[(lam, i, j, 1) + m]
                        + c2[2] * Bp[(lam, i, j, 2) + m]
                    )
    # Stage 2: contract j with CO[k1]
    T2 = {}
    for lam in BLOCKS:
        for m in product(MS, repeat=2):
            for k1, k2 in product(KS, repeat=2):
                c1 = CO[k1]
                for i in range(3):
                    T2[(lam, i, k1, k2) + m] = (
                        c1[0] * T1[(lam, i, 0, k2) + m]
                        + c1[1] * T1[(lam, i, 1, k2) + m]
                        + c1[2] * T1[(lam, i, 2, k2) + m]
                    )
    # Stage 3: contract i with CO[k0]
    polys = {}
    for s in states:
        k0, k1, k2, m0, m1 = s
        c0 = CO[k0]
        row = [
            c0[0] * T2[(lam, 0, k1, k2, m0, m1)]
            + c0[1] * T2[(lam, 1, k1, k2, m0, m1)]
            + c0[2] * T2[(lam, 2, k1, k2, m0, m1)]
            for lam in BLOCKS
        ]
        polys[s] = row + [CHEB[k0], CHEB[k1], CHEB[k2]]
    cost = {s: 2 * sum(s[:3]) + 4 * sum(s[3:]) for s in states}
    def ilp(sign):
        feas = [s for s in states if all(sign(P) >= 0 for P in polys[s])]
        c = min(cost[s] for s in feas); return c, sorted(list(s) for s in feas if cost[s] == c), len(feas)
    sgn = lambda v: (v > 0) - (v < 0)
    from flint import arb_poly  # noqa: PLC0415
    Q0b = arb(Q0.p) / arb(Q0.q)
    _norm_cache: dict = {}
    def _norm_p(P):
        key = id(P)
        res = _norm_cache.get(key)
        if res is None:
            res = P.norm()[0]
            _norm_cache[key] = res
        return res
    def _sgn_at(P, q_rat, q_ball, cache):
        p = _norm_p(P)
        k = str(p)
        res = cache.get(k)
        if res is not None: return res
        if p.degree() < 0: res = 0
        else:
            val = arb_poly(p)(q_ball)
            if val > 0: res = 1
            elif val < 0: res = -1
            else: res = sgn(P.ev(q_rat))
        cache[k] = res
        return res
    _s_q0: dict = {}
    ilp_q0 = ilp(lambda P: _sgn_at(P, Q0, Q0b, _s_q0))
    # 3. chamber
    uniq = {}
    for s in states:
        for P in polys[s]:
            p = _norm_p(P)
            if p.degree() > 0: uniq.setdefault(str(p), p)
    def _may_have_root_in(ap, lo_b, hi_b, depth=5):
        mid = (lo_b + hi_b) / 2
        rad = (hi_b - lo_b) / 2
        iv = arb(mid, rad)
        if not ap(iv).contains(0):
            return False
        if depth == 0:
            return True
        return _may_have_root_in(ap, lo_b, mid, depth - 1) or _may_have_root_in(ap, mid, hi_b, depth - 1)
    lo_scan, hi_scan = arb(1), arb(17) / 10
    fac_roots_cache: dict = {}
    roots = []
    for p in uniq.values():
        if not _may_have_root_in(arb_poly(p), lo_scan, hi_scan):
            continue
        for fac, _m in p.factor()[1]:
            f_key = str(fac)
            fr = fac_roots_cache.get(f_key)
            if fr is None:
                if not _may_have_root_in(arb_poly(fac), lo_scan, hi_scan):
                    fr = []
                else:
                    fr = [r[0].real for r in fac.complex_roots()
                          if r[0].imag.contains(0) and r[0].real > 1 and r[0].real < hi_scan]
                fac_roots_cache[f_key] = fr
            roots.extend(fr)
    lo = max((r for r in roots if r < Q0b), key=lambda r: r.mid()); hi = min((r for r in roots if r > Q0b), key=lambda r: r.mid())
    def tofrac(x, up):
        v = x.upper() if up else x.lower(); n = (v * arb(2) ** 200).floor() if up else (v * arb(2) ** 200).ceil()
        return Fraction(int(n.unique_fmpz()), 2 ** 200)
    lf, hf = tofrac(lo, True), tofrac(hi, False); a_, b_, c_, d_ = 0, 1, 1, 0
    while True:
        m_ = Fraction(a_ + c_, b_ + d_)
        if m_ <= lf: a_, b_ = a_ + c_, b_ + d_
        elif m_ >= hf: c_, d_ = a_ + c_, b_ + d_
        else: break
    qstar = fmpq(m_.numerator, m_.denominator)
    qstar_b = arb(qstar.p) / arb(qstar.q)
    _s_qs: dict = {}
    ilp_qs = ilp(lambda P: _sgn_at(P, qstar, qstar_b, _s_qs))
    # 4. (q-1)-adic ladder
    t0q = Q0 - 1; PW = [fmpq(1)]
    for _ in range(200): PW.append(PW[-1] * t0q)
    _tco_cache: dict = {}
    _t_shift = fmpz_poly([1, 1])
    def tco(P):
        p = _norm_p(P)
        k = str(p)
        res = _tco_cache.get(k)
        if res is not None: return res
        cs = p.coeffs()
        if not cs:
            res = ()
        else:
            acc = fmpz_poly([int(cs[-1])])
            for c in reversed(cs[:-1]):
                acc = acc * _t_shift + int(c)
            res = tuple(int(c) for c in acc.coeffs())
        _tco_cache[k] = res
        return res
    memo = {}
    def order_needed(P):
        cs = tco(P)
        if cs in memo: return memo[cs]
        if not cs: memo[cs] = (0, 0); return memo[cs]
        tail = sum((abs(c) * PW[j] for j, c in enumerate(cs)), fmpq(0)); part = fmpq(0)
        for K, c in enumerate(cs):
            part += c * PW[K]; tail -= abs(c) * PW[K]
            if abs(part) > tail or tail == 0: memo[cs] = (K, sgn(part)); return memo[cs]
    need = {s: [order_needed(P) for P in polys[s]] for s in states}
    ilp_germ = ilp(lambda P: (tco(P) and sgn(next(c for c in tco(P) if c))) or 0)
    hist = collections.Counter(k for s in states for k, _ in need[s])
    ladder = []
    for K in range(0, 30):
        st = {}
        for s in states:
            v = [(g if k <= K else None) for k, g in need[s]]
            st[s] = "inf" if any(x == -1 for x in v) else ("feas" if all(x is not None and x >= 0 for x in v) else "open")
        feas = [s for s in states if st[s] == "feas"]
        if not feas: ladder.append({"K": K, "certified": False}); continue
        c = min(cost[s] for s in feas); op = sum(1 for s in states if cost[s] <= c and st[s] == "open")
        ladder.append({"K": K, "ilp_cost": c, "optimum": sorted(list(s) for s in feas if cost[s] == c), "open_at_or_below": op})
        if op == 0: break
    print(f"chamber ({lo.mid().str(20)}, {hi.mid().str(20)}), q* = {qstar}; ladder {ladder}", flush=True)
    assert ilp_q0 == ilp_qs == ilp_germ and ladder[-1]["open_at_or_below"] == 0
    # 5. Markov-trace cut ranks (cross-check, 60 dps)
    with mp.workdps(max(60, mp.mp.dps)):
        y = {tuple(k): v for k, v in y_lambda_su_n(9, mp.mpf(Q_50_DIGIT_STR), 2).items()}
        def m2(v): return mp.mpf(int(v.p)) / mp.mpf(int(v.q))
        ranks = {}
        for m in product(MS, repeat=2):
            for name, cut in (("0|12", 0), ("01|2", 1)):
                M = mp.matrix(3, 9) if cut == 0 else mp.matrix(9, 3)
                for a, b, c in product(range(3), repeat=3):
                    t = sum(y[l] * m2(Bp[(l, a, b, c) + m].ev(Q0)) for l in BLOCKS)
                    if cut == 0: M[a, 3 * b + c] = t
                    else: M[3 * a + b, c] = t
                S = mp.svd_r(M, compute_uv=False)
                ranks[f"{m}{name}"] = {"sv": [mp.nstr(s, 6) for s in S], "rank_at_1e-50": sum(1 for s in S if s > mp.mpf("1e-50"))}
        assert all(v["rank_at_1e-50"] == 2 for v in ranks.values())
        from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
        wb = WitnessBuilder("photon-pair-chain-hadic-probe", engine="python", start_time=t0)
        wb.set_description(
            "Three-particle photon-pair chain: two-row H_9 characters as integer Laurent polynomials "
            "(Temperley-Lieb), cross-checked against a Bratteli path-sum transfer; the reading-3 ILP "
            "chamber of q0, its simplest rational point, the h-adic germ, the progressive (q-1)-adic "
            "certification ladder, and Markov-trace cut ranks. Convention D, proton pin as an exact "
            "rational. Model units. Lean: QOU.Confinement.ChainTransfer.")
        wb.add_parameter("q0", Q_50_DIGIT_STR)
        wb.add_parameter("arithmetic", "exact (fmpz_poly, fmpq); arb 300-bit root balls; mpmath 60 dps for cut ranks only")
        wb.add_data("pathsum_vs_tl_agree", f"{agree}/{n_basis}")
        wb.add_data("n_distinct_switch_polys", len(uniq))
        wb.add_data("n_real_roots_1_to_1p7", len(roots))
        wb.add_data("chamber", {"lo": lo.mid().str(30), "hi": hi.mid().str(30),
                                "roots_below_q0": sum(1 for r in roots if r < Q0b), "q_star": str(qstar)})
        wb.add_data("ilp", {"q0": ilp_q0, "q_star": ilp_qs, "h_adic_germ": ilp_germ})
        wb.add_data("order_histogram", {str(k): v for k, v in sorted(hist.items())})
        wb.add_data("ladder", ladder)
        wb.add_data("markov_cut_ranks", ranks)
        # Record the checks this probe already asserts (qou-srvu).
        wb.add_assertion("tl_polynomials_agree_with_path_sum_at_q0", agree, n_basis)
        wb.add_assertion("ilp_optimum_same_at_q0_qstar_and_h_adic_germ", ilp_q0 == ilp_qs == ilp_germ, True)
        wb.add_assertion("ilp_ladder_leaves_no_open_state", ladder[-1]["open_at_or_below"], 0)
        wb.add_assertion("markov_cut_ranks_all_two", all(v["rank_at_1e-50"] == 2 for v in ranks.values()), True)
        print(f"witness -> {wb.save()}  wall {time.time()-t0:.0f} s")
    return 0


if __name__ == "__main__":
    sys.exit(main())
