"""T5 of PREREGISTRATION.md (Addendum 2): Coulomb radius arms on production arm_4, comparison only.

Runs the production producer's own source with r0 = c * lambda_pi in place of r0 = lambda_pi,
and read-only hooks that record arm_4's per-nuclide binding, Coulomb and symmetry terms.
The producer's witness is never written. Usage: t5_coulomb_arms.py C0|C1|C2|C3
"""
import json, sys, statistics as st
from pathlib import Path
import numpy as np
from collections import defaultdict

HERE = Path(__file__).resolve().parent
NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
SRC = PROD.read_text(encoding="utf-8")
ARMS = {
    "C0": "one",
    "C1": "mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two)",
    "C2": "q0 ** 2",
    "C3": "mp.cbrt(three / two)",
}
arm = sys.argv[1]
edits = [
    ("    r0_pi_fm = lam_pi_fm\n", f"    _H['c'] = {ARMS[arm]}\n    r0_pi_fm = _H['c'] * lam_pi_fm\n"),
    ("            bmap[(zi, ni)] = (\n                am * a_vol_tfcg",
     "            if arm_name.startswith('arm_4'):\n"
     "                _H.setdefault('terms', {})[(zi, ni)] = (ec_val, e_sym_val)\n"
     "            bmap[(zi, ni)] = (\n                am * a_vol_tfcg"),
    ("        arms_out[arm_name] = {\n",
     "        if arm_name.startswith('arm_4'):\n            _H['bmap'] = dict(bmap)\n        arms_out[arm_name] = {\n"),
    ("            wkb = froman_prolate_wkb_half_life(\n",
     "            wkb = _wkb_or_nan(\n"),
    ("    out_path = wb.save()", "    _H['arms'] = clean_arms_out\n    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
]
src = SRC
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)
sys.path[:0] = [str(NUC), str(NUC.parent)]
# The WKB half-life benchmark (6 emitters) needs Q_alpha > 0; an arm can drive it negative.
# Then report the half-life as NaN rather than abort: T5 does not score the WKB benchmark.
def _wkb_or_nan(*a):
    import mpmath as _mp
    from radial_star_qalpha_and_prolate_wkb_probe import froman_prolate_wkb_half_life as _f
    try:
        return _f(*a)
    except TypeError:
        return {"T_half_prolate_s": _mp.nan}
g = {"_wkb_or_nan": _wkb_or_nan, "__name__": "t5_probe", "__file__": str(PROD), "_H": {}}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H, mp = g["_H"], g["mp"]
a4 = H["arms"]["arm_4_combined_ln_shared_hf_pauli_y1"]
ame = {(e["Z"], e["N"]): e for e in json.loads((HERE.parents[1] / "data" / "ame2020.json").read_text())["entries"]}
rows = []
for (z, n), (ec, es) in H["terms"].items():
    e = ame.get((z, n))
    if not e or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
        continue
    a = z + n
    b_ame = float(e["binding_energy_per_A_keV"]) * a / 1000
    rows.append((a, float(H["bmap"][(z, n)]) - b_ame, float(ec), -float(es)))
band = lambda lo, hi: st.median([d for a, d, *_ in rows if lo <= a <= hi])
byA = defaultdict(list)
for r in rows:
    byA[r[0]].append(r)
As = sorted(a for a, rs in byA.items() if a >= 100 and len(rs) >= 5)
X, y = [], []
for i, a in enumerate(As):
    for _, d, ec, es in byA[a]:
        oh = [0.0] * len(As); oh[i] = 1.0
        X.append(oh + [ec, es]); y.append(d)
X, y = np.array(X), np.array(y)
coef, *_ = np.linalg.lstsq(X, y, rcond=None)
s2 = ((y - X @ coef) ** 2).sum() / (len(y) - X.shape[1])
cov = s2 * np.linalg.inv(X.T @ X)
out = {
    "arm": arm, "c": mp.nstr(H["c"], 10),
    "binding_2548_median_pct": a4["binding_2548_median_pct"],
    "signed_median_dB_MeV": {"A57-150": band(57, 150), "A151-208": band(151, 208), "A>208": band(209, 999)},
    "qalpha_1051_median_pct": a4["qalpha_1051_median_pct"],
    "qbeta_1009_canonical_median_pct": a4["qbeta_1009_canonical_median_pct"],
    "qbeta_1013_unified_median_pct": a4["qbeta_1013_unified_median_pct"],
    "T4_refit": {"n_nuclides": len(y), "kappa_C": coef[-2], "kappa_C_se": float(np.sqrt(cov[-2, -2])),
                 "kappa_S": coef[-1], "kappa_S_se": float(np.sqrt(cov[-1, -1]))},
}
(HERE / f"t5-{arm}.json").write_text(json.dumps(out, indent=1, default=float))
print(json.dumps(out, indent=1, default=float))
