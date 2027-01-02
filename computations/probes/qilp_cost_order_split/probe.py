"""Bond split under the q-ILP cost order (bean qou-6ldx). See PREREGISTRATION.md.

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



def optima(edges, fin, lam, exact):
    """Best total lam over placements (<= 3 bonds per nucleon, or exactly 3 if exact),
    the number of tied optima, and how many optima use each edge."""
    NEG = None

    def better(a, b):
        return a if b is None or (a is not None and a[0] > b[0]) else b

    def merge(a, b):
        if a is None:
            return b
        if b is None:
            return a
        if a[0] > b[0]:
            return a
        if b[0] > a[0]:
            return b
        return (a[0], a[1] + b[1])

    def moves(caps, i):
        u, v = edges[i]
        cd = dict(caps)
        for x in (u, v):
            cd.setdefault(x, B)
        for take in (False, True):
            c2 = dict(cd)
            if take:
                if c2[u] == 0 or c2[v] == 0:
                    continue
                c2[u] -= 1
                c2[v] -= 1
            ok = True
            for x in fin.get(i, []):
                if exact and c2[x] != 0:
                    ok = False
                c2.pop(x)
            if ok:
                yield take, (lam[edges[i]] if take else Fraction(0)), tuple(sorted(c2.items()))

    @lru_cache(maxsize=None)
    def back(i, caps):
        if i == len(edges):
            return (Fraction(0), 1)
        res = NEG
        for take, w, c2 in moves(caps, i):
            r = back(i + 1, c2)
            if r is not None:
                res = merge(res, (r[0] + w, r[1]))
        return res

    best = back(0, ())
    if best is None:
        return None, 0, {}
    use = {}
    fwd = {(): (Fraction(0), 1)}
    for i, e in enumerate(edges):
        nxt = {}
        used = 0
        for caps, (val, cnt) in fwd.items():
            for take, w, c2 in moves(caps, i):
                r = back(i + 1, c2)
                if r is None:
                    continue
                if val + w + r[0] == best[0]:
                    if take:
                        used += cnt * r[1]
                    prev = nxt.get(c2)
                    nxt[c2] = merge(prev, (val + w, cnt))
        use[e] = used
        # keep only prefixes that can still reach the optimum
        fwd = {c: vc for c, vc in nxt.items() if back(i + 1, c) is not None
               and vc[0] + back(i + 1, c)[0] == best[0]}
    back.cache_clear()
    return best[0], best[1], use


def main():
    q, q_inv, z = bbm.load_q_50dps()
    d = weights(q, q_inv, z)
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
        pn_edges = sum(1 for e in edges if emeta[e][0] == "pn")
        row = {"nucleus": name, "A": A, "contacts": len(edges), "pn_contacts": pn_edges, "orders": {}}
        for order, exact in (("a_action_first", False), ("b_fixed_strands", True)):
            val, n, use = optima(edges, fin, lam, exact)
            if val is None:
                row["orders"][order] = {"feasible": False}
                continue
            occ = {e: Fraction(use[e], n) for e in edges}
            spread = max(max(occ[(min(x, y), max(x, y))] for y in nb[x])
                         - min(occ[(min(x, y), max(x, y))] for y in nb[x]) for x in range(A))
            bonds = sum(occ.values())
            pn_b = sum(occ[e] for e in edges if emeta[e][0] == "pn")
            row["orders"][order] = {
                "feasible": True,
                "optimal_placements": n,
                "bonds": mp.nstr(mp.mpf(bonds.numerator) / bonds.denominator, 6),
                "max_spread": mp.nstr(mp.mpf(spread.numerator) / spread.denominator, 6),
                "pn_share_of_bonds": mp.nstr(mp.mpf(pn_b.numerator) / (pn_b.denominator * bonds), 6),
                "pn_share_of_contacts": mp.nstr(mp.mpf(pn_edges) / len(edges), 6),
                "action": mp.nstr(mp.mpf(val.numerator) / val.denominator, 12),
            }
        rows.append(row)
        print(json.dumps(row, default=_mpf_strict_json_default), flush=True)
        HERE.with_name("results.json").write_text(json.dumps(rows, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
