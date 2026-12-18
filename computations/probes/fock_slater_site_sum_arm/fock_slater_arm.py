#!/usr/bin/env python3
"""Fock-Slater exchange on the site-sum Coulomb, with zero-fit CSB (PREREGISTRATION.md, bean qou-pj0t).

Runs production's own producer (`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`) from its
source with the preregistered edits, and scores its arm_4 under arm F0 (unchanged), F1 (site sum x Fock-Slater)
or F2 (F1 + CSB). The producer's witness is never written. mpmath throughout; nothing is fitted.
Usage: fock_slater_arm.py F0|F1|F2
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
NUC = ROOT / "computations" / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
SITE = HERE.parent / "coulomb_fcc_site_radii"
arm = sys.argv[1]
assert arm in ("F0", "F1", "F2"), arm
sys.path[:0] = [str(SITE), str(NUC), str(ROOT / "computations"), str(ROOT / "tools" / "qou-substrate" / "python"),
                str(ROOT / "schemas" / "witness-schema" / "python"), str(ROOT / "computations" / "substrate")]

import mpmath as mp  # noqa: E402

_SS = None
if arm != "F0":
    import sitesum as S  # noqa: E402

    _SS = S.SiteSum(340)
    _D = S.spacings(_SS.C)["D2"]
    _SPREAD = S.spreads(_SS.C)["Y_half"]


def _c_fock_slater():
    return mp.mpf(5) / 4 * (mp.mpf(3) / (2 * mp.pi)) ** (mp.mpf(2) / 3)


def _site_fs_ec(z, a):
    """Site-sum direct Coulomb (Y-half, D2) times the Fock-Slater factor 1 - c_FS (Z^(4/3) - Z) / (Z(Z-1))."""
    if a > 340:
        raise ValueError(f"A = {a} beyond the site table")
    if z < 2:
        return mp.mpf(0)
    zm = mp.mpf(z)
    fs = 1 - _c_fock_slater() * (zm ** (mp.mpf(4) / 3) - zm) / (zm * (zm - 1))
    return mp.mpf(_SS.E_C(z, a, _D, _SPREAD)) * fs


src = PROD.read_text(encoding="utf-8")
yuk = ("    def ec_single_yukawa(z_i: int, a_i: int, r0_fm: mp.mpf) -> mp.mpf:\n"
       "        if z_i < 2 or a_i < 1:\n            return zero\n")
csb_hook = "        def eval_q_alpha_neutral(zp: int, np_: int) -> mp.mpf:\n"
edits = [
    (csb_hook,
     "        if _CSB and arm_name.startswith('arm_4'):\n"
     "            _dl = (q0 - 1) ** 2 * (1 - q0 ** (-4)) / 3\n"
     "            _H['csb_delta'] = _dl\n"
     "            for (_z, _n) in list(bmap):\n"
     "                bmap[(_z, _n)] = bmap[(_z, _n)] + (_dl / 2) * a_vol_tfcg * mp.mpf(_n - _z)\n"
     "        if arm_name.startswith('arm_4'):\n"
     "            _H['bmap'] = dict(bmap)\n"
     "            _H['a_vol'] = a_vol_tfcg\n"
     + csb_hook),
    ("            wkb = froman_prolate_wkb_half_life(\n", "            wkb = _wkb_or_nan(\n"),
    ("    out_path = wb.save()", "    _H['arms'] = clean_arms_out\n    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
]
if arm != "F0":
    edits.append((yuk, yuk + "        if _SITE is not None:\n            return _SITE(z_i, a_i)\n"))
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)


def _wkb_or_nan(*a):
    from radial_star_qalpha_and_prolate_wkb_probe import froman_prolate_wkb_half_life as _f
    try:
        return _f(*a)
    except TypeError:
        return {"T_half_prolate_s": mp.nan}


g = {"_wkb_or_nan": _wkb_or_nan, "__name__": "fock_slater_arm_probe", "__file__": str(PROD), "_H": {},
     "_SITE": _site_fs_ec if arm != "F0" else None, "_CSB": arm == "F2"}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H = g["_H"]
a4 = H["arms"]["arm_4_combined_ln_shared_hf_pauli_y1"]
bmap = H["bmap"]

ame = {}
for e in json.loads((ROOT / "computations" / "data" / "ame2020.json").read_text())["entries"]:
    if e.get("binding_energy_per_A_estimated") or e.get("binding_energy_total_keV") is None:
        continue
    ame[(e["Z"], e["N"])] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000


def _median(xs):
    xs = sorted(xs)
    n = len(xs)
    return xs[n // 2] if n % 2 else (xs[n // 2 - 1] + xs[n // 2]) / 2


rows = [(z + n, bmap[(z, n)] - ame[(z, n)]) for (z, n) in bmap if (z, n) in ame]
band = lambda lo, hi: _median([d for a, d in rows if lo <= a <= hi])  # noqa: E731

# T = 1/2 mirror pairs: proton-rich (Z+1, Z) and neutron-rich (Z, Z+1), both in the producer set and measured.
mirrors = []
for z in range(1, 60):
    nr, pr = (z, z + 1), (z + 1, z)
    if all(k in bmap and k in ame for k in (nr, pr)):
        model = bmap[nr] - bmap[pr]
        meas = ame[nr] - ame[pr]
        mirrors.append({"A": 2 * z + 1, "dB_model_MeV": model, "dB_AME_MeV": meas, "r_MeV": model - meas})

ec208 = _site_fs_ec(82, 208) if arm != "F0" else None
keys = ["binding_2548_median_pct", "binding_2548_mean_pct", "qalpha_1051_median_pct",
        "qalpha_heavy_A_ge_150_median_pct", "qalpha_midheavy_150_to_209_median_pct", "Q_alpha_208Pb_neutral_MeV",
        "wkb_6_emitter_median_abs_dex", "wkb_6_emitter_mean_abs_dex", "benchmarks_6_heavy_alpha",
        "qbeta_1009_canonical_median_pct", "qbeta_1013_unified_median_pct"]
out = {
    "arm": arm,
    "producer_arm_4": {k: a4.get(k) for k in keys if k in a4},
    "E_C_208Pb_site_FS_MeV": ec208,
    "csb_delta": H.get("csb_delta"),
    "csb_208Pb_MeV": (H["csb_delta"] / 2 * H["a_vol"] * 44) if arm == "F2" else None,
    "signed_median_dB_MeV": {"A57-150": band(57, 150), "A151-208": band(151, 208), "A>208": band(209, 999)},
    "mirrors": {"n": len(mirrors), "median_abs_r_MeV": _median([abs(m["r_MeV"]) for m in mirrors]),
                "signed_median_r_MeV": _median([m["r_MeV"] for m in mirrors]),
                "median_dB_AME_MeV": _median([m["dB_AME_MeV"] for m in mirrors]), "pairs": mirrors},
}
txt = json.dumps(out, indent=1, default=lambda v: mp.nstr(v, 12) if isinstance(v, mp.mpf) else str(v))
(HERE / f"arm-{arm}.json").write_text(txt + "\n")
print(txt[:3000])
