#!/usr/bin/env python3
"""Exact Jordan structure of the weaving transfer matrix at roots of unity (bean qou-pc7n, round 2).

M = transfer matrix of V0 = s0 s1^-1 (PERIOD of weaving_kashaev_probe.py) on the 3-strand
states reachable from S0 = {(0,r1,r2)}; <W(3,m)>_N = sum_{s in S0} clos(s) (M^m)[s,s]
(m = 2: 4_1, m = 4: 8_18, m = 5: 10_123). Every entry of M is a Laurent polynomial in
w = e^{i pi/(2N)}, a primitive 4N-th root of unity, so M is a matrix over Z[zeta_4N].

EXACT method: reduce modulo primes p = 1 (mod 4N), sending w to a primitive 4N-th root of
unity in F_p. Each such p is a degree-1 prime of Q(zeta_4N), i.e. one embedding of the ring
of integers into F_p. Jordan data (characteristic / minimal polynomial, ranks of (M - lam)^k)
are computed exactly over F_p with python-flint. Ranks mod p are LOWER bounds for the
characteristic-0 ranks and agree with them for all but finitely many p; agreement across
two independent large primes (and across all embeddings chosen) is recorded, it is not a
proof for any single p. The functional is also reduced: c_{lam,j} = tr(D N_lam^j P_lam),
with <W(3,m)> = sum_lam sum_j binom(m,j) lam^{m-j} c_{lam,j}; we report which c are
nonzero mod p. Control: the m = 2 value mod p equals the Habiro sum prod(2 - q^j - q^-j)
reduced mod p, and the Jordan expansion reproduces direct M^m for m = 2,4,5.
No float anywhere.
"""
from __future__ import annotations
import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
import json, sys
from math import comb
from pathlib import Path
import flint
import weaving_kashaev_probe as W

HERE = Path(__file__).resolve().parent

def primes_1_mod(Q, count, start):
    out, p = [], start - (start % Q) + 1
    while len(out) < count:
        if flint.fmpz(p).is_prime():
            out.append(p)
        p += Q
    return out

