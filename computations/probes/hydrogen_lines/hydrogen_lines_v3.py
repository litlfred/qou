"""Hydrogen lines v2. See PREREGISTRATION.md addendum. Diagnostic, nothing wired.
Arm B: Bohr+reduced mass. Arm D: Dirac levels (OUT-OF-MODEL). Arm L: 1/n^3 S-shift stand-in (OUT-OF-MODEL, one scale from 1S-2S)."""
import json, sys, os
from qou_substrate.witness import q0_stamped, atomic_write_json  # q0Anchor stamp (qou-3f7a)
from mpmath import mp, mpf, sqrt
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
with mp.workdps(50):  # scoped precision, no global mp.dps assignment
    def load():
        w = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../master-atlas-80dps.witness.json")))
        o = w["data"]["observables"]
        return mpf(o["rydberg_form_c_eV"]["pred"]), mpf(o["alpha_em_inv_form_c_bloch_b3"]["pred"])
    RY, AINV = load()
    ALPHA = 1 / AINV
    MEC2 = 2 * RY / ALPHA**2                      # eV, model-consistent
    MP_ME = mpf(_codata_value("proton-electron mass ratio"))                 # calibration ratio (CODATA 2022)
    RM = 1 / (1 + 1 / MP_ME)                      # reduced-mass factor
    EV_J = mpf("1.602176634e-19"); H = mpf("6.62607015e-34"); C = mpf(299792458)
    HC_EV_NM = H * C / EV_J * mpf(10)**9

    def bohr(n): return -RY * RM / n**2
    def dirac(n, j):                              # binding energy (negative), reduced mass in place of m_e
        k = j + mpf(1) / 2
        d = k - sqrt(k**2 - ALPHA**2)
        return MEC2 * RM * (1 / sqrt(1 + (ALPHA / (n - d))**2) - 1)
    def levels(n):                                # (l, j) -> weight 2j+1
        out = []
        for l in range(n):
            for j in ([mpf(1) / 2] if l == 0 else [l - mpf(1) / 2, l + mpf(1) / 2]):
                out.append((l, j))
        return out
    def centroid(n, shift=lambda n, l: 0):
        num = den = mpf(0)
        for l, j in levels(n):
            wgt = 2 * j + 1
            num += wgt * (dirac(n, j) + shift(n, l)); den += wgt
        return num / den
    # arm L scale from sourced 1S-2S
    # MPQ 2011 1S-2S (kHz), read from the bound-state QED bridge witness rather than retyped.
    _bq = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../standard_model/qou-substrate-boundstate-qed-and-crossing-bridge.witness.json")))
    NU_EXP = mpf(_bq["data"]["comparison_boundary_experimental"]["MPQ2011_H_1S2S_kHz"].split("+-")[0].strip()) * 1000   # Hz
    def nu_D(): return (dirac(2, mpf(1) / 2) - dirac(1, mpf(1) / 2)) * EV_J / H
    resid_hz = NU_EXP - nu_D()
    K_eV = -resid_hz * H / EV_J * 8 / 7           # exp-D = -(7/8)K
    Lshift = lambda n, l: K_eV / n**3 if l == 0 else 0
    # NIST ASD v5.12 H I (uploaded PDF, doi:10.18434/T4W30F): unresolved level centres (cm^-1) and Ritz unc (nm, in AIR for 200-2000 nm)
    LEV = {1: mpf(0), 2: mpf("82259.158"), 3: mpf("97492.304"), 4: mpf("102823.904"), 5: mpf("105291.657"), 6: mpf("106632.1681")}
    RITZ_UNC_REL = {(2, 3): mpf("0.0007") / mpf("656.2819"), (2, 4): mpf("0.0003") / mpf("486.1333"), (2, 5): mpf("0.0003") / mpf("434.0471"), (2, 6): mpf("0.00024") / mpf("410.17415"),
                    (1, 2): mpf("0.00015") / mpf("121.56701"), (1, 3): mpf("0.00003") / mpf("102.57220"), (1, 4): mpf("0.000011") / mpf("97.253650")}
    BALMER_NIST = {}
    rows = []
    for n1, n2 in [(1, 2), (1, 3), (1, 4), (2, 3), (2, 4), (2, 5), (2, 6), (3, 4), (3, 5)]:
        eB = RY * RM * (mpf(1) / n1**2 - mpf(1) / n2**2)
        eD = centroid(n2) - centroid(n1)
        eL = centroid(n2, Lshift) - centroid(n1, Lshift)
        r = dict(n1=n1, n2=n2, lam_B_nm=mp.nstr(HC_EV_NM / eB, 12), lam_D_nm=mp.nstr(HC_EV_NM / eD, 12),
                 lam_L_nm=mp.nstr(HC_EV_NM / eL, 12), D_over_B=mp.nstr(eB / eD - 1, 4), L_over_B=mp.nstr(eB / eL - 1, 4))
        if (n1, n2) in RITZ_UNC_REL:
            meas = 1e7 / (LEV[n2] - LEV[n1]) if False else mpf(10)**7 / (LEV[n2] - LEV[n1])
            r["meas_vac_nm"] = mp.nstr(meas, 11); r["meas_rel_unc"] = mp.nstr(RITZ_UNC_REL[(n1, n2)], 3)
            for a in "BDL": r["rel_" + a] = mp.nstr(HC_EV_NM / {"B": eB, "D": eD, "L": eL}[a] / meas - 1, 4)
        rows.append(r); print(r)
    mr = (LEV[2] - LEV[1]) / (LEV[3] - LEV[2])
    eD12 = centroid(2) - centroid(1); eD23 = centroid(3) - centroid(2)
    ratio = dict(measured=mp.nstr(mr, 12), over_27_5=mp.nstr(mr / (mpf(27) / 5) - 1, 4), dirac=mp.nstr(eD12 / eD23, 12), dirac_over_27_5=mp.nstr(eD12 / eD23 / (mpf(27) / 5) - 1, 4), dirac_minus_measured=mp.nstr(eD12 / eD23 / mr - 1, 4))
    print("ratio", ratio)
    out = dict(lyman_over_balmer=ratio, source="NIST ASD v5.12 H I, doi:10.18434/T4W30F, retrieved 2026-12-12", alpha_inv_formC=mp.nstr(AINV, 20), Ry_eV=mp.nstr(RY, 20), nu_1S2S_dirac_Hz=mp.nstr(nu_D(), 16),
               nu_1S2S_exp_Hz=mp.nstr(NU_EXP, 19), resid_exp_minus_dirac_Hz=mp.nstr(resid_hz, 8),
               resid_rel=mp.nstr(resid_hz / NU_EXP, 4), rows=rows,
               status="diagnostic, scope (a), Conditional on Form C Rydberg row, nothing wired; arms D and L out-of-model")
    print({k: v for k, v in out.items() if k != "rows"})
    atomic_write_json(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "hydrogen-lines-v3.witness.json"), q0_stamped(out, "proton"), indent=1, ensure_ascii=True)
