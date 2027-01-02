#!/usr/bin/env python3
"""Preregistered test (PREREGISTRATION.md): do two-nucleon Tait networks W(k0,k1;m) give c=3?"""
from __future__ import annotations
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB
from qou_substrate.witness import q0_stamped
from qou_substrate.precision import set_compute_dps  # noqa: E402
import json, sys
from pathlib import Path
_ROOT = Path(__file__).resolve().parents[3]
for _rel in ("tools/qou-substrate/python", "computations/substrate", "computations/probes", "computations"):
    sys.path.insert(0, str(_ROOT / _rel))
import mpmath as mp
from qou_substrate.constants import q_at
from high_energy_folding_rebound_probe import build_h6_tait_edges, eff_res_mp

WORK_DPS = 80
set_compute_dps(WORK_DPS)
# The needed strengths c (k'=3), read from their producer instead of pasted to
# 7 digits (bean qou-q5pf).
_NEEDED = json.loads((Path(__file__).resolve().parent.parent / "repulsive_partner_bond"
                      / "repulsive-partner.witness.json").read_text())["needed_c"]
TARGETS = {"c_d32": mp.mpf(_NEEDED["k'=3,d=3/2"]), "c_dstar": mp.mpf(_NEEDED["k'=3,d=d*"])}
WIN = mp.mpf("0.03")

def main():
    set_compute_dps(WORK_DPS)
    q0 = q_at(dps=WORK_DPS)
    rows = []
    for wname, (cp, cn) in {"unit": (mp.mpf(1), mp.mpf(1)), "chiral": (q0, 1 / q0)}.items():
        for k0 in (1, 2, 3):
            for k1 in (1, 2, 3):
                for m in (0, 1, 2):
                    try:
                        nv, edges, a, b, _ = build_h6_tait_edges(k0, k1, m, cp, cn)
                        ceff = 1 / eff_res_mp(nv, edges, a, b)
                    except Exception as e:  # disconnected / singular
                        rows.append({"w": wname, "k0": k0, "k1": k1, "m": m, "error": str(e)[:60]})
                        continue
                    tot = sum(c for _, _, c in edges)
                    rows.append({"w": wname, "k0": k0, "k1": k1, "m": m,
                                 "ceff": ceff, "tot": tot})
    hits, ncmp, nval = [], 0, 0
    for r in rows:
        if "error" in r:
            continue
        vals = {"ceff": r["ceff"], "1/ceff": 1 / r["ceff"], "tot": r["tot"], "1/tot": 1 / r["tot"]}
        for qn, v in vals.items():
            nval += 1
            for tn, t in TARGETS.items():
                ncmp += 1
                if abs(v / t - 1) <= WIN:
                    hits.append({**{k: r[k] for k in ("w", "k0", "k1", "m")}, "q": qn,
                                 "value": mp.nstr(v, 8), "target": tn})
    chance = ncmp * 2 * mp.mpf("0.0296") / mp.log(1000)
    corpus = [r for r in rows if r["w"] == "chiral" and (r["k0"], r["k1"], r["m"]) == (3, 3, 1)][0]
    out = {"n_words_weights": len(rows), "n_values": nval, "n_comparisons": ncmp,
           "chance_expected_hits": mp.nstr(chance, 4), "n_hits": len(hits), "hits": hits,
           "n_errors": sum("error" in r for r in rows),
           "W331_chiral": {"ceff": mp.nstr(corpus["ceff"], 8), "tot": mp.nstr(corpus["tot"], 8)},
           "range_of_values": {"ceff": [mp.nstr(min(r["ceff"] for r in rows if "ceff" in r), 5),
                                        mp.nstr(max(r["ceff"] for r in rows if "ceff" in r), 5)],
                               "tot": [mp.nstr(min(r["tot"] for r in rows if "tot" in r), 5),
                                       mp.nstr(max(r["tot"] for r in rows if "tot" in r), 5)]}}
    Path(__file__).with_name("k6-network.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1, default=_mpf_strict_json_default))
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
main()
