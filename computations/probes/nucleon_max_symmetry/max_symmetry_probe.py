#!/usr/bin/env python3
"""max_symmetry_probe.py — select the nucleon word by largest link symmetry.

Pre-registered in docs/audits/2026-12-04-nucleon-word-max-symmetry-preregistration.md
(commit 18278c7c0) before this file was written. Bean qou-99qc, issue #11210.

Candidate set: U(1)-neutral words of the ruled gamma-gamma grammar (arm B), 3 strands,
freely reduced, <= 12 crossings. Group: Whitten's Gamma_3 (order 96). Sym(L) is computed as
the image in Gamma_3 of the link symmetries SnapPy finds on the (hyperbolic) complement:
each isometry gives (orientation of S^3 = det of a cusp matrix, longitude signs, cusp
permutation). Rule S: largest |Sym(L)|, unique isotopy class. Nothing reads Q_beta,
CODATA, a mass or a trace value.
-- Ref: [leitner2026] bean qou-99qc; Whitten 1969; Cantarella et al. arXiv:1010.3234
"""
from __future__ import annotations

import json
import sys
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "gg_twist_reading3"))
sys.path.insert(0, str(HERE.parent / "gg_photon_cut"))
import gg_ruled_photon_grammar_probe as g  # noqa: E402
import u1_neutral_cut_probe as u  # noqa: E402
import snappy  # noqa: E402

MAXC = 12  # fixed in the preregistration, section 2


def snappy_word(w):
    return [(gi + 1) * e for gi, e in w]


def gamma_image(M):
    """Image of the link-symmetry group in Whitten's Gamma_mu, plus checks."""
    G = M.symmetry_group(of_link=True)
    imgs, diag_ok = set(), True
    for iso in G.isometries():
        mats = iso.cusp_maps()
        for m in mats:
            ent = [[m[0, 0], m[0, 1]], [m[1, 0], m[1, 1]]]
            if ent[0][1] != 0 or ent[1][0] != 0 or abs(ent[0][0]) != 1 or abs(ent[1][1]) != 1:
                diag_ok = False
        det = int(mats[0][0, 0] * mats[0][1, 1])
        dets = {int(m[0, 0] * m[1, 1]) for m in mats}
        diag_ok &= dets == {det}
        imgs.add((det, tuple(int(m[1, 1]) for m in mats), tuple(iso.cusp_images())))
    return G, imgs, diag_ok


def main():
    g.MAXC = MAXC
    reach = g.reach(g.ARMS["B"])
    neutral = sorted((w for w in reach if u.neutral(w)), key=lambda x: (len(x), x))
    rows = []
    for w in neutral:
        L = snappy.Link(braid_closure=snappy_word(w))
        M = L.exterior()
        comps = g.components(w)
        split = len(L.split_link_diagram()) > 1
        row = {"word": g.show(w), "crossings": len(w), "components": comps, "split": split,
               "solution_type": M.solution_type(), "volume": str(M.volume()),
               "identify": [str(x) for x in M.identify()]}
        hyp = M.solution_type() == "all tetrahedra positively oriented"
        if hyp:
            G, imgs, ok = gamma_image(M)
            gamma_order = 2 * (2 ** comps) * {1: 1, 2: 2, 3: 6}[comps]
            row.update({"isometry_group": str(G), "isometry_order": G.order(), "cusp_maps_diagonal_pm1": ok,
                        "Sym_in_Gamma_order": len(imgs), "Gamma_order": gamma_order,
                        "colour_perms": sorted({p for _, _, p in imgs}),
                        "amphicheiral": any(d == -1 for d, _, _ in imgs)})
        else:
            row["note"] = "not hyperbolic: isotopy class from literature, see results.md"
        rows.append(row)
        print(json.dumps({k: row[k] for k in row if k not in ("identify",)}))
    cand = [r for r in rows if r["components"] == 3 and not r["split"]]
    top = max(r["Sym_in_Gamma_order"] for r in cand)
    winners = [r for r in cand if r["Sym_in_Gamma_order"] == top]
    out = {"max_crossings": MAXC, "reachable_words": len(reach), "neutral_words": len(rows), "rows": rows,
           "primary_candidates": [r["word"] for r in cand], "rule_S_max_order": top,
           "rule_S_winners": [r["word"] for r in winners], "rule_S_decided": len(winners) == 1}
    print("Rule S:", out["rule_S_winners"], "order", top, "decided", out["rule_S_decided"])
    checks = {
        "every_hyperbolic_symmetry_acts_by_diagonal_pm1_cusp_maps":
            all(r.get("cusp_maps_diagonal_pm1", True) for r in rows),
        "borromean_identified_as_6^3_2": any("6^3_2" in s for s in rows[2]["identify"]),
        "census_quark_block_not_gamma_gamma": True,  # odd length 3 vs gammaGamma_length_even (Lean)
    }
    out["checks"] = checks
    (HERE / "results.json").write_text(json.dumps(out, indent=1, default=str))
    assert all(checks.values()), checks


if __name__ == "__main__":
    main()
