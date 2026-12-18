#!/usr/bin/env python3
"""F2: is the closed alpha word transparent? Sector weights and the double-braiding defect.

Preregistered in PREREGISTRATION.md (same directory) before this file ran.

The two-row Convention-D trace is the quantum trace on V^{(x)n} (spin 1/2, U_q(sl2)):
tau(w) = Tr(w mu^{(x)n}) / [2]^n with mu = q^{2 S_z}. Inserting a fugacity t^{2 S_z} gives

    Tr(w (mu t^{2S_z})^{(x)n}) = sum_j chi_j(w) ch_j(q t),   ch_j(s) = sum_{m=-j..j} s^{2m},

so the sector characters chi_j(w) follow from a linear solve over several t (60-digit mpmath).
The signed sector distribution is p_j = [2j+1]_q chi_j / sum_k [2k+1]_q chi_k.

Ribbon (TL) braiding R = q^{-1/2} sigma, theta_j = q^{2j(j+1)}; the double braiding acts on the
J component of j1 (x) j2 by theta_J/(theta_j1 theta_j2). Transparency defect:

    delta(a, b) = sum p^a_j1 p^b_j2 M(j1, j2) - 1,
    M(j1, j2)   = sum_J [2J+1] theta_J / ([2j1+1][2j2+1] theta_j1 theta_j2).

The corpus Hecke letter sigma = q^{1/2} R adds a uniform framing scalar q^{n1 n2} (reported only).
Words: route_average.py (strong_deficit_cluster_cycles), 4He on K4 (ppnn), over transport, P1.
mpmath only, no float64.
"""
from __future__ import annotations

import itertools
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
from fractions import Fraction
from pathlib import Path

import mpmath as mp
import numpy as np
import opt_einsum as oe

HERE = Path(__file__).resolve().parent
SDC = HERE.parent / "strong_deficit_cluster_cycles"
sys.path.insert(0, str(SDC))
import route_average as RA  # noqa: E402

NET, Q, G = RA.NET, RA.Q, RA.G


def qint(k):
    """[k]_q (k = 2j+1)."""
    return (Q ** k - Q ** (-k)) / (Q - 1 / Q)


def theta(j2):
    """theta_j with j = j2/2: q^{2 j (j+1)} = q^{j2 (j2 + 2) / 2}."""
    return Q ** (mp.mpf(j2 * (j2 + 2)) / 2)


def ch(j2, s):
    """sum_{m=-j..j} s^{2m}, j = j2/2."""
    return sum(s ** (j2 - 2 * k) for k in range(j2 + 1))


def mu_t(t):
    m = np.zeros((2, 2), dtype=object)
    m[:, :] = mp.mpf(0)
    m[0, 0], m[1, 1] = 1 / (Q * t), Q * t
    return m


def trace_mu(edges, order, cells, mu, bonded=True):
    """Copy of route_average.trace with the closing mu replaced (no normalisation)."""
    A = len(order)
    port = G.strands(edges, A)
    n = 3 * A
    cnt = itertools.count()
    first = [next(cnt) for _ in range(n)]
    cur = list(first)
    args = []
    after = [[] for _ in range(A)]
    if bonded:
        for blk in range(A):
            bs = sorted(((port[(u, v)], port[(v, u)]) for u, v in edges if max(u, v) == blk and u < v),
                        reverse=True)
            for a, b in bs:
                after[blk] += G.tbond(a, b, "over")
    for k, ch_ in enumerate(order):
        if ch_ != "1":
            ins = cur[3 * k:3 * k + 3]
            outs = [next(cnt) for _ in range(3)]
            args += [cells[ch_], ins + outs]
            cur[3 * k:3 * k + 3] = outs
        for kind, g in after[k]:
            a, b = cur[g], cur[g + 1]
            na, nb = next(cnt), next(cnt)
            if kind == "E":
                args += [NET.cap, [a, b], NET.cup, [na, nb]]
            else:
                args += [RA.letter_tensors(kind), [a, b, na, nb]]
            cur[g], cur[g + 1] = na, nb
    for i in range(n):
        args += [mu, [cur[i], first[i]]]
    val = oe.contract(*args, [], optimize=oe.RandomGreedy(max_repeats=64))
    return mp.mpf(np.asarray(val).item())


def cell_trace_mu(cell, mu):
    """Tr(cell mu^{(x)3}) for a 3-strand tensor T[in0,in1,in2,out0,out1,out2]."""
    return mp.mpf(np.asarray(oe.contract(cell, [0, 1, 2, 3, 4, 5], mu, [3, 0], mu, [4, 1], mu, [5, 2], [])).item())


