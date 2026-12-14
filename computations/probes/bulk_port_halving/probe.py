"""Fewest-pairs edge classes against the one-cell rule's t_e classes (prediction P4).

Preregistration: PREREGISTRATION.md in this directory (committed first). Exact integer counts only.
The production evaluator is built at the proton-pin q only because its constructor needs one; the
complex it returns (sites, edges, tetrahedra) is geometric and no q-dependent number is read here.
No AME or CODATA value is read. Nothing is scored.

Edge classes under fewest pairs (Lean: QOU/Nuclear/BulkPortHalvingFewestPairs.lean):
  pair  - an endpoint has degree 3: every edge there is a pair (k4_all_pairs)
  single - both endpoints have degree >= 6: single strands saturate both ends (singles_only_iff)
  open  - otherwise: an endpoint of degree 4 or 5 needs 6 - d pairs but the rule does not say where,
          or an endpoint of degree <= 2 cannot saturate at all
"""
import json, os, sys
from collections import Counter, defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMP)
import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at, M_E_MEV  # noqa: E402
import mass_table_comprehensive as M  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T  # noqa: E402


def classify(comp: dict) -> Counter:
    nt: defaultdict = defaultdict(int)
    for t in comp["tet_caps"]:
        i, j, k, m = t[:4]
        for x, y in ((i, j), (i, k), (i, m), (j, k), (j, m), (k, m)):
            nt[(min(x, y), max(x, y))] += 1
    edges = [(u, v) for u, v, _ in comp["edge_caps"]]
    deg: Counter = Counter()
    for u, v in edges:
        deg[u] += 1
        deg[v] += 1
    out: Counter = Counter()
    for u, v in edges:
        du, dv = deg[u], deg[v]
        if du == 3 or dv == 3:
            fp = "pair"
        elif du >= 6 and dv >= 6:
            fp = "single"
        else:
            fp = "open"
        te = "te>=2" if nt[(min(u, v), max(u, v))] >= 2 else "te<=1"
        out[(fp, te)] += 1
    return out


def main() -> None:
    q = q_at(30)
    mpp = M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    ev = T(q, mp.mpf(str(M_E_MEV)), mpp, max_a=430)
    total: Counter = Counter()
    per_a = {}
    for a in range(2, 431):
        c = classify(ev.complex_for_a(a))
        total.update(c)
        per_a[a] = {f"{k[0]}|{k[1]}": n for k, n in sorted(c.items())}
    tot = {f"{k[0]}|{k[1]}": n for k, n in sorted(total.items())}
    n_edges = sum(total.values())
    pair_te_ge2 = total[("pair", "te>=2")]
    single_te_le1 = total[("single", "te<=1")]
    te_ge2_not_single = total[("pair", "te>=2")] + total[("open", "te>=2")]
    match = n_edges - single_te_le1 - te_ge2_not_single - total[("open", "te<=1")]
    res = {
        "totals_over_A_2_to_430": tot,
        "edges": n_edges,
        "P4a_pair_subset_of_te_le1": pair_te_ge2 == 0,
        "P4a_reproduces_one_cell_classes": single_te_le1 == 0 and te_ge2_not_single == 0 and total[("open", "te<=1")] == 0,
        "single_but_te_le1": single_te_le1,
        "te_ge2_but_not_single": te_ge2_not_single,
        "edges_classified_alike": match,
        "P4b_open_edges": total[("open", "te<=1")] + total[("open", "te>=2")],
        "per_A": per_a,
    }
    with open(os.path.join(HERE, "bulk-port-halving.witness.json"), "w") as f:
        json.dump(res, f, indent=1)
    for k in ("totals_over_A_2_to_430", "edges", "P4a_pair_subset_of_te_le1", "P4a_reproduces_one_cell_classes",
              "single_but_te_le1", "te_ge2_but_not_single", "edges_classified_alike", "P4b_open_edges"):
        print(k, res[k])


if __name__ == "__main__":
    main()
