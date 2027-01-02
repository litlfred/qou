#!/usr/bin/env python3
"""Addendum 1: light-sector odd-even staggering with and without the light pairing (kramers) term.

Runs the production producer as is (P) and with the two light-only kramers uses set to 0 (K0); bulk pu untouched.
Three-point neutron gaps on non-bulk nuclides; AME only as a comparison label. mpmath; no fit; nothing wired.
Usage: light_k0.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
REPO = COMP.parent
for _rel in ("tools/qou-substrate/python", "schemas/witness-schema/python", "computations/substrate", "computations"):
    if str(REPO / _rel) not in sys.path:
        sys.path.insert(0, str(REPO / _rel))
from _precision import set_compute_dps  # noqa: E402

set_compute_dps(85)
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
sys.path[:0] = [str(NUC), str(COMP)]
import mpmath as mp  # noqa: E402

BASE_EDITS = [
    ("        arms_out[arm_name] = {\n",
     "        if arm_name.startswith('arm_4'):\n            _H['bmap'] = dict(bmap)\n        arms_out[arm_name] = {\n"),
    ("    out_path = wb.save()", "    out_path = '(not saved)'"),
]
K0_EDITS = [
    ("        pu_l = kramers_scale / mp.sqrt(mp.mpf(a_val))\n", "        pu_l = zero\n"),
    ("    b_k4_singlet_y1 = b_k4_tfcg + (kramers_scale / two) - ec_single_yukawa(2, 4, r0_pi_fm)\n",
     "    b_k4_singlet_y1 = b_k4_tfcg - ec_single_yukawa(2, 4, r0_pi_fm)\n"),
]


def run(k0):
    src = PROD.read_text(encoding="utf-8")
    for a, b in BASE_EDITS + (K0_EDITS if k0 else []):
        assert src.count(a) == 1, a
        src = src.replace(a, b, 1)
    g = {"__name__": "light_k0", "__file__": str(PROD), "_H": {}}
    exec(compile(src, str(PROD), "exec"), g)
    g["main"]()
    set_compute_dps(85)
    return g["_H"]["bmap"], g["classify_nuclear_phase"]


def median(v):
    v = sorted(v)
    m = len(v) // 2
    return v[m] if len(v) % 2 else (v[m - 1] + v[m]) / 2


def d3(B, z, n):
    if not all((z, k) in B for k in (n - 1, n, n + 1)):
        return None
    return -((-1) ** n) * (B[(z, n + 1)] - 2 * B[(z, n)] + B[(z, n - 1)]) / 2


bP, cls = run(False)
bK, _ = run(True)
ame_raw = json.loads((COMP / "data" / "ame2020.json").read_text(encoding="utf-8"), parse_float=str)["entries"]
bA = {(e["Z"], e["N"]): mp.mpf(str(e["binding_energy_per_A_keV"])) * (e["Z"] + e["N"]) / 1000 for e in ame_raw
      if e.get("binding_energy_per_A_keV") is not None and not e.get("binding_energy_per_A_estimated")}
rows = []
for (z, n) in sorted(bP):
    if z < 1 or n < 2 or cls(z, n) == "bulkFccHoneycomb":
        continue
    vals = [d3(B, z, n) for B in (bK, bP, bA)]
    if None in vals:
        continue
    rows.append({"Z": z, "N": n, "A": z + n, "K0": vals[0], "P": vals[1], "AME": vals[2]})
out = {"n_rows": len(rows), "rows": rows, "medians": {}}
for par, lab in ((1, "odd_N"), (0, "even_N")):
    sel = [r for r in rows if r["N"] % 2 == par]
    if sel:
        out["medians"][lab] = {k: median([r[k] for r in sel]) for k in ("K0", "P", "AME")} | {"n": len(sel)}
he = (2, 2)
out["He4"] = {"P": bP[he], "K0": bK[he], "AME": bA[he]}
odd = out["medians"].get("odd_N", {})
out["P1_holds"] = bool(odd and odd["K0"] > 0)
out["P2_holds"] = bool(odd and odd["K0"] >= odd["AME"] / 2)
print(json.dumps({k: v for k, v in out.items() if k != "rows"}, indent=1, default=lambda x: mp.nstr(x, 8)))
(HERE / "light_k0.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 20)) + "\n")
