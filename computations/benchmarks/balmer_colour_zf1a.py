#!/usr/bin/env python3
"""Hydrogen Balmer colour check, bean qou-zf1a (milestone qou-zfm0).

Route fixed in computations/benchmarks/PREREGISTRATION_balmer_zf1a.md (committed first):
  E_n = -R_H/n^2 (prop:rydberg-scale-balance + prop:rydberg-content-ladder),
  R_inf h c from the production witness (Form C alpha, Conditional; m_e CAL-1),
  R_H = R_inf/(1 + m_e/m_p) with the CAL-2 pin, hc from exact SI constants.
Comparison targets (NIST ASD v5.12, H I, accessed 2026-12-11, Kramida 2010; cited, not used in any proof):
  the unresolved n -> 2 lines that ASD lists with a relative intensity (fine structure unresolved),
  Ritz and observed vacuum wavelengths.
Exact arithmetic: every quantity is an exact rational (fractions.Fraction); no working precision.
"""
from __future__ import annotations
import json, sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from exact_cuts import dec  # noqa: E402
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

exact = lambda x: Fraction(str(x))  # exact rational from a decimal string
W = json.loads((HERE.parent / "master-atlas-80dps.witness.json").read_text())
obs = W["data"]["observables"]; anc = W["data"]["anchors"]

R_inf_eV = exact(obs["rydberg_form_c_eV"]["pred"])
m_e = exact(anc["m_e_MeV"]); m_p = exact(obs["m_p_MeV"]["pred"])
alpha = 1 / exact(obs["alpha_em_inv_form_c_bloch_b3"]["pred"])
h = exact("6.62607015e-34"); c = exact(299792458); e = exact("1.602176634e-19")
hc_eV_nm = h * c / e * exact(10) ** 9
R_H_eV = R_inf_eV / (1 + m_e / m_p)

# NIST ASD v5.12 unresolved Balmer lines: (n, Ritz vac nm, unc, observed vac nm, unc)
NIST = [(3, "656.4632", "0.0007", "656.460", "0.003"),
        (4, "486.2691", "0.0003", "486.271", "0.005"),
        (5, "434.1691", "0.0003", "434.1692", "0.0006"),
        (6, "410.28991", "0.00024", "410.2892", "0.0006")]
BANDS = {3: ("red", 620, 750), 4: ("cyan", 485, 500), 5: ("violet", 380, 450), 6: ("violet", 380, 450)}

def nstr(x, d):
    return dec((x, x), d)


def sig_ratio(n: int) -> Fraction:
    return (Fraction(1, 4) - Fraction(1, n * n)) / Fraction(5, 36)

tol = alpha ** 2
rows, ok = [], True
lam3_nist = exact(NIST[0][1])
for n, rz, rzu, ob, obu in NIST:
    lam_pred = hc_eV_nm / (R_H_eV * (exact(1) / 4 - exact(1) / n ** 2))
    r_pred = sig_ratio(n)
    r_nist = lam3_nist / exact(rz)                      # sigma_n / sigma_alpha = lambda_alpha / lambda_n
    o1 = r_pred / r_nist - 1
    o2_ritz = lam_pred / exact(rz) - 1
    o2_obs = lam_pred / exact(ob) - 1
    band, lo, hi = BANDS[n]
    o3 = lo <= lam_pred <= hi
    pass_n = (abs(o1) <= tol) and (abs(o2_ritz) <= tol) and o3
    ok &= pass_n
    rows.append(dict(n=n, line=f"H{'αβγδ'[n-3]}", lambda_pred_nm=nstr(lam_pred, 12),
                     lambda_ritz_nm=rz, lambda_obs_nm=ob, sigma_ratio_pred=str(r_pred),
                     O1_rel=nstr(o1, 6), O2_rel_ritz=nstr(o2_ritz, 6), O2_rel_obs=nstr(o2_obs, 6),
                     O3_band=band, O3_in_band=o3, pass_=pass_n))
out = dict(bean="qou-zf1a", preregistration="computations/benchmarks/PREREGISTRATION_balmer_zf1a.md",
           witness_commit=W.get("commitSha"), R_inf_eV=nstr(R_inf_eV, 15), R_H_eV=nstr(R_H_eV, 15),
           tolerance_alpha_sq=nstr(tol, 6), dataset="NIST ASD v5.12 H I (Kramida 2010), accessed 2026-12-11",
           rows=rows, all_pass=ok)
(HERE / "balmer-colour-zf1a.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=2) + "\n")
for r in rows:
    print(r)
print("tolerance", out["tolerance_alpha_sq"], "ALL PASS" if ok else "FAIL")
