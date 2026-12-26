#!/usr/bin/env python3
"""Wigner's spatial-symmetry ordering from the model's p-shell pair force (issue #11221).

Preregistration: preregistration.md (W1-W5), committed first. Self-contained: the 0p-shell
machinery is restated from computations/probes/pshell_exchange_sign (#11188), which runs its
whole probe on import.

Pair force V_ij = -S_ij [w10 Pi(S=1,T=0) + w01 Pi(S=0,T=1)], S_ij diagonal in pair L with
weights (c0, c1, c2). Decomposition tested: S = alpha + beta P^r + gamma l.l, so in the SU(4)
limit H = -w [alpha n(n-1)/2 + beta sum P^r + (gamma/2)(L^2 - 2n)], and sum P^r acts on the
spatial Young diagram f as the content sum. mpmath 40 dps, no floats.
"""
from __future__ import annotations

import itertools
import json
from pathlib import Path

import mpmath as mp
from sympy import Rational, N as symN
from sympy.physics.quantum.cg import CG

from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
set_compute_dps(max(40, mp.mp.dps))

W = json.load(open(REPO / "computations/probes/edge_isospin_channels/edge-isospin-channels.witness.json"))
row = W["edge"]["V(2)^3 [ruled B]"]
W_SPIN10, W_SPIN01 = mp.mpf(row["w_1"]), mp.mpf(row["w_0"])  # arm S of #11188: w10 = w_1, w01 = w_0

ORB = [(m, s, t) for m in (-1, 0, 1) for s in (1, -1) for t in (1, -1)]
NO = len(ORB)
_cg = {}


def cg(m1, m2, L):
    k = (m1, m2, L)
    if k not in _cg:
        _cg[k] = mp.mpf(str(symN(CG(1, m1, 1, m2, L, m1 + m2).doit(), 60)))
    return _cg[k]


def spatial(c, m1p, m2p, m1, m2):
    if m1p + m2p != m1 + m2:
        return mp.mpf(0)
    tot = mp.mpf(0)
    for L, cL in enumerate(c):
        if cL != 0 and abs(m1 + m2) <= L:
            tot += cL * cg(m1p, m2p, L) * cg(m1, m2, L)
    return tot


def spin_iso(kind, w10, w01, ap, bp, a, b):
    (s1p, t1p), (s2p, t2p) = ap, bp
    (s1, t1), (s2, t2) = a, b

    def amp(ps, pt):
        ss = (s2, s1) if ps else (s1, s2)
        tt = (t2, t1) if pt else (t1, t2)
        return 1 if (ss == (s1p, s2p) and tt == (t1p, t2p)) else 0

    if kind == "id":
        return amp(0, 0)
    one, Ps, Pt, PsPt = amp(0, 0), amp(1, 0), amp(0, 1), amp(1, 1)
    return (w10 * (one + Ps - Pt - PsPt) + w01 * (one - Ps + Pt - PsPt)) / 4


def two_body(c, kind="force", w10=1, w01=1, sign=-1):
    def v(i, j, k, l):
        (a1, s1p, t1p), (a2, s2p, t2p) = ORB[i], ORB[j]
        (b1, s1, t1), (b2, s2, t2) = ORB[k], ORB[l]
        sp = spatial(c, a1, a2, b1, b2)
        if sp == 0:
            return mp.mpf(0)
        return sign * sp * spin_iso(kind, w10, w01, (s1p, t1p), (s2p, t2p), (s1, t1), (s2, t2))

    out = {}
    pairs = list(itertools.combinations(range(NO), 2))
    for (i, j) in pairs:
        for (k, l) in pairs:
            val = v(i, j, k, l) - v(i, j, l, k)
            if val != 0:
                out[(i, j, k, l)] = val
    return out


def qn(st):
    return (sum(ORB[i][0] for i in st), sum(ORB[i][1] for i in st), sum(ORB[i][2] for i in st))


def sector(n, ML, MS2, MT2):
    return [st for st in itertools.combinations(range(NO), n) if qn(st) == (ML, MS2, MT2)]


