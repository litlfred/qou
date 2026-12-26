"""tetra_fold_magic_probe.py: tetrahedral alpha folding along the N = Z chain, step by step.

Diagnostic, exploratory. Preregistration:
docs/audits/2026-12-04-tetra-fold-magic-shell-PREREGISTRATION.md (P1-P6).
AME2020 enters only as a comparison column. Contact counts are exact integers;
energies are mpmath. Nothing here enters production or a proof.
"""
from __future__ import annotations

import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python")]

import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

NB = [(1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0), (1, 0, 1), (1, 0, -1),
      (-1, 0, 1), (-1, 0, -1), (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1)]


def add(p, v):
    return (p[0] + v[0], p[1] + v[1], p[2] + v[2])


def contacts(S):
    S = set(S)
    return sum(1 for p in S for v in NB if add(p, v) in S) // 2


def gain(S, p):
    return sum(1 for v in NB if add(p, v) in S)


def beam_max_contacts(nmax, width=3000):
    """Most-contact FCC clusters by beam search (a lower bound on the true maximum)."""
    beam = {frozenset([(0, 0, 0)]): 0}
    best = {1: 0}
    for n in range(2, nmax + 1):
        nxt = {}
        for S, c in beam.items():
            front = {add(p, v) for p in S for v in NB} - S
            for p in front:
                T = frozenset(S | {p})
                # translate-normalise to merge duplicates
                m = min(T)
                key = frozenset((x - m[0], y - m[1], z - m[2]) for x, y, z in T)
                nxt[key] = c + gain(S, p)
        top = sorted(nxt.items(), key=lambda kv: -kv[1])[:width]
        beam = dict(top)
        best[n] = top[0][1]
    return best


def best_k_addition(S, k, width=3000):
    beam = {frozenset(S): 0}
    for _ in range(k):
        nxt = {}
        for T, c in beam.items():
            for p in {add(q, v) for q in T for v in NB} - T:
                nxt[frozenset(T | {p})] = c + gain(T, p)
        beam = dict(sorted(nxt.items(), key=lambda kv: -kv[1])[:width])
    return max(beam.values())


def pyramid(side):
    a, b, c = (1, 1, 0), (1, 0, 1), (0, 1, 1)
    return [(i * a[0] + j * b[0] + k * c[0], i * a[1] + j * b[1] + k * c[1], i * a[2] + j * b[2] + k * c[2])
            for i in range(side) for j in range(side) for k in range(side) if i + j + k < side]


def edge_row(side):
    """Edge row of layer i+j+k = side (the next layer under a side-`side` pyramid)."""
    a, b = (1, 1, 0), (1, 0, 1)
    return [(i * a[0] + j * b[0], i * a[1] + j * b[1], i * a[2] + j * b[2]) for i in range(side + 1) for j in [side - i]]


def shell_closures(centre2, k=10):
    """Cumulative FCC site counts by distance from centre2/2 (centre2 in doubled coords)."""
    from collections import Counter
    pts = [(x, y, z) for x in range(-9, 10) for y in range(-9, 10) for z in range(-9, 10) if (x + y + z) % 2 == 0]
    d = Counter((2 * x - centre2[0]) ** 2 + (2 * y - centre2[1]) ** 2 + (2 * z - centre2[2]) ** 2 for x, y, z in pts)
    out, cum = [], 0
    for key in sorted(d)[:k]:
        cum += d[key]
        out.append(cum)
    return out


def readout_components(m):
    """Closure components of (s0 s1^-1)^m on 3 strands: permutation of s0 s1 is a 3-cycle."""
    return 3 if m % 3 == 0 else 1


