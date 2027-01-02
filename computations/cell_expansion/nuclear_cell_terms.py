#!/usr/bin/env python3
# polynomial_q_not_applicable: evaluates the production cell model at the proton pin q_0.
"""Cell catalogue of nuclear binding: which cluster shapes carry cell terms.

Three questions, all answered by the Möbius cell expansion (`mobius_cells.py`,
`QOU/Core/CellExpansion.lean`), none by hunting:

1. SUPPORT. Which connected FCC cluster shapes exist (lattice animals up to O_h and
   translation), and which of them are cliques, i.e. cells the production complex
   weights directly (vertex, edge, triangle, tetrahedron).
2. MODEL. The production strong part (tetrahedral simplicial evaluator: edges, faces,
   tetrahedra, hinges, each with its three-strand port cap) and its Coulomb part, read as
   observables on every sub-cluster of a fixed placement with fixed p/n labels. Their
   cell terms, by rank and by labelled shape. A clique model without caps would have cell
   terms only on cliques (`cellTerm_cellSum`); anything else is a many-body cell the model
   carries implicitly.
3. TARGET. Composition-typed cell terms of AME2020 binding (Ursell inversion over
   sub-compositions) next to the same inversion of the production model. Their difference
   at each composition is the missing cell term there (`cellTerm_residual_off_family`).
   AME is a comparison target only: nothing is fitted, selected or wired.

Run:  python3 computations/cell_expansion/nuclear_cell_terms.py [--out DIR]
"""
from __future__ import annotations

import argparse
import json
import sys
from collections import defaultdict
from decimal import Decimal
from fractions import Fraction
def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for i in range(1, k + 1):
        r = r * (n - k + i) // i
    return r
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in ("tools/qou-substrate/python", "schemas/witness-schema/python",
             "computations/substrate", "computations/nuclear", "computations", str(_HERE)):
    _p = str(_ROOT / _rel) if not _rel.startswith("/") else _rel
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from flint import ctx  # noqa: E402
from codata_2022_source import M_E_MEV, M_P_MEV  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.exact import ball_to_mpf  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    TetrahedralSimplicialEvaluator, precompute_complex_for_a, radical_sum_ball)

from mobius_cells import CellExpansion, connected_clusters, subsets  # noqa: E402
from fcc_shapes import adj, canonical, is_clique, lattice_animals  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402

DPS = 40
mp.mp.dps = DPS