def ann(st, i):
    if i not in st:
        return None
    p = st.index(i)
    return (-1) ** p, st[:p] + st[p + 1:]


def cre(st, i):
    if i in st:
        return None
    p = sum(1 for x in st if x < i)
    return (-1) ** p, st[:p] + (i,) + st[p:]


def matrix(V, states):
    idx = {s: n for n, s in enumerate(states)}
    H = mp.zeros(len(states), len(states))
    for col, st in enumerate(states):
        for (i, j, k, l), val in V.items():
            r = ann(st, k)
            if r is None:
                continue
            s1, a = r
            r = ann(a, l)
            if r is None:
                continue
            s2, a = r
            r = cre(a, j)
            if r is None:
                continue
            s3, a = r
            r = cre(a, i)
            if r is None:
                continue
            s4, a = r
            H[idx[a], col] += val * s1 * s2 * s3 * s4
    return H


def lsq_matrix(states):
    """Total L^2 from one-body ladder operators: L^2 = L_- L_+ + L_z^2 + L_z (exact, independent of S_ij)."""
    idx = {s: n for n, s in enumerate(states)}
    d = len(states)
    ML = qn(states[0])[0] if states else 0
    # L_+ maps sector ML -> ML+1; build L_- L_+ via explicit intermediate dict
    up = []
    for i, (m, s, t) in enumerate(ORB):
        if m < 1:
            up.append((ORB.index((m + 1, s, t)), i, mp.sqrt(2 - m * (m + 1))))
    M = mp.zeros(d, d)
    for col, st in enumerate(states):
        mid = {}
        for j, i, c in up:
            r = ann(st, i)
            if r is None:
                continue
            s1, a = r
            r = cre(a, j)
            if r is None:
                continue
            s2, a = r
            mid[a] = mid.get(a, 0) + c * s1 * s2
        for st2, amp in mid.items():  # apply L_- = (L_+)^T
            for j, i, c in up:
                r = ann(st2, j)
                if r is None:
                    continue
                s1, a = r
                r = cre(a, i)
                if r is None:
                    continue
                s2, a = r
                M[idx[a], col] += amp * c * s1 * s2
    for k in range(d):
        M[k, k] += ML * ML + ML
    return M


# ---------- Young-diagram combinatorics ----------
def partitions(n, maxpart, maxrows):
    def rec(n, mx, rows):
        if n == 0:
            yield ()
            return
        if rows == 0:
            return
        for p in range(min(n, mx), 0, -1):
            for rest in rec(n - p, p, rows - 1):
                yield (p,) + rest
    return list(rec(n, maxpart, maxrows))


def content(f):
    return sum(col - r for r, row in enumerate(f) for col in range(row))


def dominates(f, g):  # f >= g
    a = b = 0
    for k in range(max(len(f), len(g))):
        a += f[k] if k < len(f) else 0
        b += g[k] if k < len(g) else 0
        if a < b:
            return False
    return True


def so3_Lmin(f):
    """Smallest L in the U(3) irrep f restricted to SO(3) (weights m = -1, 0, 1): via SSYT on {1,2,3}."""
    f = tuple(f) + (0,) * (3 - len(f))
    from collections import Counter
    Ms = Counter()

    def fill(cells, k, tab):
        if k == len(cells):
            Ms[sum({1: -1, 2: 0, 3: 1}[v] for v in tab.values())] += 1
            return
        r, c = cells[k]
        lo = 1
        if c > 0:
            lo = max(lo, tab[(r, c - 1)])
        if r > 0:
            lo = max(lo, tab[(r - 1, c)] + 1)
        for v in range(lo, 4):
            tab[(r, c)] = v
            fill(cells, k + 1, tab)
            del tab[(r, c)]

    cells = [(r, c) for r in range(3) for c in range(f[r])]
    fill(cells, 0, {})
    Ls = []
    top = max(Ms) if Ms else 0
    for L in range(top, -1, -1):
        mult = Ms[L] - Ms.get(L + 1, 0)
        if mult > 0:
            Ls.append(L)
    return min(Ls)


