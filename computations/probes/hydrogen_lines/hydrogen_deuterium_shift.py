"""H-D isotope shift from resolved fine-structure levels (NIST ASD v5.12 H I and D, doi:10.18434/T4W30F) vs the reduced-mass factor.
Preregistered in PREREGISTRATION.md addendum 4. Diagnostic, nothing wired."""
import json, os
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
from mpmath import mp, mpf
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
with mp.workdps(40):
    MP_ME = mpf(_codata_value("proton-electron mass ratio")); MD_ME = mpf("3670.482967655")   # CODATA 2022
    rmH = 1 / (1 + 1 / MP_ME); rmD = 1 / (1 + 1 / MD_ME)
    # (energy cm^-1, g). Level labels assigned from energies and Aki (see hydrogen_centre_convention.py)
    H = {2: [("2p1/2", "82258.9191133", 2), ("2s1/2", "82258.9543992821", 2), ("2p3/2", "82259.2850014", 4)],
         3: [("3p1/2", "97492.211200", 2), ("3s1/2", "97492.221701", 2), ("3d3/2", "97492.319433", 4), ("3p3/2", "97492.319611", 4), ("3d5/2", "97492.355566", 6)]}
    D = {2: [("2p1/2", "82281.3010273", 2), ("2s1/2", "82281.336361094", 2), ("2p3/2", "82281.667009", 4)],
         3: [("3p1/2", "97518.738088", 2), ("3s1/2", "97518.748607", 2), ("3d3/2", "97518.84627", 4), ("3p3/2", "97518.846525", 4), ("3d5/2", "97518.88241", 6)]}
    cen = lambda L: sum(mpf(e) * g for _, e, g in L) / sum(g for _, _, g in L)
    cH = {n: cen(H[n]) for n in H}; cD = {n: cen(D[n]) for n in D}
    model = rmD / rmH
    rows = []
    for name, (a, b) in {"Lyman-alpha": (0, 2), "Lyman-beta": (0, 3), "H-alpha": (2, 3)}.items():
        sH = cH[b] - (cH[a] if a else 0); sD = cD[b] - (cD[a] if a else 0)
        meas = sD / sH
        rows.append(dict(line=name, measured_sigma_D_over_H=mp.nstr(meas, 12), model_rmD_over_rmH=mp.nstr(model, 12), rel_diff=mp.nstr(meas / model - 1, 4),
                         lambda_shift_nm_model=None))
        print(rows[-1])
    json.dump(q0_stamped(dict(m_d_over_m_e=str(MD_ME), rows=rows, source="NIST ASD v5.12 H I and D, doi:10.18434/T4W30F, retrieved 2026-12-12; CODATA 2022 m_d/m_e", status="diagnostic, nothing wired"), "independent",
              reason="reads no value of q0: reduced-mass H/D isotope shift from CODATA 2022 m_p/m_e and m_d/m_e against NIST ASD"),
              open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "hydrogen-deuterium-shift.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
