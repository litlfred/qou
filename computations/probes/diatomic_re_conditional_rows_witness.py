#!/usr/bin/env python3
# polynomial_q_not_applicable: closed-form shell sums at the proton-pinned q0, mpmath only.
"""Witness for the two Conditional diatomic r_e rows (issue 13844, PR 13846 merged).

Ratio row: r_e(AB)/r_e(H2) = C(p_AB)/C(p_H2), unit free (class ForwardHitResponse + StepRatioRule).
Absolute row: r_e = |Q| C(p) L_H with |Q| = (q-1)^2/q and the unit L_H = hbar c/E_h = lambda_C/alpha^2 = a0/alpha
(the Hartree length, NOT the Compton length lambda_C; adds Reading R-C, class QFrameComptonReading).
C(p) = (q^(p+1)-1)/(q^2-1), p = mean strand-count of the two atoms' periods. Numbers are reproduced from
computations/probes/diatomic_ratio_only_probe.py and diatomic_spectral_transform_probe.py. The 15 % cut and the
in-sample / held-out split are the ones preregistered there. Conditional only; alkali dimers fail and are not scored.
"""
import json, sys
from pathlib import Path
import mpmath as mp
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
for _p in (str(ROOT / "computations"), str(ROOT / "computations" / "substrate"), str(ROOT / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)
import _path_bridge  # noqa: F401, E402
from _precision import set_compute_dps  # noqa: E402
set_compute_dps(70)
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
q = mp.mpf(q_at())
alpha = 1 / mp.mpf("137.035999177"); a0 = (mp.mpf(_codata_value("Bohr radius")) * 10**10)
per = dict(H=1, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5)
S = {"H2": ("h2","H","H"), "HCl": ("hydrogen-chloride","H","Cl"), "HBr": ("hydrogen-bromide","H","Br"), "HI": ("hydrogen-iodide","H","I"),
     "N2": ("nitrogen","N","N"), "CO": ("carbon-monoxide","C","O"), "O2": ("oxygen","O","O"), "NO": ("nitric-oxide","N","O"),
     "F2": ("fluorine","F","F"), "Cl2": ("chlorine","Cl","Cl"), "Br2": ("bromine","Br","Br"), "I2": ("iodine","I","I"), "ICl": ("iodine-monochloride","I","Cl")}
HELD = {"HBr", "HI", "ICl"}
C = lambda p: (q**(p + 1) - 1) / (q**2 - 1)
d = {}
for m, (k, A, B) in S.items():
    J = json.load(open(ROOT / f"computations/data/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    d[m] = (mp.mpf(per[A] + per[B]) / 2, mp.mpf(str(c["r_e"])))
s = lambda x: mp.nstr(x, 12)
ratio = {m: (C(d[m][0]) / C(d["H2"][0])) / (d[m][1] / d["H2"][1]) - 1 for m in d if m != "H2"}
series = {f"{a}/{b}": (C(d[a][0]) / C(d[b][0])) / (d[a][1] / d[b][1]) - 1
          for a, b in [("HBr","HCl"),("HI","HCl"),("HI","HBr"),("Cl2","F2"),("Br2","Cl2"),("I2","Cl2"),("I2","Br2")]}
Q_abs = (q - 1)**2 / q
L_H = a0 / alpha  # Hartree length hbar c / E_h = lambda_C / alpha^2
absr = {m: Q_abs * C(p) * L_H / r - 1 for m, (p, r) in d.items()}
cut = mp.mpf("0.15")
n = lambda dd, f=lambda m: True: sum(abs(v) <= cut for m, v in dd.items() if f(m))
w = WitnessBuilder("diatomic-re-conditional-rows", engine="mpmath")
w.set_description("Conditional diatomic r_e rows from the one-sided shell sum C(p): unit-free ratio r_e(AB)/r_e(H2) "
    "(classes ForwardHitResponse + StepRatioRule) and absolute r_e = |Q| C(p) L_H with the Hartree length L_H = hbar c/E_h = lambda_C/alpha^2 (Reading R-C, QFrameComptonReading). 15% cut; in-sample 10, held-out HBr HI ICl.")
w.set_audit_only("docs/audits/diatomic/2026-12-12-ratio-only-findings.md")
w.set_content_block("ReebSpectralTransform (Lean classes ForwardHitResponse, StepRatioRule, QFrameComptonReading; no instance)")
w.add_parameter("q0_proton", s(q)); w.add_parameter("alpha_unit_input", s(alpha)); w.add_parameter("a0_angstrom_input", s(a0)); w.add_parameter("hartree_length_angstrom_unit", s(L_H))
w.add_data("ratio_rel_err", {m: s(v) for m, v in ratio.items()})
w.add_data("ratio_n_within_15", int(n(ratio))); w.add_data("ratio_n_total", len(ratio))
w.add_data("series_rel_err", {m: s(v) for m, v in series.items()})
w.add_data("series_n_within_15", int(n(series))); w.add_data("series_n_total", len(series))
w.add_data("absolute_rel_err", {m: s(v) for m, v in absr.items()})
w.add_data("absolute_in_sample_within_15", int(n(absr, lambda m: m not in HELD))); w.add_data("absolute_in_sample_total", 10)
w.add_data("absolute_held_out_within_15", int(n(absr, lambda m: m in HELD))); w.add_data("absolute_held_out_total", 3)
w.add_data("worst_ratio", max(ratio, key=lambda m: abs(ratio[m])))
w.add_assertion(name="ratio_10_of_12", computed=int(n(ratio)), expected=10, source="diatomic_ratio_only_probe")
w.add_assertion(name="series_5_of_7", computed=int(n(series)), expected=5, source="diatomic_ratio_only_probe")
w.add_assertion(name="absolute_13_of_13", computed=int(n(absr)), expected=13, source="diatomic_spectral_transform_probe")
w.save()
print({k: s(v) for k, v in ratio.items()}); print(n(ratio), n(series), n(absr))