# ---------- the checks ----------
checks = []


def chk(name, ok, detail=""):
    checks.append([name, bool(ok), detail])
    print(("PASS " if ok else "FAIL ") + name + (": " + detail if detail else ""), flush=True)


def coeffs(c):
    c0, c1, c2 = [mp.mpf(x) for x in c]
    g = (c2 - c0) / 3
    b = (c0 + c2 - 2 * c1 - g) / 4
    a = c0 - b + 2 * g
    return a, b, g


FORCES = {"contact": (1, 0, Rational(2, 5)), "exchange": (1, 0, 1)}
PR = two_body((1, -1, 1), kind="id", sign=1)  # sum_{i<j} P^r_ij
TOL = mp.mpf(10) ** -30
out = {"forces": {}, "sectors": {}}

for fname, c in FORCES.items():
    cm = [mp.mpf(str(Rational(x))) for x in c]
    a, b, g = coeffs(cm)
    Vsu4 = two_body(cm, w10=1, w01=1)
    w1_ok, w2_ok, w1b_ok, rows = True, True, True, []
    for n in range(1, 13):
        MS2, MT2 = n % 2, n % 2
        st = sector(n, 0, MS2, MT2)
        H = matrix(Vsu4, st)
        P = matrix(PR, st)
        L2 = lsq_matrix(st)
        pred = -(a * n * (n - 1) / 2 * mp.eye(len(st)) + b * P + g / 2 * (L2 - 2 * n * mp.eye(len(st))))
        err = max((abs(H[i, j] - pred[i, j]) for i in range(len(st)) for j in range(len(st))), default=0)
        w1_ok &= err < TOL
        # allowed f: <= 3 rows (3 orbitals), <= 4 columns (SU(4) conjugate)
        allowed = partitions(n, 4, 3)
        Pev = sorted(set(int(mp.nint(x)) for x in mp.eigsy(P)[0]))
        assert all(abs(x - mp.nint(x)) < TOL for x in mp.eigsy(P)[0])
        cont = sorted(set(content(f) for f in allowed))
        w1b_ok &= Pev == cont
        Ev = mp.eigsy(H)[0]
        e0 = min(Ev)
        Emin = {f: -(a * n * (n - 1) / 2 + b * content(f) + g / 2 * (so3_Lmin(f) * (so3_Lmin(f) + 1) - 2 * n))
                for f in allowed}
        fbest = min(Emin, key=lambda f: Emin[f])
        fmax = max(allowed, key=content)
        w2_ok &= (fbest == fmax) and abs(e0 - Emin[fmax]) < TOL
        viol = [(f, h) for f in allowed for h in allowed if f != h and dominates(f, h) and not Emin[f] < Emin[h]]
        rows.append({"n": n, "A": n + 4, "dim": len(st), "op_err": mp.nstr(err, 5),
                     "sumPr_eigs": Pev, "allowed_contents": cont, "f_ground": list(fmax),
                     "E0": mp.nstr(e0, 20), "E_formula_fmax": mp.nstr(Emin[fmax], 20),
                     "dominance_violations": [[list(f), list(h)] for f, h in viol]})
        print(fname, "n", n, "dim", len(st), "err", mp.nstr(err, 3), "f*", fmax, "viol", len(viol), flush=True)
    out["forces"][fname] = {"alpha": mp.nstr(a, 20), "beta": mp.nstr(b, 20), "gamma": mp.nstr(g, 20), "rows": rows}
    chk(f"W1 {fname}: H_SU4 = -[alpha n(n-1)/2 + beta sum P^r + gamma/2 (L^2-2n)] as matrices, n=1..12", w1_ok)
    chk(f"W1b {fname}: spectrum of sum P^r = set of contents of allowed f, n=1..12", w1b_ok)
    chk(f"W2 {fname}: SU(4)-limit ground lies in the most symmetric allowed f, n=1..12", w2_ok)
    nviol = sum(len(r["dominance_violations"]) for r in rows)
    chk(f"W3 {fname}: full dominance ordering E_min(f) < E_min(g) for f > g", nviol == 0,
        f"{nviol} reversed pairs")

