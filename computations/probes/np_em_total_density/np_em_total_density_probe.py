#!/usr/bin/env python3
"""n − p EM term with each strand's own-cloud energy (total-density bookkeeping).

Pre-registration: PREREGISTRATION.md in this directory (committed before this file).
Builds on computations/probes/np_em_shared_cell/ (PR #10962), same H-cell and the same
ordered Z(Z−1) convention: E = f·S·αħc/r_rms with S = Σ_{a≠b} Q_aQ_b.

Under H-cell each strand's charge is spread over the cell's 0s density. One cloud of charge Q
has energy ½Q²·I and two uncorrelated clouds Q_aQ_b·I, with the same I. In the ordered
convention the total-density charge factor is therefore (ΣQ)², replacing S. Charges exact
Fractions; energies mpmath 50 dps from the corpus's coulomb_energy.py. No float.
"""
from fractions import Fraction as F
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))          # computations/
import coulomb_energy as ce                         # noqa: E402
import _path_bridge  # noqa: E402, F401
from qou_substrate.witness import atomic_write_json  # noqa: E402

with mp.workdps(max(50, mp.mp.dps)):
    QU, QD = F(2, 3), F(-1, 3)
    P_CH, N_CH = [QU, QU, QD], [QU, QD, QD]

    checks = []


    def check(name, ok, detail=""):
        checks.append((name, bool(ok), detail))
        print(("PASS " if ok else "FAIL ") + name + ("  " + detail if detail else ""))


    def mpq(fr):
        return mp.mpf(fr.numerator) / fr.denominator


    def pair_ordered(ch):
        return sum(ch[i] * ch[j] for i in range(len(ch)) for j in range(len(ch)) if i != j)


    def self_sum(ch):
        return sum(x * x for x in ch)


    def total(ch):
        return sum(ch) ** 2


    # ── 1. charge factors ────────────────────────────────────────────────────
    for ch in (P_CH, N_CH):
        check(f"(ΣQ)² = pairs + self for {ch}", total(ch) == pair_ordered(ch) + self_sum(ch))
    S_P = pair_ordered(N_CH) - pair_ordered(P_CH)
    S_T = total(N_CH) - total(P_CH)
    check("P1 (P) n−p factor −2/3", S_P == F(-2, 3))
    check("P1 (T) n−p factor −1", S_T == -1)
    check("P1 (T)/(P) = 3/2 exactly", S_T / S_P == F(3, 2))
    # own-cloud part alone: Σ Q² n−p = 2/3 − 1 = −1/3, same sign as the pair term
    check("own-cloud part n−p = −1/3 (same sign as pairs)", self_sum(N_CH) - self_sum(P_CH) == F(-1, 3))

    # ── 2. P2: c-free ratio ──────────────────────────────────────────────────
    S_MIRROR = F(2)                     # ³He − ³H, one proton pair, ordered; pair-only in both bookkeepings
    s = mp.cbrt(3)
    ratio_T = mpq(S_T / S_MIRROR) * s
    check("P2 ratio (T) = −3^{1/3}/2", abs(ratio_T + s / 2) < mp.mpf(10) ** -45, mp.nstr(ratio_T, 15))
    check("P2 cube = −3/8", abs(ratio_T ** 3 + mp.mpf(3) / 8) < mp.mpf(10) ** -45)


    # ── 3. P3: arms ──────────────────────────────────────────────────────────
    def em(c, S):
        r_rms = mp.sqrt(mp.mpf(3) / 5) * c * ce.LAMBDA_BAR_PI_FM
        return ce.shape_factor(1) * mpq(S) * ce.alpha_em_hbar_c_mev_fm() / r_rms


    arms = {"A_c=1": mp.mpf(1), "B_c^3=3/2": mp.cbrt(mp.mpf(3) / 2)}
    rows = {}
    for name, c in arms.items():
        eP, eT, m = em(c, S_P), em(c, S_T), ce.mirror_displacement_mev(2, 1, 3, cell="one") / c
        rows[name] = {"EM_np_pair_MeV": mp.nstr(eP, 20), "EM_np_total_MeV": mp.nstr(eT, 20),
                      "dE_C_3He_3H_MeV": mp.nstr(m, 20), "ratio_total": mp.nstr(eT / m, 20)}
        check(f"P2 holds numerically on arm {name}", abs(eT / m - ratio_T) < mp.mpf(10) ** -40)
        print(f"  arm {name}: (P) {mp.nstr(eP, 8)}  (T) {mp.nstr(eT, 8)} MeV")

    # ── 4. comparison boundary (data enter only here) ─────────────────────────
    BAND = (mp.mpf("-0.58"), mp.mpf("-1.30"))          # GLR … WCM, as in #10962
    MIRROR_AME = mp.mpf("0.7638")
    DM_CODATA = mp.mpf("1.29333236")
    GIBBS_CELL_E0 = mp.mpf("0.873537")                 # 2E0 ln q0, order zero (2026-11-27 audit §4)
    for name in arms:
        eT = mp.mpf(rows[name]["EM_np_total_MeV"])
        check(f"P3 arm {name} (T) inside the literature band", BAND[1] <= eT <= BAND[0], mp.nstr(eT, 6))
    p4 = ratio_T * MIRROR_AME
    check("P4 c-free (T) value just short of −0.58", BAND[0] < p4 < 0, mp.nstr(p4, 8))
    tot = GIBBS_CELL_E0 + p4
    check("P5 total with strong cell 2E0 ln q0 well short of Δm", tot < DM_CODATA / 2, mp.nstr(tot, 6))
    needed_factor_T = (DM_CODATA - p4) / GIBBS_CELL_E0
    needed_factor_P = (DM_CODATA + mp.mpf("0.3672")) / GIBBS_CELL_E0
    print(f"  strong cell needs ×{mp.nstr(needed_factor_T, 4)} under (T), ×{mp.nstr(needed_factor_P, 4)} under (P)")

    out = {
        "description": "n-p EM term with strands' own-cloud energy on the H-cell (total density, T) vs pair only (P)",
        "preregistration": "computations/probes/np_em_total_density/PREREGISTRATION.md",
        "q0_anchor": "proton (coulomb_energy.alpha_em_hbar_c_mev_fm)",
        "charge_factors_ordered": {"pair_only_np": str(S_P), "total_density_np": str(S_T),
                                   "ratio_T_over_P": str(S_T / S_P)},
        "ratio_c_free_total": mp.nstr(ratio_T, 30),
        "arms": rows,
        "comparison": {"c_free_total_times_measured_mirror_MeV": mp.nstr(p4, 12),
                       "total_np_with_E0_cell_MeV": mp.nstr(tot, 12),
                       "strong_cell_factor_needed_T": mp.nstr(needed_factor_T, 8),
                       "strong_cell_factor_needed_P": mp.nstr(needed_factor_P, 8)},
        "checks": [{"name": n, "pass": ok, "detail": d} for n, ok, d in checks],
    }
    atomic_write_json(HERE / "np_em_total_density_probe.result.json", out, indent=2, ensure_ascii=False)
    print(f"\n{sum(ok for _, ok, _ in checks)}/{len(checks)} checks pass")
