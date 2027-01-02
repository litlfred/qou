#!/usr/bin/env python3
"""Hydrogen-like ionization energies against the Z^2 ladder (bean qou-zf2a, milestone qou-zfm0).
Route fixed in computations/benchmarks/PREREGISTRATION_hydrogenlike_ie_zf2a.md (committed before this script).
Exact arithmetic only (fractions.Fraction): every quantity is a ratio of decimal strings.
Comparison targets: NIST Atomic Spectra Database (SRD 78), ionization energies, rows of the hydrogen-like ion,
https://physics.nist.gov/cgi-bin/ASD/ie.pl?spectra=H-Ne&units=1 , accessed 2026-12-19. Cited, comparison only.
"""
from __future__ import annotations
import json
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent
W = json.loads((HERE.parent / "master-atlas-80dps.witness.json").read_text())["data"]
R_QOU = F(str(W["observables"]["rydberg_form_c_eV"]["pred"]))
alpha = 1 / F(str(W["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"]))
me_over_mp = 1 / F(str(W["anchors"]["mass_ratio_p_e"]))

IE = {1: "13.598434599702", 2: "54.4177655282", 3: "122.45435913", 4: "217.71858459", 5: "340.2260225",
      6: "489.99320779", 7: "667.0461377", 8: "871.4099138", 9: "1103.1175302", 10: "1362.199256"}
IE_STR = dict(IE)
IE = {z: F(v) for z, v in IE.items()}


def _sci(x: F, d: int = 4) -> str:
    if x == 0:
        return "0"
    s = "-" if x < 0 else ""; x = abs(x); e = 0
    while x >= 10: x /= 10; e += 1
    while x < 1: x *= 10; e -= 1
    n = round(x * 10 ** d)
    if n >= 10 ** (d + 1): n //= 10; e += 1
    t = str(n)
    return f"{s}{t[0]}.{t[1:]}e{e:+d}"


s1 = IE[1] / R_QOU - 1
rows = []
for z in range(1, 11):
    r = IE[z] / (z * z * IE[1]) - 1
    s = IE[z] / (z * z * R_QOU) - 1
    bar = me_over_mp + (z * alpha) ** 2 / 4
    rows.append(dict(Z=z, IE_target_eV=IE_STR[z], r=_sci(r), s=_sci(s), bar_O1=_sci(bar), bar_O2=_sci(bar + abs(s1)),
                     O1_pass=abs(r) <= bar, O2_pass=abs(s) <= bar + abs(s1), _r=r))
rs = [row.pop("_r") for row in rows]
o3_pos = all(x > 0 for x in rs[1:])
o3_inc = all(rs[i + 1] > rs[i] for i in range(1, 9))
out = dict(bean="qou-zf2a", preregistration="computations/benchmarks/PREREGISTRATION_hydrogenlike_ie_zf2a.md",
           inputs=dict(R_inf_QOU_formC_eV=str(R_QOU)[:40], alpha_inv_formC=str(1 / alpha)[:40]),
           rows=rows, O1_all_pass=all(r["O1_pass"] for r in rows), O2_all_pass=all(r["O2_pass"] for r in rows),
           O3_signs_positive=o3_pos, O3_increasing=o3_inc, O3_pass=o3_pos and o3_inc)
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
(HERE / "hydrogenlike-ie-zf2a.witness.json").write_text(json.dumps(_payload, indent=2) + "\n")
for r in rows: print(r)
print({k: out[k] for k in ("O1_all_pass", "O2_all_pass", "O3_signs_positive", "O3_increasing")})