def sectors(fn, n):
    """chi_j for j2 = n mod 2, ..., n from fugacity evaluations fn(t) = Tr(w (mu t^{2Sz})^n)."""
    j2s = list(range(n % 2, n + 1, 2))
    ts = [mp.mpf(1) + mp.mpf(k) / 4 for k in range(len(j2s))]
    mat = mp.matrix([[ch(j2, Q * t) for j2 in j2s] for t in ts])
    rhs = mp.matrix([fn(t) for t in ts])
    chi = mp.lu_solve(mat, rhs)
    return {j2: chi[i] for i, j2 in enumerate(j2s)}


def dist(chi):
    tot = sum(qint(j2 + 1) * c for j2, c in chi.items())
    return {j2: qint(j2 + 1) * c / tot for j2, c in chi.items()}, tot


def M(j1, j2):
    s = mp.mpf(0)
    for J2 in range(abs(j1 - j2), j1 + j2 + 1, 2):
        s += qint(J2 + 1) * theta(J2)
    return s / (qint(j1 + 1) * qint(j2 + 1) * theta(j1) * theta(j2))


def delta(pa, pb):
    return sum(pa[a] * pb[b] * M(a, b) for a in pa for b in pb) - 1


def alpha_sectors(lift, bonded):
    edges = G.GRAPHS["K4"]
    cells = {ch_: RA.cell_avg(ch_, lift) for ch_ in "pn"}
    orders = sorted(set(itertools.permutations("ppnn")))

    def fn(t):
        mu = mu_t(t)
        return sum(trace_mu(edges, o, cells, mu, bonded) for o in orders) / len(orders)

    chi = sectors(fn, 12)
    # F2-P0 check against the corpus trace at t = 1
    corpus = sum(RA.trace(edges, o, cells, bonded) for o in orders) / len(orders) * NET.two ** 12
    return chi, corpus


def main():
    out = {"q": mp.nstr(Q, 20), "words": {}}
    nuc = {}
    for ch_ in "pn":
        for lift in ("none", "positive", "negative"):
            cell = RA.cell_avg(ch_, lift)
            chi = sectors(lambda t: cell_trace_mu(cell, mu_t(t)), 3)
            p, tot = dist(chi)
            nuc[(ch_, lift)] = p
            out["words"][f"nucleon_{ch_}_{lift}"] = {
                "p": {f"j={Fraction(j2, 2)}": mp.nstr(v, 15) for j2, v in p.items()},
                "check_rel": mp.nstr((tot - cell_trace_mu(cell, mu_t(1))) / tot, 5)}
            print(f"nucleon {ch_} lift={lift}: " + ", ".join(f"j={Fraction(j2, 2)}: {mp.nstr(v, 8)}" for j2, v in p.items()), flush=True)
    for lift in ("none", "positive", "negative"):
        for bonded in (True, False):
            chi, corpus = alpha_sectors(lift, bonded)
            p, tot = dist(chi)
            key = f"alpha_K4_{'bonded' if bonded else 'free'}_{lift}"
            d_aa = delta(p, p)
            d_ap = delta(p, nuc[("p", lift)])
            d_an = delta(p, nuc[("n", lift)])
            out["words"][key] = {
                "p": {f"j={j2 // 2}": mp.nstr(v, 15) for j2, v in p.items()},
                "check_rel": mp.nstr((tot - corpus) / corpus, 5),
                "delta_alpha_alpha": mp.nstr(d_aa, 12),
                "delta_alpha_p": mp.nstr(d_ap, 12),
                "delta_alpha_n": mp.nstr(d_an, 12),
            }
            print(f"{key}: p0={mp.nstr(p[0], 10)} check={mp.nstr((tot - corpus) / corpus, 3)} "
                  f"d_aa={mp.nstr(d_aa, 8)} d_ap={mp.nstr(d_ap, 8)} d_an={mp.nstr(d_an, 8)}", flush=True)
            print("   p_j: " + ", ".join(f"{j2 // 2}:{mp.nstr(v, 6)}" for j2, v in p.items()), flush=True)
    out["framing_scalar_alpha_alpha"] = mp.nstr(Q ** 144, 12)
    out["framing_scalar_alpha_N"] = mp.nstr(Q ** 36, 12)
    out["M_table"] = {f"{Fraction(a, 2)},{Fraction(b, 2)}": mp.nstr(M(a, b), 10)
                      for a in range(0, 5) for b in range(0, 5) if (a + b) % 1 == 0}
    (HERE / "alpha_double_braiding.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