# ---------------------------------------------------------------- model observable
class LabelledModel:
    """Production strong and Coulomb parts on an explicit labelled FCC site set."""

    def __init__(self, ev: TetrahedralSimplicialEvaluator):
        self.ev = ev
        self.B = ev._B
        self.prec = ev._prec
        self._cache: dict = {}

    def parts(self, sites: tuple) -> tuple:
        """sites: tuple of ((x,y,z), is_proton). Returns (strong, coulomb) in MeV."""
        key = tuple(sorted(sites))
        hit = self._cache.get(key)
        if hit is not None:
            return hit
        if len(key) < 2:
            out = (mp.mpf(0), mp.mpf(0))
            self._cache[key] = out
            return out
        pts = [p for p, _ in key]
        is_p = [lab for _, lab in key]
        comp = precompute_complex_for_a(len(pts), pts, {})
        from collections import Counter
        ek, tk, qk, hk = comp["edge_keys"], comp["tri_keys"], comp["tet_keys"], comp["hinge_keys"]
        pn = Counter(ek[n] for n, (u, v, _c) in enumerate(comp["edge_caps"]) if is_p[u] != is_p[v])
        f = Counter(tk[n] for n, (i, j, k, _c) in enumerate(comp["tri_caps"])
                    if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
        t = Counter(qk[n] for n, (i, j, k, m, _c) in enumerate(comp["tet_caps"])
                    if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
        h = Counter(hk[n] for n, (_u, _v, t1, t2, _c) in enumerate(comp["hinge_caps"])
                    if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
        pidx = [i for i in range(len(pts)) if is_p[i]]
        rows = comp["inv_d2_rows"]
        c = Counter()
        for a in range(len(pidx)):
            i = pidx[a]
            c.update(rows[i][pidx[b] - i - 1] for b in range(a + 1, len(pidx)))
        B, P = self.B, self.prec
        with ctx.workprec(P):
            strong = (B["b_like"] * radical_sum_ball(comp["sum_all_ce_exact"], P)
                      + B["b_pn_minus_like"] * radical_sum_ball(pn, P)
                      + B["w_face"] * radical_sum_ball(f, P)
                      + B["w_tet"] * radical_sum_ball(t, P)
                      + B["w_hinge"] * radical_sum_ball(h, P))
            coul = B["e_coul_beta"] * radical_sum_ball(c, P)
        out = (ball_to_mpf(strong, DPS), ball_to_mpf(coul, DPS))
        self._cache[key] = out
        return out


def placement(ev, z: int, n: int):
    """Production placement of (Z, N): first A shell-ordered FCC sites, protons on p_pref."""
    a = z + n
    comp = ev.complex_for_a(a)
    pts = ev._fcc_pts[:a]
    pp, npf = comp["p_pref"], comp["n_pref"]
    zl = z
    is_p = [False] * a
    for idx in (pp[:zl] if zl <= len(pp) else pp + npf[: zl - len(pp)]):
        is_p[idx] = True
    return list(zip(pts, is_p))


def shape_name(labelled) -> str:
    pts = [p for p, _ in labelled]
    np_ = sum(1 for _, l in labelled if l)
    kind = "clique" if is_clique(pts) else "open"
    return f"{len(pts)}-site {kind} ({np_}p{len(pts) - np_}n)"


def nucleus_cells(lm: LabelledModel, ev, z: int, n: int, max_rank: int) -> dict:
    sites = placement(ev, z, n)
    idx = list(range(len(sites)))
    strong = CellExpansion(lambda S: lm.parts(tuple(sites[i] for i in S))[0], zero=mp.mpf(0))
    coul = CellExpansion(lambda S: lm.parts(tuple(sites[i] for i in S))[1], zero=mp.mpf(0))
    a = len(idx)
    rank_strong = defaultdict(lambda: mp.mpf(0))
    rank_coul_disc = defaultdict(lambda: mp.mpf(0))
    shapes = defaultdict(lambda: {"count": 0, "phi_strong": None, "clique": None, "name": None})
    conn = connected_clusters(idx, lambda i, j: adj(sites[i][0], sites[j][0]), max_rank)
    for S in conn:
        v = strong.phi(S)
        rank_strong[len(S)] += v
        lab = {sites[i][0]: int(sites[i][1]) for i in S}
        key = canonical([sites[i][0] for i in S], lab)
        rec = shapes[key]
        rec["count"] += 1
        if rec["phi_strong"] is None:
            rec["phi_strong"] = v
            rec["clique"] = is_clique([sites[i][0] for i in S])
            rec["name"] = shape_name([sites[i] for i in S])
        else:
            # Shape invariance (cellTerm_map_equiv) up to the evaluator's own caps:
            # record the spread if the same labelled shape reads differently.
            rec.setdefault("spread", mp.mpf(0))
            rec["spread"] = max(rec["spread"], abs(v - rec["phi_strong"]))
    # Coulomb: every proton pair interacts, so its apartness is "no pp pair"; check the
    # pure-pair structure on all clusters up to max_rank, connected or not.
    coul_rank = defaultdict(lambda: mp.mpf(0))
    for r in range(2, min(max_rank, a) + 1):
        for S in (s for s in subsets(idx) if len(s) == r):
            coul_rank[r] += coul.phi(S)
    full_ok = None
    if a <= 12:
        full_ok = strong.check_exhaustive(frozenset(idx), eq=lambda x, y: abs(x - y) < mp.mpf(10) ** (-25))
    B_strong, B_coul = lm.parts(tuple(sites))
    return {
        "nucleus": f"Z={z} N={n}",
        "A": a,
        "B_strong_MeV": B_strong,
        "B_coul_MeV": B_coul,
        "strong_by_rank_connected": dict(rank_strong),
        "coulomb_by_rank_all": dict(coul_rank),
        "exhaustive_check_full_lattice": full_ok,
        "shapes": shapes,
    }


# ---------------------------------------------------------------- composition level
def ame_table() -> dict:
    raw = json.loads((_ROOT / "qou-mass/src/qou_mass/data/ame2020.json").read_text(), parse_float=str)
    out = {}
    for e in raw["entries"]:
        z, a = int(e["Z"]), int(e["A"])
        out[(z, a - z)] = Decimal(e["binding_energy_per_A_keV"]) * a / Decimal(1000)
    return out


def ame_estimated() -> set:
    """(Z, N) of AME2020 entries whose binding is flagged estimated (not measured)."""
    raw = json.loads((_ROOT / "qou-mass/src/qou_mass/data/ame2020.json").read_text(), parse_float=str)
    return {(int(e["Z"]), int(e["A"]) - int(e["Z"])) for e in raw["entries"]
            if e.get("binding_energy_per_A_estimated")}


def typed_cells(B: dict, zmax: int, nmax: int) -> dict:
    """Ursell inversion over sub-compositions:
    b(Z,N) = sum_{z<=Z, n<=N} (-1)^{(Z-z)+(N-n)} C(Z,z) C(N,n) B(z,n)."""
    out = {}
    for Z in range(zmax + 1):
        for N in range(nmax + 1):
            if Z + N < 2:
                continue
            acc = 0
            for z in range(Z + 1):
                for n in range(N + 1):
                    s = -1 if ((Z - z) + (N - n)) % 2 else 1
                    acc += s * comb(Z, z) * comb(N, n) * B.get((z, n), 0)
            out[(Z, N)] = acc
    return out


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=str(_HERE))
    ap.add_argument("--max-rank", type=int, default=6)
    ap.add_argument("--nuclei", type=int, default=5)
    args = ap.parse_args()

    q0 = +q_at(dps=DPS)
    ev = TetrahedralSimplicialEvaluator(q0, mp.mpf(str(M_E_MEV)), mp.mpf(str(M_P_MEV)), max_a=40)
    lm = LabelledModel(ev)
    lines = []
    P = lines.append

    # 1. support
    animals = lattice_animals(6)
    P("## 1. Support: connected FCC cluster shapes (up to O_h and translation)\n")
    support = {}
    for k, v in animals.items():
        cl = sum(is_clique([p for p, _ in s]) for s in v)
        support[k] = {"shapes": len(v), "cliques": cl, "non_cliques": len(v) - cl}
        P(f"- size {k}: {len(v)} shapes, {cl} clique, {len(v) - cl} non-clique")

    # 2. model cells
    P("\n## 2. Production cell model: cell terms on a fixed labelled placement\n")
    model = {}
    for (z, n) in [(1, 1), (1, 2), (2, 2), (6, 6), (8, 8)][: args.nuclei]:
        r = nucleus_cells(lm, ev, z, n, args.max_rank)
        model[r["nucleus"]] = r
        P(f"### {r['nucleus']} (A={r['A']}): B_strong = {mp.nstr(r['B_strong_MeV'], 10)} MeV, "
          f"Coulomb = {mp.nstr(r['B_coul_MeV'], 10)} MeV; exhaustive check: {r['exhaustive_check_full_lattice']}")
        for k in sorted(r["strong_by_rank_connected"]):
            P(f"- strong, connected rank {k}: {mp.nstr(r['strong_by_rank_connected'][k], 10)} MeV")
        for k in sorted(r["coulomb_by_rank_all"]):
            P(f"- Coulomb, rank {k} (all clusters): {mp.nstr(r['coulomb_by_rank_all'][k], 10)} MeV")
        nz_open = [(s["name"], s["count"], s["phi_strong"]) for s in r["shapes"].values()
                   if not s["clique"] and abs(s["phi_strong"]) > mp.mpf(10) ** (-20)]
        P(f"- labelled shapes with a nonzero strong cell term: "
          f"{sum(1 for s in r['shapes'].values() if abs(s['phi_strong']) > mp.mpf(10)**(-20))} "
          f"of {len(r['shapes'])}; non-clique among them: {len(nz_open)}")
        for name, cnt, v in sorted(nz_open, key=lambda t: -abs(t[2]))[:8]:
            P(f"    - {name} x{cnt}: {mp.nstr(v, 8)} MeV each")

    # 3. target vs model at composition level
    P("\n## 3. Composition-typed cell terms: AME2020 (target) vs production (model)\n")
    ame = ame_table()
    zmax = nmax = 2
    Bm = {}
    for z in range(zmax + 1):
        for n in range(nmax + 1):
            if z + n >= 2:
                Bm[(z, n)] = Decimal(mp.nstr(ev.evaluate(z, n)["b_pred_beta_MeV"], 20))
    Ba = {k: v for k, v in ame.items() if k[0] <= zmax and k[1] <= nmax and sum(k) >= 2}
    missing = sorted(k for k in Bm if k not in Ba)
    P(f"AME has no entry for {missing}: read as B = 0 (no bound system). Labelled.")
    ta, tm = typed_cells(Ba, zmax, nmax), typed_cells(Bm, zmax, nmax)
    comp_rows = []
    for k in sorted(ta, key=lambda t: (sum(t), t)):
        d = ta[k] - tm[k]
        comp_rows.append({"Z": k[0], "N": k[1], "rank": sum(k), "ame": str(round(ta[k], 4)),
                          "model": str(round(tm[k], 4)), "missing": str(round(d, 4))})
        P(f"- (Z={k[0]}, N={k[1]}) rank {sum(k)}: AME {ta[k]:.4f}, model {tm[k]:.4f}, "
          f"missing cell {d:.4f} MeV")

    # Uniform convention of the corpus (every pair = deuteron), which needs no unbound
    # pp/nn entries: b3(3H), b3(3He), b4(4He).
    e2 = ame[(1, 1)]
    b3h, b3he = ame[(1, 2)] - 3 * e2, ame[(2, 1)] - 3 * e2
    b4 = ame[(2, 2)] - 6 * e2 - 2 * b3h - 2 * b3he
    em2 = Bm[(1, 1)]
    m3h, m3he = Bm[(1, 2)] - 3 * em2, Bm[(2, 1)] - 3 * em2
    m4 = Bm[(2, 2)] - 6 * em2 - 2 * m3h - 2 * m3he
    P(f"- uniform convention: b3(3H) AME {b3h:.4f} / model {m3h:.4f}; b3(3He) AME {b3he:.4f} / "
      f"model {m3he:.4f}; b4(4He) AME {b4:.4f} / model {m4:.4f} MeV")
    P("- Past rank 4 the composition inversion is ill-conditioned: its alternating binomial "
      "weights sum to 2^A in absolute value, so cell terms of tens to hundreds of MeV appear in "
      "both AME and the model. Cell terms must be read per labelled shape on a placement "
      "(section 2), where the sum is local.")
    comp_rows.append({"uniform": {"b3_3H": [str(round(b3h, 4)), str(round(m3h, 4))],
                                  "b3_3He": [str(round(b3he, 4)), str(round(m3he, 4))],
                                  "b4_4He": [str(round(b4, 4)), str(round(m4, 4))]}})
    (Path(args.out) / "nuclear_cell_terms.out.md").write_text("\n".join(lines) + "\n")

    def js(x):
        if isinstance(x, mp.mpf):
            return mp.nstr(x, 20)
        if isinstance(x, dict):
            return {(str(k) if not isinstance(k, str) else k): js(v) for k, v in x.items()}
        if isinstance(x, (list, tuple)):
            return [js(v) for v in x]
        return x
    out = {"support": support,
           "model": {k: {kk: js(vv) for kk, vv in v.items() if kk != "shapes"} |
                     {"shapes": [js(s) for s in v["shapes"].values()]} for k, v in model.items()},
           "composition": comp_rows}
    atomic_write_json(Path(args.out) / "nuclear_cell_terms.out.json", out, indent=1, ensure_ascii=True)
    print("\n".join(lines))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
