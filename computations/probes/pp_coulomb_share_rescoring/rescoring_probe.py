#!/usr/bin/env python3
"""pp-Coulomb share rescoring. Preregistration: PREREGISTRATION.md (written first).
New error = M / T_pp - 1 = (1 + err_D2_a_half) / s - 1, with s = v_C1(pp)/Total from
GFMC Table 5 (Pieper-Wiringa nucl-th/0103005): A=3 649/757, A=7 (T=1/2) 1447/1588.
err_D2_a_half is read from the coulomb_lattice_strand_sum witness (proton pin).
Comparison data only; scope (a). mpmath end to end; the shares are exact rationals."""
from qou_substrate.witness import _mpf_strict_json_default
import json
from pathlib import Path
import mpmath as mp
from qou_substrate.precision import set_compute_dps, fmt
from qou_substrate.witness import q0_stamped

set_compute_dps(40)
HERE = Path(__file__).resolve().parent
src = json.loads((HERE.parent / "coulomb_lattice_strand_sum" / "lattice-strand-sum.witness.json").read_text())
errs = {r["pair"]: mp.mpf(r["err"]["D2/a_half"]) for r in src["rows"]}
SHARE = {"3H/3He": (649, 757), "7Li/7Be": (1447, 1588)}
out = {}
for pair, (num, den) in SHARE.items():
    s = mp.mpf(num) / den
    before = errs[pair]
    after = (1 + before) / s - 1
    out[pair] = {"before": fmt(before), "after": fmt(after), "share": fmt(s)}
    print(pair, "before", mp.nstr(before, 6), "after", mp.nstr(after, 6), "share", mp.nstr(s, 6))
(HERE / "rescoring.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=1, default=_mpf_strict_json_default) + "\n")
