#!/usr/bin/env python3
"""σ for law H from structure (B1–B4). See PREREGISTRATION.md. mpmath, proton pin."""
from __future__ import annotations
import json
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402  (q0-anchor refill ratchet)
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
for p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "computations", _ROOT / "computations" / "substrate"):
    sys.path.insert(0, str(p))
import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(50)
import coulomb_energy as CE  # noqa: E402
import mirror_nuclei_coulomb_systematics as MIR  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps(50)


def main() -> int:
    q0 = q_at(dps=50)
    three, four, two = mp.mpf(3), mp.mpf(4), mp.mpf(2)
    cf = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / 2
    anchor = mp.sqrt(mp.cbrt(3) ** 2 * (q0 ** 4 - cf ** 2) / 5)
    G = mp.mpf("0.0787451")  # rhombic dodecahedron normalised second moment (Conway–Sloane)
    V = four * mp.pi / 3 * cf ** 3
    cand = {"B1_bond_amp_sq": mp.mpf(1), "B2_amp_as_density": mp.mpf(2),
            "B3_yukawa_amp_sq": 1 / mp.sqrt(6), "B4_fcc_voronoi": mp.sqrt(G * V ** (mp.mpf(2) / 3)),
            "anchor_lawH": anchor}
    out = {"c_fcc": mp.nstr(cf, 15), "anchor_sigma_over_lam": mp.nstr(anchor, 15), "rows": {}}
    print(f"anchor σ/λ̄ = {mp.nstr(anchor,6)}  (λ̄_π = {mp.nstr(CE.LAMBDA_BAR_PI_FM,6)} fm)")
    meds = {}
    for k, s in cand.items():
        c = lambda A: mp.sqrt(cf ** 2 + 5 * s ** 2 / mp.cbrt(A) ** 2)  # noqa: E731
        errs = []
        for nm, z1, z2, A in MIR.PAIRS:
            split = MIR.split_ame(z1, z2, A)
            d1 = mp.mpf(CE.mirror_displacement_mev(z2, z1, A, cell="one"))
            errs.append(d1 / c(A) / split - 1)
        sa = sorted(abs(e) for e in errs); med = (sa[3] + sa[4]) / 2; meds[k] = med
        out["rows"][k] = {"sigma_over_lam": mp.nstr(s, 12), "sigma_fm": mp.nstr(s * CE.LAMBDA_BAR_PI_FM, 8),
                          "rel_to_anchor": mp.nstr(s / anchor - 1, 8), "c3": mp.nstr(c(3), 8),
                          "err_3H": mp.nstr(errs[0], 8), "mirror_median_abs": mp.nstr(med, 8)}
        print(f"{k:<18} σ={mp.nstr(s,5):>7} ({mp.nstr(100*(s/anchor-1),3):>6}%)  c(3)={mp.nstr(c(3),5)}  "
              f"3H {mp.nstr(100*errs[0],3):>6}%  median {mp.nstr(100*med,4)}%")
    rel = {k: abs(cand[k] / anchor - 1) for k in cand if k != "anchor_lawH"}
    checks = {"S1_none_within_15pct": all(v > mp.mpf("0.15") for v in rel.values()),
              "S2_B3_closest_near_-31pct": min(rel, key=rel.get) == "B3_yukawa_amp_sq"
              and abs(cand["B3_yukawa_amp_sq"] / anchor - 1 + mp.mpf("0.31")) < mp.mpf("0.03"),
              "S3_all_worse_than_lawH": all(meds[k] > meds["anchor_lawH"] for k in rel),
              "S4_B3_c3_below_1p05": mp.sqrt(cf ** 2 + 5 * cand["B3_yukawa_amp_sq"] ** 2 / mp.cbrt(3) ** 2) < mp.mpf("1.05")}
    out["checks"] = checks
    print(json.dumps(checks, indent=1, default=_mpf_strict_json_default))
    (_HERE / "surface-sigma.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped({"id": "surface-sigma-from-bond-range",
        "prereg": "PREREGISTRATION.md", "data": out}, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1, ensure_ascii=False, default=_mpf_strict_json_default) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
