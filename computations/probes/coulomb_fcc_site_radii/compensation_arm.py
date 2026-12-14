#!/usr/bin/env python3
"""Production-compensation arm (PREREGISTRATION.md): arm_4 with its Coulomb energy replaced by the site sum.

Runs the production producer's own source (`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`)
with `ec_single_yukawa(Z, A, r0)` returning the isospin-averaged FCC site-sum E_C(Z, A) at d = (3/2) lam_pi and
the arm's nucleon spread, everywhere arm_4 calls it. All other terms are held. Reports the PR #14257 T5 metrics
and the T10 bulk gap (same code paths as those scripts). The producer's witness is never written.
Usage: compensation_arm.py C0|X_half|X4      (C0 = production unchanged, the reproduction check)
"""
import json
import statistics as st
import sys
from collections import defaultdict
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
sys.path.insert(0, str(HERE))
arm = sys.argv[1]
SPREAD = {"X_half": "Y_half", "X4": "Y4"}.get(arm)

_SS = None
if SPREAD:
    import sitesum as S
    _SS = S.SiteSum(340)
    _D = S.spacings(_SS.C)["D2"]
    _A = S.spreads(_SS.C)[SPREAD]


def _site_ec(z, a):
    if a > 340:
        raise ValueError(f"A = {a} beyond the site table")
    import mpmath as _mp
    return _mp.mpf(_SS.E_C(z, a, _D, _A))


src = PROD.read_text(encoding="utf-8")
yuk = ("    def ec_single_yukawa(z_i: int, a_i: int, r0_fm: mp.mpf) -> mp.mpf:\n"
       "        if z_i < 2 or a_i < 1:\n            return zero\n")
edits = [
    ("            bmap[(zi, ni)] = (\n                am * a_vol_tfcg",
     "            if arm_name.startswith('arm_4'):\n"
     "                _H.setdefault('terms', {})[(zi, ni)] = (ec_val, e_sym_val)\n"
     "            bmap[(zi, ni)] = (\n                am * a_vol_tfcg"),
    ("        arms_out[arm_name] = {\n",
     "        if arm_name.startswith('arm_4'):\n            _H['bmap'] = dict(bmap)\n        arms_out[arm_name] = {\n"),
    ("            wkb = froman_prolate_wkb_half_life(\n", "            wkb = _wkb_or_nan(\n"),
    ("    out_path = wb.save()", "    _H['arms'] = clean_arms_out\n    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
]
if SPREAD:
    edits.append((yuk, yuk + "        if _SITE is not None:\n            return _SITE(z_i, a_i)\n"))
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)
sys.path[:0] = [str(NUC), str(NUC.parent)]


def _wkb_or_nan(*a):
    import mpmath as _mp
    from radial_star_qalpha_and_prolate_wkb_probe import froman_prolate_wkb_half_life as _f
    try:
        return _f(*a)
    except TypeError:
        return {"T_half_prolate_s": _mp.nan}


g = {"_wkb_or_nan": _wkb_or_nan, "__name__": "site_comp_probe", "__file__": str(PROD), "_H": {},
     "_SITE": _site_ec if SPREAD else None}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H = g["_H"]
a4 = H["arms"]["arm_4_combined_ln_shared_hf_pauli_y1"]
ame = {(e["Z"], e["N"]): e for e in json.loads((HERE.parents[1] / "data" / "ame2020.json").read_text())["entries"]}
rows = []
for (z, n), (ec, es) in H["terms"].items():
    e = ame.get((z, n))
    if not e or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
        continue
    a = z + n
    rows.append((a, float(H["bmap"][(z, n)]) - float(e["binding_energy_per_A_keV"]) * a / 1000, float(ec), -float(es), z, n))
band = lambda lo, hi: st.median([d for a, d, *_ in rows if lo <= a <= hi])  # noqa: E731
# T4/T5 isobar refit (diagnostic of the residual; nothing returns to the model)
byA = defaultdict(list)
for r in rows:
    byA[r[0]].append(r)
As = sorted(a for a, rs in byA.items() if a >= 100 and len(rs) >= 5)
X, y = [], []
for i, a in enumerate(As):
    for _, d, ec, es, *_ in byA[a]:
        oh = [0.0] * len(As)
        oh[i] = 1.0
        X.append(oh + [ec, es])
        y.append(d)
X, y = np.array(X), np.array(y)
coef, *_ = np.linalg.lstsq(X, y, rcond=None)
s2 = ((y - X @ coef) ** 2).sum() / (len(y) - X.shape[1])
cov = s2 * np.linalg.inv(X.T @ X)
# T10 bulk gap dB = g_v A + g_s A^(2/3) over measured bulk A >= 57 (diagnostic)
cls = g["classify_nuclear_phase"]
bulk = [(a, d) for a, d, _ec, _es, z, n in rows if a >= 57 and cls(z, n) == "bulkFccHoneycomb"]
Ab = np.array([a for a, _ in bulk], float)
db = np.array([d for _, d in bulk])
Xg = np.c_[Ab, Ab ** (2 / 3)]
cg, *_ = np.linalg.lstsq(Xg, db, rcond=None)
s2g = ((db - Xg @ cg) ** 2).sum() / (len(db) - 2)
seg = np.sqrt(np.diag(s2g * np.linalg.inv(Xg.T @ Xg)))
ec208 = [ec for a, _d, ec, _es, z, _n in rows if a == 208 and z == 82]
out = {
    "arm": arm, "spread": SPREAD, "spacing": "D2 = (3/2) lam_pi" if SPREAD else "production ball, c = 1",
    "E_C_208Pb_MeV": ec208[0] if ec208 else None,
    "binding_2548_median_pct": a4["binding_2548_median_pct"],
    "signed_median_dB_MeV": {"A57-150": band(57, 150), "A151-208": band(151, 208), "A>208": band(209, 999)},
    "qalpha_1051_median_pct": a4["qalpha_1051_median_pct"],
    "qbeta_1009_canonical_median_pct": a4["qbeta_1009_canonical_median_pct"],
    "qbeta_1013_unified_median_pct": a4["qbeta_1013_unified_median_pct"],
    "T5_isobar_refit": {"n": len(y), "kappa_C": coef[-2], "kappa_C_se": float(np.sqrt(cov[-2, -2])),
                        "kappa_S": coef[-1], "kappa_S_se": float(np.sqrt(cov[-1, -1]))},
    "T10_bulk_gap": {"n": len(db), "g_v": float(cg[0]), "g_v_se": float(seg[0]), "g_s": float(cg[1]),
                     "g_s_se": float(seg[1]), "rms_MeV": float(np.sqrt(s2g))},
}
(HERE / f"compensation-{arm}.json").write_text(json.dumps(out, indent=1, default=float) + "\n")
print(json.dumps(out, indent=1, default=float))
