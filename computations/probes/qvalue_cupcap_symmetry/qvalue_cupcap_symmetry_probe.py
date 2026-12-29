#!/usr/bin/env python3
"""Add the corpus's own isospin terms to the order-free cup-cap Q readout (A = 3 and A = 6).

Preregistered in PREREGISTRATION.md (commit f7092f530) before any number was computed. Reads the
cup-cap rows from qvalue_cupcap_a3/ and qvalue_cupcap_a6/ and adds, per arm, the change in
B(daughter) - B(parent). Nothing is fitted; the T(T+1)/A coefficient printed at the end is a
diagnostic read off the data and is never added to a row.

Usage: PYTHONPATH=.:substrate:../tools/qou-substrate/python python3 probes/qvalue_cupcap_symmetry/qvalue_cupcap_symmetry_probe.py
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parents[1]), str(HERE.parents[1] / "substrate")]
import _path_bridge  # noqa: E402,F401
import canonical_mass  # noqa: E402
import coulomb_energy as ce  # noqa: E402
import certified_cut as cc  # noqa: E402
from pauli_ladder_conditional import ladder, t1_pair_bonus  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps(60)
Q_MEAS = {"A3": mp.mpf("0.018591"), "A6": mp.mpf("3.5051")}  # AME2020, comparison boundary only


def eps_f(r0, m_n):
    return (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * ce.HBAR_C_MEV_FM ** 2 / (2 * m_n * r0 ** 2)


def ladder_coeff(n_n, z, odd_odd_label):
    """E(N) + E(Z) in units of eps_F (the A-only reference cancels in an isobaric difference)."""
    a = n_n + z
    d = Fraction(8, 3 * a)
    c = ladder(n_n, d) + ladder(z, d)
    if odd_odd_label and a >= 4 and n_n == z and z % 2:
        c += d / 2
    return c


def main():
    m_p, m_n = canonical_mass.proton_neutron_mass_mev()
    m_nuc = (mp.mpf(str(m_p)) + mp.mpf(str(m_n))) / 2
    lam = ce.LAMBDA_BAR_PI_FM
    r0_fcc = (3 / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * mp.mpf(3) / 2 * lam
    ef_fcc, ef_sph = eps_f(r0_fcc, m_nuc), eps_f(lam, m_nuc)
    t1 = t1_pair_bonus()
    pair = mp.mpf(cc.nstr(t1["P_MeV"], 13))
    # Amendment 1: singlet scalar of prop:isospin-singlet-binds-more, same q0 and U1 as t1_pair_bonus
    q_r = t1["q0"]
    mu_minus = (q_r - q_r ** 3 / (q_r ** 2 + 1)) / (q_r + 1 / q_r)  # exact rational at the pinned q0
    pair0 = -mp.mpf(cc.nstr(t1["U1_MeV"], 13)) * mp.log(mp.mpf(mu_minus.numerator) / mu_minus.denominator)
    consts = {"eps_F_FCC": ef_fcc, "a_kin_FCC": ef_fcc / 3, "eps_F_sphere": ef_sph,
              "a_kin_sphere": ef_sph / 3, "pair_bonus_P": pair, "singlet_pair_bonus_P0": pair0}
    print({k: mp.nstr(v, 12) for k, v in consts.items()})

    def dB_arm(arm, parent, daughter):
        """Change in B(daughter) - B(parent); nuclides given as (N, Z)."""
        def b(nz):
            n_n, z = nz
            a = n_n + z
            if arm == "K-FCC":
                return -consts["a_kin_FCC"] * (n_n - z) ** 2 / a
            if arm == "K-sphere":
                return -consts["a_kin_sphere"] * (n_n - z) ** 2 / a
            if arm in ("L", "L0"):
                c = ladder_coeff(n_n, z, arm == "L")
                return -ef_fcc * mp.mpf(c.numerator) / c.denominator
            if arm == "L+P":
                c = ladder_coeff(n_n, z, True)
                return -ef_fcc * mp.mpf(c.numerator) / c.denominator + pair * (n_n // 2 + z // 2)
            if arm == "L0+P+P0":
                c = ladder_coeff(n_n, z, False)
                oo = 1 if (n_n == z and z % 2) else 0
                return -ef_fcc * mp.mpf(c.numerator) / c.denominator + pair * (n_n // 2 + z // 2) + pair0 * oo
            raise ValueError(arm)
        return b(daughter) - b(parent)

    arms = ["K-FCC", "K-sphere", "L", "L0", "L+P", "L0+P+P0"]
    nuc = {"A3": ((2, 1), (1, 2)), "A6": ((4, 2), (3, 3))}
    out = {"constants": {k: mp.nstr(v, 20) for k, v in consts.items()}, "shift_dB": {}, "rows": {}}
    for key, (par, dau) in nuc.items():
        out["shift_dB"][key] = {a: mp.nstr(dB_arm(a, par, dau), 15) for a in arms}
    print("shift in dB:", json.dumps(out["shift_dB"], indent=1, default=_mpf_strict_json_default))

    a3 = json.loads((HERE.parent / "qvalue_cupcap_a3/qvalue_cupcap_a3.out.json").read_text())["rows"]
    for rk, r in a3.items():
        for basis, qk in (("site_sum", "Q_model_site_sum"), ("production_q0sq", "Q_model_production_q0sq")):
            q0 = mp.mpf(r[qk])
            out["rows"][f"A3_{rk}_{basis}"] = {"Q_base": mp.nstr(q0, 12),
                                              **{a: mp.nstr(q0 + dB_arm(a, *nuc["A3"]), 12) for a in arms}}
    a6 = json.loads((HERE.parent / "qvalue_cupcap_a6/qvalue_cupcap_a6.out.json").read_text())["rows"]
    for rk, r in a6.items():
        if "none" in rk:
            continue
        for arm_w in ("primary", "uniform"):
            for basis in ("site_sum", "production_q0sq"):
                q0 = mp.mpf(r[f"Q_{basis}_{arm_w}"])
                out["rows"][f"A6_{rk}_{arm_w}_{basis}"] = {
                    "Q_base": mp.nstr(q0, 12), **{a: mp.nstr(q0 + dB_arm(a, *nuc["A6"]), 12) for a in arms}}

    # S4: primary arm, over transport, both Coulomb bases, both lifts; |Q - 3.505| < 0.5
    verdict = {}
    for a in arms:
        rows = [v for k, v in out["rows"].items() if k.startswith("A6_") and "_over_primary_" in k]
        verdict[a] = all(abs(mp.mpf(v[a]) - Q_MEAS["A6"]) < mp.mpf("0.5") for v in rows)
    out["S4_closes_gap"] = verdict
    # S1: A=3 cancellation
    out["S1_A3_cancels"] = {a: dB_arm(a, *nuc["A3"]) == 0 for a in arms}
    # diagnostic only: coefficient c of -c T(T+1)/A that would close the over/primary rows
    diag = {}
    for k, v in out["rows"].items():
        if k.startswith("A6_") and "_over_primary_" in k:
            diag[k] = mp.nstr((Q_MEAS["A6"] - mp.mpf(v["Q_base"])) * 6 / 2, 8)  # T(He)=1 -> 2/6
    out["diagnostic_TT1_coefficient_MeV_not_a_prediction"] = diag
    print("S1", out["S1_A3_cancels"]); print("S4", verdict); print("diag", diag)
    for k, v in out["rows"].items():
        if "_over_primary_" in k or k.startswith("A3_over_primary"):
            print(k, v)
    (HERE / "qvalue_cupcap_symmetry.out.json").write_text(json.dumps(out, indent=1, default=str) + "\n")


if __name__ == "__main__":
    main()
