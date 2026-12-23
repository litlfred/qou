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
    def ev(a,q):  # exact rational evaluation
        v=fmpq(0)
        for i,c in enumerate(a.P.coeffs()): v+=int(c)*q**i
        return v/q**a.s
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


def _wmat(word, start, n, off):
    P, ops = _local(start, n); d = len(P); M = fmpq_mat(d, d)
    for i in range(d): M[i, i] = 1
    for g, inv in word:
        G = ops[g - off]
        if inv:
            I = fmpq_mat(d, d)
            for i in range(d): I[i, i] = 1
            G = G - H0 * I
        M = M * G
    return P, M


def chain_chars_pathsum(av, mv):
    """chi_lambda of V0^a0 (V1^a1 B0^m0)(V2^a2 B1^m1)... by a transfer over Bratteli states
    (kappa, nu, nu', mu) at the two-strand overlap of consecutive steps."""
    P, M = _wmat(Vw(0) * av[0], (), 3, 0); R: dict = {}
    for i, (s, _) in enumerate(P):
        for j, (s2, _) in enumerate(P):
            if s[1] == s2[1] and s[3] == s2[3] and M[i, j] != 0:
                k = (s[1], s[2], s2[2], s[3]); R[k] = R.get(k, fmpq(0)) + M[i, j]
    for st in range(1, len(av)):
        word = Vw(3 * st) * av[st] + bondw(st - 1) * mv[st - 1]; R2: dict = {}
        for kap in {k[0] for k in R}:
            P, Y = _wmat(word, kap, 5, 3 * st - 2)
            for (k, nu, nup, mu), r in R.items():
                if k != kap: continue
                for i, (s, _) in enumerate(P):
                    if s[1] != nup or s[2] != mu: continue
                    for j, (s2, _) in enumerate(P):
                        if s2[1] != nu or s2[2] != mu or s2[3] != s[3] or s2[5] != s[5]: continue
                        if Y[i, j] == 0: continue
                        key = (s[3], s[4], s2[4], s[5]); R2[key] = R2.get(key, fmpq(0)) + r * Y[i, j]
        R = R2
    chi: dict = {}
    for (_, nu, nup, mu), r in R.items():
        if nu == nup: chi[mu] = chi.get(mu, fmpq(0)) + r
    return chi


def main() -> int:
    t0 = time.time(); ctx.prec = 300
    # 1. basis polynomials + path-sum cross-check
    Bp = {}; agree = 0
    for a, b, c in product(range(3), repeat=3):
        for m in product(MS, repeat=2):
            w = Vw(0) * a + Vw(3) * b + Vw(6) * c + bondw(0) * m[0] + bondw(1) * m[1]
            ps = chain_chars_pathsum([a, b, c], list(m))
            for k in range(5):
                lam = BLOCKS[k]; Pk = char(9, k, w); Bp[(lam, a, b, c) + m] = Pk
                agree += Pk.ev(Q0) == ps.get(lam, fmpq(0))
    n_basis = len(Bp)
    print(f"TL polynomials vs path-sum transfer at q0: {agree}/{n_basis}, {time.time()-t0:.0f} s", flush=True)
    assert agree == n_basis
    # 2. state polynomials
    X = L(fmpz_poly([1, 0, -2, 0, 1]), 2)
    def coeffs(k):
        A, Bc, C = ONE, ZERO, ZERO
        for _ in range(k): A, Bc, C = C, A + X * C, Bc - X * C
        return A, Bc, C
    CO = {k: coeffs(k) for k in range(7)}
    def cheb2(k):
        A, Bc, C = CO[k]; return 2 * A + Bc * (-(ONE + X)) + C * ((ONE + X) * (ONE + X) - 2)
    states = [(k0, k1, k2, m0, m1) for k0, k1, k2 in product(KS, repeat=3) for m0, m1 in product(MS, repeat=2)]
    polys = {}
    for s in states:
        a3 = [CO[ki] for ki in s[:3]]; row = []
        for lam in BLOCKS:
            P = ZERO
            for i, j, l in product(range(3), repeat=3): P = P + a3[0][i] * a3[1][j] * a3[2][l] * Bp[(lam, i, j, l) + s[3:]]
            row.append(P)
        polys[s] = row + [cheb2(ki) for ki in s[:3]]
    cost = {s: 2 * sum(s[:3]) + 4 * sum(s[3:]) for s in states}
    def ilp(sign):
        feas = [s for s in states if all(sign(P) >= 0 for P in polys[s])]
        c = min(cost[s] for s in feas); return c, sorted(list(s) for s in feas if cost[s] == c), len(feas)
    sgn = lambda v: (v > 0) - (v < 0)
    ilp_q0 = ilp(lambda P: sgn(P.ev(Q0)))
    # 3. chamber
    uniq = {}
    for s in states:
        for P in polys[s]:
            p, _ = P.norm()
            if p.degree() > 0: uniq.setdefault(str(p), p)
    roots = []
    for p in uniq.values():
        for fac, _m in p.factor()[1]:
            for r in fac.complex_roots():
                if r[0].imag.contains(0) and r[0].real > 1 and r[0].real < arb(17) / 10: roots.append(r[0].real)
    Q0b = arb(Q0.p) / arb(Q0.q)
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
    ilp_qs = ilp(lambda P: sgn(P.ev(qstar)))
    # 4. (q-1)-adic ladder
    t0q = Q0 - 1; PW = [fmpq(1)]
    for _ in range(200): PW.append(PW[-1] * t0q)
    def tco(P):
        p, _ = P.norm(); t = fmpz_poly([1, 1]); acc = fmpz_poly([]); pw = fmpz_poly([1])
        for c in p.coeffs(): acc += int(c) * pw; pw *= t
        return [int(c) for c in acc.coeffs()]
    memo = {}
    def order_needed(P):
        cs = tuple(tco(P))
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
    mp.mp.dps = 60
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