# Threshold on the L term (gamma <= 0 side): ordering of the ground survives iff
# -gamma/beta < r*, r* = min over n, f != fmax with L_min(fmax) > L_min(f) of
# 2 (c(fmax) - c(f)) / (L_min(fmax)(L_min(fmax)+1) - L_min(f)(L_min(f)+1)).
rstar, arg = None, None
for n in range(1, 13):
    allowed = partitions(n, 4, 3)
    fm = max(allowed, key=content)
    lm = so3_Lmin(fm)
    for f in allowed:
        lf = so3_Lmin(f)
        d = lm * (lm + 1) - lf * (lf + 1)
        if f != fm and d > 0:
            r = Rational(2 * (content(fm) - content(f)), d)
            if rstar is None or r < rstar:
                rstar, arg = r, (n, fm, f)
out["L_term_threshold"] = {"r_star": str(rstar), "attained_at": [arg[0], list(arg[1]), list(arg[2])] if arg else None,
                           "contact_ratio": "1/2", "exchange_ratio": "0"}
print("r* =", rstar, "at", arg, "; contact -gamma/beta = 1/2")
chk("W2' contact force sits inside the threshold: 1/2 < r*", rstar is None or Rational(1, 2) < rstar, f"r* = {rstar}")

# W4: model weights (SU(4) broken)
Vs = two_body([mp.mpf(1), 0, mp.mpf(2) / 5], w10=W_SPIN10, w01=W_SPIN01)
w4_ok, minw = True, mp.mpf(1)
for n in range(1, 13):
    for npro in range(max(0, n - 6), min(n, 6) + 1):
        MT2 = 2 * npro - n
        if MT2 < 0:
            continue
        st = sector(n, 0, n % 2, MT2)
        if not st:
            continue
        H = matrix(Vs, st)
        P = matrix(PR, st)
        Ev, Q = mp.eigsy(H)
        k0 = min(range(len(st)), key=lambda k: Ev[k])
        gvec = Q[:, k0]
        Pe, PQ = mp.eigsy(P)
        cmax = max(Pe)
        wt = sum((sum(PQ[r, k] * gvec[r] for r in range(len(st)))) ** 2
                 for k in range(len(st)) if abs(Pe[k] - cmax) < mp.mpf(10) ** -25)
        # SU(4)-limit ground of the same sector, for its f
        Hs = matrix(two_body([mp.mpf(1), 0, mp.mpf(2) / 5]), st)
        Es, Qs = mp.eigsy(Hs)
        ks = min(range(len(st)), key=lambda k: Es[k])
        gs = Qs[:, ks]
        csu4 = sum(gs[r] * sum(P[r, s] * gs[s] for s in range(len(st))) for r in range(len(st)))
        same = abs(csu4 - cmax) < mp.mpf(10) ** -25
        minw = min(minw, wt)
        w4_ok &= (wt >= mp.mpf("0.9")) and same
        out["sectors"][f"A{n + 4}_Tz{mp.nstr(mp.mpf(MT2) / 2, 2)}"] = {
            "dim": len(st), "content_max_in_sector": mp.nstr(cmax, 10),
            "su4_ground_content": mp.nstr(csu4, 10), "fmax_weight_model_ground": mp.nstr(wt, 15)}
        print("model A", n + 4, "Tz", mp.mpf(MT2) / 2, "cmax", mp.nstr(cmax, 6), "su4 ok", same,
              "fmax weight", mp.nstr(wt, 10), flush=True)
chk("W4 model weights: every sector's ground has f_max weight >= 0.9 and f_max = SU(4)-limit ground f", w4_ok,
    f"min weight {mp.nstr(minw, 10)}")

out["checks"] = checks
out["n_pass"] = sum(1 for c in checks if c[1])
atomic_write_json(HERE / "wigner-ordering.result.json", out)
print(f"{out['n_pass']}/{len(checks)} pass")
