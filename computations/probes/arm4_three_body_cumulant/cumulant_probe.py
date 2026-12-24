#!/usr/bin/env python3
"""Sign of production's connected 3-body cumulant (PREREGISTRATION.md, bean qou-edt7).

Runs production's producer (lipkin_nogami_shared_core_qbeta_qalpha_probe.py) from its source, unchanged
except that it keeps arm_4's binding map and does not write its witness, and forms the Ursell cumulants
b2, b3, b4 from 2H, 3H, 3He, 4He. AME2020 values are computed the same way, for comparison only.
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
NUC = ROOT / "computations" / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
sys.path[:0] = [str(NUC), str(ROOT / "computations")]

import mpmath as mp  # noqa: E402

src = PROD.read_text(encoding="utf-8")
hook = "        def eval_q_alpha_neutral(zp: int, np_: int) -> mp.mpf:\n"
edits = [
    (hook, "        if arm_name.startswith('arm_4'):\n            _H['bmap'] = dict(bmap)\n" + hook),
    ("    out_path = wb.save()", "    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
]
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)
g = {"__name__": "arm4_cumulant_probe", "__file__": str(PROD), "_H": {}}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
bmap = g["_H"]["bmap"]

ame = {}
for e in json.loads((ROOT / "computations" / "data" / "ame2020.json").read_text())["entries"]:
    if e.get("binding_energy_total_keV") is not None:
        ame[(e["Z"], e["N"])] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000

KEYS = {"2H": (1, 1), "3H": (1, 2), "3He": (2, 1), "4He": (2, 2)}


def cumulants(B):
    b2 = B["2H"]
    b3 = (B["3H"] + B["3He"]) / 2 - 3 * b2
    b4 = B["4He"] - 6 * b2 - 4 * b3
    return {"b2": b2, "b3": b3, "b4": b4}


def pick(src_map):
    out = {}
    for k, zn in KEYS.items():
        if zn not in src_map:
            raise KeyError(f"{k} {zn} not in the map")
        out[k] = src_map[zn]
    return out


Bm = pick(bmap)
Ba = pick(ame)
cm, ca = cumulants(Bm), cumulants(Ba)
res = {
    "B_arm4_MeV": Bm, "B_AME2020_MeV": Ba,
    "cumulants_arm4_MeV": cm, "cumulants_AME2020_MeV": ca,
    "b3_arm4_positive": bool(cm["b3"] > 0),
    "verdict": "arm_4 escapes the trilemma (b3 > 0)" if cm["b3"] > 0 else "trilemma still binds production (b3 <= 0)",
}
txt = json.dumps(res, indent=1, default=lambda v: mp.nstr(v, 12) if isinstance(v, mp.mpf) else str(v))
(HERE / "cumulant.out.json").write_text(txt + "\n")
print(txt)
