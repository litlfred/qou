"""T12 of PREREGISTRATION.md (Addendum 9): bracket the shell damping exp(-theta^2). Usage: t12_damping_bracket.py D0|D1|D2

Runs the production producer source with only the shell damping factor changed (binding sh_d and Q_beta exp_mid);
dumps arm_4's per-nuclide binding. The producer's witness is never written.
"""
import json, sys
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
from pathlib import Path
HERE = Path(__file__).resolve().parent
NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")
arm = sys.argv[1]
f = {"D0": "mp.exp(-{x})", "D1": "mp.exp(-({x}) / two)", "D2": "one"}[arm]
edits = [
    ("(sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * mp.exp(-th2_sq))", "(sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * " + f.format(x="th2_sq") + ")"),
    ("            exp_mid = mp.exp(-th2_mid)\n", "            exp_mid = " + f.format(x="th2_mid") + "\n"),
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
    import mpmath as _mp
    from radial_star_qalpha_and_prolate_wkb_probe import froman_prolate_wkb_half_life as _f
    try:
        return _f(*a)
    except TypeError:
        return {"T_half_prolate_s": _mp.nan}

sys.path[:0] = [str(NUC), str(NUC.parent)]
g = {"__name__": "t12_probe", "__file__": str(PROD), "_H": {}, "_wkb_or_nan": _wkb_or_nan}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H = g["_H"]
a4 = H["arms"]["arm_4_combined_ln_shared_hf_pauli_y1"]
out = {"arm": arm, "binding_2548_median_pct": a4["binding_2548_median_pct"][:12],
       "qalpha_1051_median_pct": a4["qalpha_1051_median_pct"][:12],
       "qbeta_1009_canonical_median_pct": a4["qbeta_1009_canonical_median_pct"][:12],
       "bmap": {f"{z},{n}": float(b) for (z, n), b in H["bmap"].items()}}
(HERE / f"t12-{arm}-raw.json").write_text(json.dumps(out, default=_mpf_strict_json_default))
print({k: v for k, v in out.items() if k != "bmap"})
