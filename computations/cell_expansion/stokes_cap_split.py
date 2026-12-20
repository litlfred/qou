#!/usr/bin/env python3
# polynomial_q_not_applicable: evaluates the production cell weights at the proton pin q_0.
"""Split production's port cap into its local (bulk) part and its non-local (surface) part.

Owner tap 2026-12-11 16:14Z, "Yes: cap + octahedron only": the q-tetrahedral Stokes collapse
makes cell terms vanish above rank 4 for any observable that is a sum of LOCAL weights on
simplices (`QOU.Core.CellExpansion.cellTerm_rank_truncation_iff`). Production's three-strand
port cap min(1, 3/deg) is not local. In the bulk every FCC site has deg 12, so the cap is the
constant 1/4, which is local. This probe evaluates three observables on every sub-cluster of a
fixed labelled placement:

  prod     production strong part (edges, faces, tetrahedra, hinges, each with its cap);
  bulk     the same cells with every cap frozen at its bulk value 1/4 (local);
  simplex  bulk without the hinge cell (tetrahedra sharing an edge, a 6-site cell).

Cell terms by rank show where the non-locality lives. No AME enters; nothing is wired.
"""
from __future__ import annotations

import sys
from collections import defaultdict
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
import nuclear_cell_terms as N  # noqa: E402  (sets up paths)
import mpmath as mp  # noqa: E402
from mobius_cells import CellExpansion, connected_clusters  # noqa: E402
from tetrahedral_3d_simplicial_binding import precompute_complex_for_a  # noqa: E402


def frozen(ev, sites, hinge=True):
    key = tuple(sorted(sites))
    if len(key) < 2:
        return mp.mpf(0)
    pts = [p for p, _ in key]
    is_p = [l for _, l in key]
    comp = precompute_complex_for_a(len(pts), pts, {})
    bp = ev.b_pair_mev
    b_like = bp * ev.w_like_ratio
    s = mp.mpf(0)
    for u, v, _c in comp["edge_caps"]:
        s += bp if is_p[u] != is_p[v] else b_like
    s += bp * ev.rho_q1 * sum(1 for i, j, k, _c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    s += bp * ev.rho_q1 ** 2 * sum(1 for i, j, k, m, _c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    if hinge:
        s += ev.w_hinge * sum(1 for _u, _v, t1, t2, _c in comp["hinge_caps"]
                              if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    return s / 4


def main() -> int:
    mp.mp.dps = 40
    q0 = +N.q_at(dps=40)
    ev = N.TetrahedralSimplicialEvaluator(q0, mp.mpf(str(N.M_E_MEV)), mp.mpf(str(N.M_P_MEV)), max_a=40)
    lm = N.LabelledModel(ev)
    out = []
    for z, n in [(2, 2), (6, 6), (8, 8)]:
        sites = N.placement(ev, z, n)
        idx = list(range(len(sites)))
        obs = {
            "prod": CellExpansion(lambda S: lm.parts(tuple(sites[i] for i in S))[0], zero=mp.mpf(0)),
            "bulk": CellExpansion(lambda S: frozen(ev, tuple(sites[i] for i in S)), zero=mp.mpf(0)),
            "simplex": CellExpansion(lambda S: frozen(ev, tuple(sites[i] for i in S), False), zero=mp.mpf(0)),
        }
        conn = connected_clusters(idx, lambda i, j: N.adj(sites[i][0], sites[j][0]), 6)
        ranks = {k: defaultdict(lambda: mp.mpf(0)) for k in obs}
        nonclique = {k: 0 for k in obs}
        for S in conn:
            cl = N.is_clique([sites[i][0] for i in S])
            for k, ce in obs.items():
                v = ce.phi(S)
                ranks[k][len(S)] += v
                if not cl and abs(v) > mp.mpf(10) ** (-25):
                    nonclique[k] += 1
        full = {k: ce.O(frozenset(idx)) for k, ce in obs.items()}
        out.append(f"### Z={z} N={n} (A={z+n})")
        for k in obs:
            rs = ", ".join(f"r{r} {mp.nstr(ranks[k][r], 8)}" for r in sorted(ranks[k]))
            out.append(f"- {k:8s} B_strong {mp.nstr(full[k], 10)} MeV; connected cell sums: {rs}; "
                       f"non-clique clusters with a nonzero cell: {nonclique[k]}")
        out.append(f"- surface (non-local) part of the cap, prod − bulk: {mp.nstr(full['prod'] - full['bulk'], 10)} MeV")
    text = "\n".join(out)
    (_HERE / "stokes_cap_split.out.md").write_text(text + "\n")
    print(text)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
