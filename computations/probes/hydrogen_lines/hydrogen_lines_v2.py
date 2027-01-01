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
    BALMER_NIST = {3: ("656.4632", "0.0007"), 4: ("486.2691", "0.0003"), 5: ("434.1691", "0.0003"), 6: ("410.28991", "0.00024")}  # via PR 13582, unverified here
    rows = []
    for n1, n2 in [(1, 2), (1, 3), (1, 4), (2, 3), (2, 4), (2, 5), (2, 6), (3, 4), (3, 5)]:
        eB = RY * RM * (mpf(1) / n1**2 - mpf(1) / n2**2)
        eD = centroid(n2) - centroid(n1)
        eL = centroid(n2, Lshift) - centroid(n1, Lshift)
        r = dict(n1=n1, n2=n2, lam_B_nm=mp.nstr(HC_EV_NM / eB, 12), lam_D_nm=mp.nstr(HC_EV_NM / eD, 12),
                 lam_L_nm=mp.nstr(HC_EV_NM / eL, 12), D_over_B=mp.nstr(eB / eD - 1, 4), L_over_B=mp.nstr(eB / eL - 1, 4))
        if n1 == 2 and n2 in BALMER_NIST:
            ritz = mpf(BALMER_NIST[n2][0])
            for a in "BDL": r["rel_" + a] = mp.nstr(HC_EV_NM / {"B": eB, "D": eD, "L": eL}[a] / ritz - 1, 4)
        rows.append(r); print(r)
    out = dict(alpha_inv_formC=mp.nstr(AINV, 20), Ry_eV=mp.nstr(RY, 20), nu_1S2S_dirac_Hz=mp.nstr(nu_D(), 16),
               nu_1S2S_exp_Hz=mp.nstr(NU_EXP, 19), resid_exp_minus_dirac_Hz=mp.nstr(resid_hz, 8),
               resid_rel=mp.nstr(resid_hz / NU_EXP, 4), rows=rows,
               status="diagnostic, scope (a), Conditional on Form C Rydberg row, nothing wired; arms D and L out-of-model")
    print({k: v for k, v in out.items() if k != "rows"})
    atomic_write_json(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "hydrogen-lines-v2.witness.json"), q0_stamped(out, "proton"), indent=1, ensure_ascii=True)