def prim_root_4N(p, N):
    Q = 4 * N
    for g in range(2, p):
        z = pow(g, (p - 1) // Q, p)
        if all(pow(z, Q // r, p) != 1 for r in range(2, Q + 1) if Q % r == 0 and flint.fmpz(r).is_prime()):
            return z
    raise RuntimeError

class F:
    __slots__ = ("v",); P = 0
    def __init__(s, v): s.v = v % F.P
    def __add__(s, o): return F(s.v + (o.v if isinstance(o, F) else o))
    __radd__ = __add__
    def __sub__(s, o): return F(s.v - (o.v if isinstance(o, F) else o))
    def __rsub__(s, o): return F((o.v if isinstance(o, F) else o) - s.v)
    def __mul__(s, o): return F(s.v * (o.v if isinstance(o, F) else o))
    __rmul__ = __mul__
    def __eq__(s, o): return s.v == (o.v if isinstance(o, F) else o % F.P)
    def __hash__(s): return hash(s.v)

class RingP(W.Ring):
    def __init__(self, N, z):
        self.N = N; self.n = N - 1; self.z = z
    def wpow(self, k):
        return F(pow(self.z, k % (4 * self.N), F.P))
    def poch(self, a, b):
        if b < 0: return F(0)
        out = F(1)
        for k in range(b): out = out * self.br(a - k)
        return out

def build(N, p, z):
    F.P = p
    R = RingP(N, z); n = R.n
    import mpmath as mp
    # patch the mp.mpc(0)/(1) usages inside W by monkeypatching
    W.mp.mpc = lambda *a: F(int(a[0]) if a else 0)
    FT = W.f_table(R)
    S0 = [(0, r1, r2) for r1 in range(n + 1) for r2 in range(n + 1)]
    states, idx, frontier = list(S0), {s: i for i, s in enumerate(S0)}, list(S0)
    rows = {}
    while frontier:
        s = frontier.pop()
        row = W.transfer_rows(s, W.PERIOD, n, FT); rows[s] = row
        for t in row:
            if t not in idx: idx[t] = len(states); states.append(t); frontier.append(t)
    d = len(states)
    M = flint.nmod_mat(d, d, p)
    for s, row in rows.items():
        for t, v in row.items(): M[idx[s], idx[t]] = (int(M[idx[s], idx[t]]) + v.v) % p
    Dg = [0] * d
    for s in S0: Dg[idx[s]] = W.clos(R, s[1:]).v
    q = pow(z, 4, p)
    hab = 0; pr = 1
    for k in range(N):
        if k > 0: pr = pr * (2 - pow(q, k, p) - pow(q, p - 1 - k, p)) % p
        hab = (hab + pr) % p
    return d, M, Dg, hab

def trD(M, Dg, p):
    return sum(Dg[i] * int(M[i, i]) for i in range(M.nrows()) if Dg[i]) % p

def analyse(N, p, z):
    d, M, Dg, hab = build(N, p, z)
    I = flint.nmod_mat(d, d, [1 if i == j else 0 for i in range(d) for j in range(d)], p)
    direct = {}; Mm = I
    for m in range(1, 6):
        Mm = Mm * M
        if m in (2, 4, 5): direct[m] = trD(Mm, Dg, p)
    cp = M.charpoly(); mp_ = M.minpoly()
    fac = cp.factor()[1]; mfac = dict((str(f), e) for f, e in mp_.factor()[1])
    out = {"dim": d, "habiro41_ok": direct[2] == hab, "charpoly_factors": [], "split": True}
    terms = {}
    for f, e in fac:
        rec = {"factor_degree": f.degree(), "alg_mult": e, "minpoly_exp": mfac.get(str(f), 0)}
        if f.degree() != 1:
            out["split"] = False; out["charpoly_factors"].append(rec); continue
        lam = (-int(f.coeffs()[0])) % p
        rec["lam"] = lam
        A = M - lam * I
        ranks, Ak = [d], I
        for k in range(1, e + 1):
            Ak = Ak * A; ranks.append(Ak.rank())
            if ranks[-1] == ranks[-2]: break
        nb = [ranks[k - 1] - ranks[k] for k in range(1, len(ranks))]
        blocks = {}
        for k in range(1, len(nb) + 1):
            c = nb[k - 1] - (nb[k] if k < len(nb) else 0)
            if c: blocks[k] = c
        rec["jordan_blocks"] = {str(k): v for k, v in blocks.items()}
        # spectral projector P = polynomial in M: P = 1 - (A^e) * u(M) ... use CRT-free route:
        # P_lam = h(M) where h = 1 mod (x-lam)^e and 0 mod cp/(x-lam)^e
        x = flint.nmod_poly([0, 1], p)
        g1 = (x - lam) ** e; g2 = cp
        for _ in range(e): g2 = g2 // (x - lam)
        _, s1, s2 = g1.xgcd(g2)  # s1 g1 + s2 g2 = 1
        h = (s2 * g2) % cp
        Pm = flint.nmod_mat(d, d, p); Pw = I
        for c in h.coeffs():
            Pm = Pm + int(c) * Pw; Pw = Pw * M
        Nl = A * Pm; cj = []; Nj = Pm
        for j in range(len(nb) + 1):
            cj.append(trD(Nj, Dg, p)); Nj = Nj * Nl
        rec["c_nonzero_j"] = [j for j, c in enumerate(cj) if c]
        terms[lam] = cj
        out["charpoly_factors"].append(rec)
    if out["split"]:
        recon = {m: sum(comb(m, j) * pow(lam, m - j, p) * c for lam, cj in terms.items()
                        for j, c in enumerate(cj) if j <= m) % p for m in (2, 4, 5)}
        out["jordan_expansion_reproduces_direct"] = recon == direct
        # identify eigenvalues as powers of w if possible
        wp = {pow(z, k, p): k for k in range(4 * N)}
        for r in out["charpoly_factors"]:
            if "lam" in r: r["lam_as_w_power"] = wp.get(r["lam"])
    return out

if __name__ == "__main__":
    res = {"description": "exact Jordan structure of the V0 transfer matrix mod degree-1 primes of Q(zeta_4N); bean qou-pc7n round 2", "rows": []}
    for N in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
        got = 0
        for p in primes_1_mod(4 * N, 400, 10**9):
            z = prim_root_4N(p, N)
            r = analyse(N, p, z); r.update({"N": N, "p": p, "w": z})
            if not r["split"]:
                continue
            print(json.dumps(r, default=_mpf_strict_json_default), flush=True); res["rows"].append(r); got += 1
            if got == 2: break
    res["q0Anchor"] = "independent"
    res["q0AnchorReason"] = "root-of-unity transfer-matrix Jordan block structure; no real substrate q_0"
    atomic_write_json(HERE / f"jordan-structure-N{sys.argv[1]}-{sys.argv[2]}.result.json", res, indent=1, ensure_ascii=True)
