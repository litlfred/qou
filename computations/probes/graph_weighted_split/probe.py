"""Graph-weighted and q-counted bond placements (bean qou-6ldx). See PREREGISTRATION.md.

Edge weights are production's own, lambda_e = s_e * d_kind from
binding_block_multiplicative, read at the proton q0 and rationalised to 40 significant
digits. All placement sums are exact over those rationals (Fractions).
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve()
sys.path.insert(0, str(HERE.parents[2]))
from qou_substrate._witness_io import _mpf_strict_json_default  # noqa: E402
import binding_block_multiplicative as bbm  # noqa: E402
from mpmath import mp  # noqa: E402

NUCLEI = [("8Be", 8), ("12C", 12), ("16O", 16)]
B = 3
DIGITS = 40


def rat(x):
    return Fraction(mp.nstr(x, DIGITS))


def production_graph(Z, N):
    cx = bbm.fcc_simplicial_complex(Z, N)
    pts = list(cx["pts"])
    A = len(pts)
    idx = {p: i for i, p in enumerate(pts)}
    nb = [[idx[r] for v in bbm._FCC_NN if (r := (p[0] + v[0], p[1] + v[1], p[2] + v[2])) in idx]
          for p in pts]
    order = [(u, v) for u in range(A) for v in nb[u] if v > u]
    assert len(order) == len(cx["edges"])
    return A, [set(n) for n in nb], dict(zip(order, cx["edges"])), list(cx["is_p"])


def weights(q, q_inv, z):
    f = bbm.load_state_keyed_isospin_factors(q)
    F1 = bbm._tower_F(mp.mpf(1), q, q_inv, canonical_sign=True)
    d = {k: F1 - bbm._tower_F(f["V_%s_inter" % k], q, q_inv, canonical_sign=True)
         for k in ("pp", "nn", "pn")}
    return d


def edge_order(A, nb):
    edges = sorted({(min(u, v), max(u, v)) for u in range(A) for v in nb[u]},
                   key=lambda e: (e[1], e[0]))
    last = {}
    for i, (u, v) in enumerate(edges):
        for x in (u, v):
            last[x] = i
    fin = {}
    for x, i in last.items():
        fin.setdefault(i, []).append(x)
    return edges, fin


def step(cd, i, take, edges, fin, act, vfac):
    """Apply edge i (taken or not) to caps dict cd; return (weight, new caps) or None."""
    u, v = edges[i]
    c2 = dict(cd)
    for x in (u, v):
        c2.setdefault(x, B)
    w = Fraction(1)
    if take:
        if c2[u] == 0 or c2[v] == 0:
            return None
        c2[u] -= 1
        c2[v] -= 1
        w = act[edges[i]]
    for x in fin.get(i, []):
        w *= vfac[B - c2.pop(x)]
    return w, tuple(sorted(c2.items()))


def occupations(edges, fin, act, vfac):
    """Exact Z and every bond's occupation by one forward pass and a memoised backward pass.
    Z sums prod act[e] * prod vfac[k_v] over placements with <= 3 bonds per nucleon."""

    @lru_cache(maxsize=None)
    def back(i, caps):
        if i == len(edges):
            return Fraction(1)
        tot = Fraction(0)
        for take in (False, True):
            r = step(dict(caps), i, take, edges, fin, act, vfac)
            if r is not None:
                tot += r[0] * back(i + 1, r[1])
        return tot

    Z = back(0, ())
    occ = {}
    fwd = {(): Fraction(1)}
    for i, e in enumerate(edges):
        nxt = {}
        used = Fraction(0)
        for caps, f in fwd.items():
            for take in (False, True):
                r = step(dict(caps), i, take, edges, fin, act, vfac)
                if r is None:
                    continue
                w, c2 = r
                nxt[c2] = nxt.get(c2, Fraction(0)) + f * w
                if take:
                    used += f * w * back(i + 1, c2)
        occ[e] = used / Z
        fwd = nxt
    back.cache_clear()
    return Z, occ


def ground(edges, fin, en):
    """Largest additive sum of en[e], <= 3 bonds per nucleon; (value, minbonds, maxbonds)."""

    @lru_cache(maxsize=None)
    def go(i, caps):
        if i == len(edges):
            return (Fraction(0), 0, 0)
        cd = dict(caps)
        u, v = edges[i]
        for x in (u, v):
            cd.setdefault(x, B)
        best = None
        for take in (False, True):
            c2 = dict(cd)
            if take:
                if c2[u] == 0 or c2[v] == 0:
                    continue
                c2[u] -= 1
                c2[v] -= 1
            for x in fin.get(i, []):
                c2.pop(x)
            s = go(i + 1, tuple(sorted(c2.items())))
            if take:
                s = (s[0] + en[edges[i]], s[1] + 1, s[2] + 1)
            if best is None or s[0] > best[0]:
                best = s
            elif s[0] == best[0]:
                best = (s[0], min(s[1], best[1]), max(s[2], best[2]))
        return best

    out = go(0, ())
    go.cache_clear()
    return out


def main():
    q, q_inv, z = bbm.load_q_50dps()
    d = weights(q, q_inv, z)
    q2 = rat(bbm._qint(2, q, q_inv))
    q3 = rat(bbm._qint(3, q, q_inv))
    qfact = {0: Fraction(1), 1: Fraction(1), 2: q2, 3: q2 * q3}
    ones = {k: Fraction(1) for k in range(4)}
    rows = []
    for name, A in NUCLEI:
        A2, nb, emeta, is_p = production_graph(A // 2, A // 2)
        assert A2 == A
        edges, fin = edge_order(A, nb)
        lam = {}
        for e in edges:
            kind, n_cells, lone = emeta[e]
            sh = mp.mpf(1) if lone else z * q ** (-mp.mpf(n_cells) / 2)
            lam[e] = rat(sh * d[kind])
        deg = [len(n) for n in nb]
        variants = {
            "W": ({e: lam[e] for e in edges}, ones),
            "WQ2": ({e: lam[e] * q2 for e in edges}, ones),
            "WQk": ({e: lam[e] for e in edges}, qfact),
            "Q2": ({e: q2 for e in edges}, ones),
            "Qk": ({e: Fraction(1) for e in edges}, qfact),
        }
        row = {"nucleus": name, "A": A, "edges": len(edges),
               "lambda_by_kind_cells": sorted({(emeta[e][0], emeta[e][1], emeta[e][2],
                                                mp.nstr(mp.mpf(lam[e].numerator) / lam[e].denominator, 8))
                                               for e in edges}),
               "variants": {}}
        g = ground(edges, fin, lam)
        row["ground_W"] = {"min_bonds": g[1], "max_bonds": g[2], "full": 3 * A // 2,
                           "saturates": g[1] == 3 * A // 2}
        for vn, (act, vf) in variants.items():
            _Zp, occ = occupations(edges, fin, act, vf)
            spread = max(max(occ[(min(x, y), max(x, y))] for y in nb[x])
                         - min(occ[(min(x, y), max(x, y))] for y in nb[x]) for x in range(A))
            mean_pairs = sum(occ.values()) * 2 / A
            pairs = {}
            for (u, w), o in occ.items():
                pairs.setdefault(f"{min(deg[u], deg[w])}-{max(deg[u], deg[w])}", []).append(o)
            row["variants"][vn] = {
                "max_spread": mp.nstr(mp.mpf(spread.numerator) / spread.denominator, 6),
                "mean_pairs_per_nucleon": mp.nstr(mp.mpf(mean_pairs.numerator) / mean_pairs.denominator, 6),
                "occupation_by_degree_pair": {k: mp.nstr(mp.mpf(sum(v).numerator) / (sum(v).denominator * len(v)), 5)
                                              for k, v in sorted(pairs.items())},
            }
        rows.append(row)
        print(json.dumps(row, default=_mpf_strict_json_default), flush=True)
        HERE.with_name("results.json").write_text(json.dumps(rows, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
