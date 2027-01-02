"""P1 probe (preregistered in docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md).

Question: does Bring geometry fix the lepton residual pair (named choice N56)?
Five strands = five Bring elliptic quotients, split 5 = W (colour, 3) + V (weak, 2) (N34).
Generation group = Stab(i) (N55). The neutrino residual group is taken to be the part of
Stab(i) that preserves the W|V split. We list which Klein group this forces and the moduli
|U_ij|^2 for every cyclic charged-lepton group with nondegenerate eigenvalues.
Exact sympy arithmetic; no measured input. Writes the witness next to this file.
"""
import itertools, json, os
import sympy as sp
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-rlqb)

W = [0, 1, 2]
V = [3, 4]
S5 = list(itertools.permutations(range(5)))
IDP = tuple(range(5))


def comp(a, b):
    return tuple(a[b[k]] for k in range(5))


def order(g):
    n, h = 1, g
    while h != IDP:
        h, n = comp(g, h), n + 1
    return n


def setup(i):
    pts = [p for p in range(5) if p != i]
    basis = [sp.Matrix([1 if p == pts[k] else (-1 if p == pts[3] else 0) for p in pts]) for k in range(3)]
    B = sp.Matrix.hstack(*basis)
    G = sp.Matrix(B.T * B)

    def rep(g):
        P = sp.zeros(4, 4)
        for a, p in enumerate(pts):
            P[pts.index(g[p]), a] = 1
        return G.inv() * B.T * P * B

    return pts, G, rep


def table(es, nu, G):
    t = sp.Matrix(3, 3, lambda a, b: sp.simplify(
        abs((es[a].H * G * nu[b])[0]) ** 2 / ((es[a].H * G * es[a])[0] * (nu[b].H * G * nu[b])[0])))
    return sorted(sorted(str(x) for x in t.row(r)) for r in range(3))


def run():
    out = {"preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P1",
           "cases": []}
    for i in range(5):
        pts, G, rep = setup(i)
        stab = [g for g in S5 if g[i] == i]
        split = [g for g in stab if {g[w] for w in W} == set(W) and {g[v] for v in V} == set(V)]
        case = {"generation_strand": i, "strand_block": "W" if i in W else "V",
                "split_stabiliser_order": len(split)}
        nontriv = [g for g in split if g != IDP]
        is_klein = len(split) == 4 and all(order(g) == 2 for g in nontriv)
        case["split_stabiliser_is_klein"] = is_klein
        if is_klein:
            M = rep(nontriv[0]) + 2 * rep(nontriv[1])
            nu = [v for _, _, vs in M.eigenvects() for v in vs]
            pats = {}
            for g in stab:
                if order(g) in (3, 4):
                    key = json.dumps(table([v for _, _, vs in rep(g).eigenvects() for v in vs], nu, G))
                    pats.setdefault(key, set()).add(order(g))
            case["patterns"] = [{"moduli_sq_rows_sorted": json.loads(k), "G_e_orders": sorted(v)}
                                for k, v in pats.items()]
        out["cases"].append(case)
    # verdict computed from the data
    w_cases = [c for c in out["cases"] if c["strand_block"] == "W"]
    v_cases = [c for c in out["cases"] if c["strand_block"] == "V"]
    tbm = [["0", "1/3", "2/3"], ["1/2", "1/3", "1/6"], ["1/2", "1/3", "1/6"]]
    z3_only_tbm = all(all(p["moduli_sq_rows_sorted"] == sorted(tbm) for p in c["patterns"] if 3 in p["G_e_orders"])
                      for c in w_cases)
    out["verdict"] = {
        "W_strand_forces_klein": all(c["split_stabiliser_is_klein"] for c in w_cases),
        "V_strand_forces_klein": any(c["split_stabiliser_is_klein"] for c in v_cases),
        "every_Z3_gives_TBM_when_i_in_W": z3_only_tbm,
        "remaining_choice": "order of G_e (3 gives TBM; 4 gives bimaximal or one-angle-zero)",
    }
    out["comparison_boundary_experimental"] = {
        "role": "experimental_comparison_target_only",
        "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
        "benchmarks": {
            "NuFIT60_sin2_theta12": {
                "value": "0.307",
                "uncertainty": "0.012",
                "citation": "NuFIT 6.0 / PDG 2024",
            },
            "NuFIT60_sin2_theta23": {
                "value": "0.561",
                "uncertainty": "0.015",
                "citation": "NuFIT 6.0 / PDG 2024",
            },
            "NuFIT60_sin2_theta13": {
                "value": "0.02195",
                "uncertainty": "0.00058",
                "citation": "NuFIT 6.0 / Daya Bay / RENO / Double Chooz / PDG 2024",
            },
        },
    }
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "pmns-subgroup-colour-weak-split.witness.json")
    with open(path, "w") as f:
        json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "independent", 'exact sympy over the S5 / Bring split; reads no q0'), script_path=__file__, engine="sympy", q0_anchor=False), f, indent=1, sort_keys=True)
        f.write("\n")
    print(json.dumps(out["verdict"], indent=1))


if __name__ == "__main__":
    run()