if __name__ == "__main__":
    set_compute_dps(max(70, mp.mp.dps))
    ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
    Bame = {int(e["Z"]): mp.mpf(str(e["binding_energy_total_keV"])) / 1000
            for e in ame if int(e["Z"]) == int(e["N"]) and int(e["Z"]) % 2 == 0
            and not e.get("binding_energy_per_A_estimated")}
    mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))
    wit = {r["Z"]: mp.mpf(str(r["B_pred_MeV"])) for r in mt["data"]["rows"]
           if r["Z"] == r["N"] and r["Z"] % 2 == 0 and r.get("B_pred_MeV")}
    nmax = 25
    # production model re-evaluated (strong part minus corpus Coulomb), so 4He is the model's own
    from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
    from coulomb_energy import coulomb_energy_mev  # noqa: E402
    from q_parameter import q_at  # noqa: E402
    from codata_constants import M_E_MEV  # noqa: E402
    ev = TetrahedralSimplicialEvaluator(q_at(60), mp.mpf(str(M_E_MEV)), mp.mpf(mt["data"]["summary"]["m_p_pred_MeV"]), max_a=4 * nmax + 4)
    Bmod, Bstr, cells = {}, {}, {}
    for n in range(1, nmax + 1):
        Z = 2 * n
        r = ev.evaluate(Z, Z)
        Bstr[Z] = r["b_strong_MeV"]
        Bmod[Z] = r["b_strong_MeV"] - mp.mpf(coulomb_energy_mev(Z, 2 * Z, cell="one"))
        comp = ev.complex_for_a(2 * Z)
        cells[Z] = {k: len(comp[k]) for k in ("edge_caps", "tri_caps", "tet_caps", "hinge_caps")}
    D1 = max(abs(Bmod[Z] - wit[Z]) for Z in wit if Z in Bmod)
    print("D1 max |re-evaluated - witness B_pred| =", mp.nstr(D1, 5))
    Bal = Bame[2]
    Bal_mod = Bmod[2]
    C = beam_max_contacts(16)

    rows = []
    for n in range(2, nmax + 1):
        Z = 2 * n
        r = {"n_alpha": n, "A": 4 * n, "Z": Z}
        for tag, B, b1 in [("ame", Bame, Bal), ("model", Bmod, Bal_mod)]:
            if Z in B and Z - 2 in B:
                r[f"B_{tag}"] = B[Z]
                r[f"act_{tag}"] = B[Z] - B[Z - 2] - b1
        r["cells_added"] = {k: cells[Z][k] - cells[Z - 2][k] for k in cells[Z]}
        r["B_strong_model"] = Bstr[Z]
        rows.append(r)
    for i, r in enumerate(rows[:-1]):
        for tag in ("ame", "model"):
            nx = rows[i + 1]
            if f"act_{tag}" in r and f"act_{tag}" in nx:
                r[f"reb_{tag}"] = r[f"act_{tag}"] - nx[f"act_{tag}"]

    tet_hole_shells = shell_closures((1, 1, 1))  # radial (pre-2026-12-04 production) placement about (1/2,1/2,1/2)
    pyramid_closures = [4 * (s * (s + 1) * (s + 2) // 6) for s in range(1, 7)]  # 4 nucleons per alpha site
    strong_reb = {Z // 2: 2 * Bstr[Z] - Bstr[Z - 2] - Bstr[Z + 2] for Z in range(4, 2 * nmax, 2)}
    print("radial placement shells (A), production before 2026-12-04:", tet_hole_shells)
    print("tetrahedral-pyramid closures (A, N=Z):", pyramid_closures)
    pyr = pyramid(3)
    C_pyr = contacts(pyr)
    er = edge_row(3)
    assert not set(er) & set(pyr) and len(er) == 4
    gain_edge = contacts(pyr + er) - C_pyr
    gain_best4 = best_k_addition(pyr, 4)
    per_site_edge = [gain(set(pyr), p) for p in er]
    pyr4 = pyramid(4)
    C_pyr4 = contacts(pyr4)

    # Hafstad-Teller ratio on AME (comparison only)
    ht = {}
    for n in range(2, 11):
        if 2 * n in Bame and C.get(n):
            ht[n] = (Bame[2 * n] - n * Bal) / C[n]
    mean_ht = mp.fsum(ht.values()) / len(ht)
    P5 = all(abs(v / mean_ht - 1) <= mp.mpf("0.15") for v in ht.values())

    def reb(n, tag):
        r = rows[n - 2]
        return r.get(f"reb_{tag}")
    P1 = {n: (reb(n, "ame") is not None and reb(n, "ame") > 2) for n in (4, 10, 14)}
    P2 = {n: (reb(n, "model") is not None and reb(n, "model") > 2) for n in (10, 14)}
    mreb = [r["reb_model"] for r in rows if "reb_model" in r]
    areb = [r["reb_ame"] for r in rows if "reb_ame" in r and r["n_alpha"] >= 3]
    rms = lambda xs: mp.sqrt(mp.fsum(x * x for x in xs) / len(xs))
    print("rms rebound jump: model", mp.nstr(rms(mreb), 4), "AME (n>=3)", mp.nstr(rms(areb), 4))
    P3 = C_pyr < C[10]
    P4 = gain_edge < gain_best4

    print("n  A   B_ame    act_ame  reb_ame | B_mod   act_mod  reb_mod | Cmax")
    for r in rows:
        f = lambda k: mp.nstr(r[k], 6) if k in r else "-"
        print(r["n_alpha"], r["A"], r["cells_added"], f("B_ame"), f("act_ame"), f("reb_ame"), "|", f("B_model"), f("act_model"), f("reb_model"), "|", C.get(r["n_alpha"], "-"))
    print("C_max", C)
    print("pyramid side3 contacts", C_pyr, "vs Cmax(10)", C[10], "P3", P3)
    print("pyramid side4 (20) contacts", C_pyr4, "vs Cmax(16) known up to 16")
    print("edge row gain", gain_edge, "per site", per_site_edge, "best 4-site gain", gain_best4, "P4", P4)
    print("HT ratio", {k: mp.nstr(v, 5) for k, v in ht.items()}, "mean", mp.nstr(mean_ht, 5), "P5", P5)
    print("P1", P1, "P2(model has drop?)", P2)
    print("readout comps m=1..9", [readout_components(m) for m in range(1, 10)])

    S = lambda x: mp.nstr(x, 12) if isinstance(x, mp.mpf) else x
    atomic_write_json(os.path.join(HERE, "tetra-fold-magic.witness.json"), {
        "schema": "witness/v1", "q0Anchor": "proton",
        "description": "Tetrahedral alpha folding along the N=Z chain: activation S_alpha, rebound jump, FCC contact counts (diagnostic; AME comparison only).",
        "preregistration": "docs/audits/2026-12-04-tetra-fold-magic-shell-PREREGISTRATION.md",
        "data": {
            "rows": [{k: S(v) for k, v in r.items()} for r in rows],
            "C_max_beam": C, "pyramid3_contacts": C_pyr, "pyramid4_contacts": C_pyr4,
            "edge_row_gain": gain_edge, "edge_row_per_site_gain": per_site_edge, "best_4_site_gain": gain_best4,
            "hafstad_teller_ratio_MeV": {k: S(v) for k, v in ht.items()}, "hafstad_teller_mean_MeV": S(mean_ht),
            "readout_components_m1_9": [readout_components(m) for m in range(1, 10)],
            "production_tet_hole_shell_closures_A": tet_hole_shells,
            "tetrahedral_pyramid_closures_A": pyramid_closures,
            "strong_part_rebound_model_by_n": {str(k): S(v) for k, v in strong_reb.items()},
            "rms_rebound_model": S(rms(mreb)), "rms_rebound_ame_n3plus": S(rms(areb)), "D1_reeval_vs_witness": S(D1),
            "verdicts": {"P1": {str(k): v for k, v in P1.items()}, "P2_model_drop": {str(k): v for k, v in P2.items()},
                         "P3": P3, "P4": P4, "P5": P5},
        },
    })
