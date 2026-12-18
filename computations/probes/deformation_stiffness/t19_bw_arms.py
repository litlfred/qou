"""T19 (PREREGISTRATION.md Addendum 1): arm_4 with its quadrupole deformation term scaled by f.

Usage: t19_bw_arms.py K0|K2|KS|K2S. Runs the production source read-only, with arm_4's
db_def quadrupole part multiplied by f, and dumps arm_4's medians and per-nuclide binding
to t19-<arm>-raw.json. The producer's witness is never written.
"""
import sys
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
_QOU_SUB_PY = str(HERE.parents[2] / "tools" / "qou-substrate" / "python")
if _QOU_SUB_PY not in sys.path:
    sys.path.insert(0, _QOU_SUB_PY)
from qou_substrate.witness import atomic_write_json  # noqa: E402
NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
F = {"K0": 1, "K2": 2, "KS": -1, "K2S": -2}
arm = sys.argv[1]
f = F[arm]
src = PROD.read_text(encoding="utf-8")
edits = [
    ("            db_def = (y20_norm / two) * c2_bw * (b2_eff ** 2)\n",
     "            db_def = (mp.mpf(_F) if arm_name.startswith('arm_4') else one) * (y20_norm / two) * c2_bw * (b2_eff ** 2)\n"),
    ("        arms_out[arm_name] = {\n",
     "        if arm_name.startswith('arm_4'):\n            _H['bmap'] = dict(bmap)\n        arms_out[arm_name] = {\n"),
    ("    out_path = wb.save()", "    _H['arms'] = clean_arms_out\n    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
    ("            wkb = froman_prolate_wkb_half_life(\n", "            wkb = _wkb_or_nan(\n"),
]
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)

def _wkb_or_nan(*a):
    from radial_star_qalpha_and_prolate_wkb_probe import froman_prolate_wkb_half_life as _f
    try:
        return _f(*a)
    except TypeError:
        return {"T_half_prolate_s": mp.nan}

sys.path[:0] = [str(NUC), str(NUC.parent)]
g = {"__name__": "t19_probe", "__file__": str(PROD), "_H": {}, "_wkb_or_nan": _wkb_or_nan, "_F": f}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H = g["_H"]
a4 = H["arms"]["arm_4_combined_ln_shared_hf_pauli_y1"]
out = {"arm": arm, "f": f, "binding_2548_median_pct": a4["binding_2548_median_pct"][:12],
       "qalpha_1051_median_pct": a4["qalpha_1051_median_pct"][:12],
       "qbeta_1009_canonical_median_pct": a4["qbeta_1009_canonical_median_pct"][:12],
       "bmap": {f"{z},{n}": float(b) for (z, n), b in H["bmap"].items()}}
atomic_write_json(HERE / f"t19-{arm}-raw.json", out, indent=2, ensure_ascii=True)
print({k: v for k, v in out.items() if k != "bmap"})
