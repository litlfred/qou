#!/usr/bin/env python3
"""Half-amplitude rule consistency (bean qou-mbfv). See PREREGISTRATION.md. mpmath, exact closed forms."""
from qou_substrate.witness import q0_stamped
import json, sys
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "surface_width_from_strands"))
import surface_width_probe as SW  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
mp = SW.mp
n = lambda x, k=6: mp.nstr(x, k)  # noqa: E731
ln2 = mp.log(2)
rule = {"single strand tau=1": ln2, "pair bond tau=1/2 (= r_s by construction)": ln2 / 2, "triple bond tau=1/3": ln2 / 3, "quad bond tau=1/4": ln2 / 4}
cfcc = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
corpus = {"a": mp.mpf(1) / 2, "contact": mp.mpf(1), "d": mp.mpf(3) / 2, "R_N": mp.mpf(3) / 4, "c_fcc": cfcc, "R_cell/2": cfcc / 2,
          "r_s(3/2)": mp.mpf(3) / 4 * (2 * mp.sqrt(3) - 3)}
hits = []
for rn, rv in rule.items():
    for cn, cv in corpus.items():
        if abs(rv / cv - 1) < mp.mpf("0.03"):
            hits.append((rn, cn, n(rv), n(cv), n((rv / cv - 1) * 100, 3)))
non_construct = [h for h in hits if not h[0].startswith("pair bond")]
# chance: grid of 4 rule lengths x 7 corpus lengths, log-uniform in [0.2, 2], window +-3 % : P(one pair) = ln(1.03/0.97)/ln(10)
p = mp.log(mp.mpf("1.03") / mp.mpf("0.97")) / mp.log(10)
exp_hits = 28 * p
out = {"rule_lengths": {k: n(v) for k, v in rule.items()}, "corpus_lengths": {k: n(v) for k, v in corpus.items()},
       "hits_within_3pct": hits, "expected_by_chance_28_pairs": n(exp_hits, 3),
       "e_minus_2a": n(mp.exp(-1), 6), "half": "0.5",
       "checks": {"H1_by_construction_present": any(h[0].startswith("pair bond") for h in hits),
                  "H2_no_independent_hit": len(non_construct) == 0, "H3_ln2_ne_1": bool(ln2 != 1),
                  "H4_reported": True}}
print(json.dumps(out, indent=1))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
(_HERE / "half_rule.witness.json").write_text(json.dumps(_payload, indent=1) + "\n")
