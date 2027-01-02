"""Complement invariance of the strong cell counts (preregistered: PREREGISTRATION.md).

Integer cell counts keyed by radical id only; no physical constant enters.
"""
import json
import sys
from collections import Counter
from pathlib import Path
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    build_fcc_shell_ordering, precompute_complex_for_a)

A_MAX = 40


def counts(comp, is_p, face_rule=lambda s: s in (1, 2)):
    ek, tk, qk, hk = comp["edge_keys"], comp["tri_keys"], comp["tet_keys"], comp["hinge_keys"]
    return {
        "edge": Counter(ek[n] for n, (u, v, _c) in enumerate(comp["edge_caps"]) if is_p[u] != is_p[v]),
        "face": Counter(tk[n] for n, (i, j, k, _c) in enumerate(comp["tri_caps"])
                        if face_rule(is_p[i] + is_p[j] + is_p[k])),
        "tet": Counter(qk[n] for n, (i, j, k, m, _c) in enumerate(comp["tet_caps"])
                       if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2),
        "hinge": Counter(hk[n] for n, (_u, _v, t1, t2, _c) in enumerate(comp["hinge_caps"])
                         if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2),
    }


def main():
    pts = build_fcc_shell_ordering(A_MAX + 16)
    h1_fail, h2_pairs, n_fail = [], [], 0
    for a in range(2, A_MAX + 1):
        comp = precompute_complex_for_a(a, pts, {})
        order = comp["p_pref"] + comp["n_pref"]
        lab = {}
        for z in range(a + 1):
            is_p = [False] * a
            for idx in order[:z]:
                is_p[idx] = True
            comp_lab = [not x for x in is_p]
            c, cc = counts(comp, is_p), counts(comp, comp_lab)
            if c != cc:
                h1_fail.append([a, z])
            if counts(comp, is_p, lambda s: s == 1)["face"] != counts(comp, comp_lab, lambda s: s == 1)["face"]:
                n_fail += 1
            lab[z] = c
        for z in range(a // 2 + 1):
            if lab[z] != lab[a - z]:
                diff = [k for k in lab[z] if lab[z][k] != lab[a - z][k]]
                h2_pairs.append({"A": a, "Z": z, "N": a - z, "differ": diff})
    out = {
        "A_range": [2, A_MAX],
        "H1_complement_invariance": {"holds": not h1_fail, "failures": h1_fail},
        "H2_placement_asymmetry": {"holds": bool(h2_pairs), "n_pairs": len(h2_pairs),
                                   "pairs": h2_pairs},
        "N_negative_control_face_eq1": {"fails_as_expected": n_fail > 0, "n_noninvariant": n_fail},
    }
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "independent", reason="reads no value of q0: integer simplicial cell counts on FCC lattice placements only")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python", q0_anchor="independent")
    (HERE / "strong-count-complement.witness.json").write_text(json.dumps(_payload, indent=1) + "\n")
    print(json.dumps({k: (v if k == "A_range" else {kk: vv for kk, vv in v.items() if kk != "pairs"})
                      for k, v in out.items()}, indent=1))
    print("differing types:", Counter(t for p in h2_pairs for t in p["differ"]))
    print("first pairs:", [(p["A"], p["Z"]) for p in h2_pairs[:15]])


if __name__ == "__main__":
    main()
