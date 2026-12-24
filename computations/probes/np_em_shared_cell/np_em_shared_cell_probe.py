#!/usr/bin/env python3
"""n−p EM term on the nucleus's own cell length (qou-tcl1, qou-tcl3; issue #10960).

Pre-registration: PREREGISTRATION.md in this directory (committed 22d9152d7 before this file).

H-cell: the nucleon is the A = 1 cell of the size law R_A = c·λ̄_π·A^{1/3}. Its three charged
strands sit in an l = 0 density, so the same Coulomb formula as computations/coulomb_energy.py
applies: E = f·Σ_{a≠b} Q_aQ_b·αħc/r_rms, r_rms = √(3/5)·R.

Exact arithmetic: charges are Fractions; the energies are mpmath at 50 dps from the corpus's
own mpf values. No float.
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


    def pair_sum_ordered(charges):
        """Σ_{a≠b} Q_a Q_b (both orders), the Z(Z−1) convention of coulomb_energy.py."""
        return sum(charges[i] * charges[j] for i in range(len(charges))
                   for j in range(len(charges)) if i != j)


    def mpq(fr):
        return mp.mpf(fr.numerator) / fr.denominator


    checks = []


    def check(name, ok, detail=""):
        checks.append((name, bool(ok), detail))
        print(("PASS " if ok else "FAIL ") + name + ("  " + detail if detail else ""))


    # ── 1. charge factors ──────────────────────────────────────────────────────
    S_p = pair_sum_ordered([QU, QU, QD])
    S_n = pair_sum_ordered([QU, QD, QD])
    S_np = S_n - S_p
    S_3He = pair_sum_ordered([1, 1, 0])     # nucleon charges: 2 protons
    S_3H = pair_sum_ordered([1, 0, 0])
    S_mirror = S_3He - S_3H
    check("Z(Z-1) convention reproduced for 3He", S_3He == 2 * (2 - 1))
    check("nucleon pair sums: p 0, n -2/3 (ordered)", S_p == 0 and S_n == F(-2, 3), f"S_np = {S_np}")

    # Criterion N: classical limit of the sector-normalised expectation is the unordered pair sum.
    unordered_np = S_np / 2
    check("criterion N: sector-normalised q=1 limit = -1/3", unordered_np == F(-1, 3))
    check("criterion N: [2]^3 normalisation q=1 limit -1/8 != -1/3", F(-1, 8) != unordered_np,
          "the E07 Δt_raw row fails the correspondence check")

    # ── 2. P1: c-free ratio ────────────────────────────────────────────────────
    cube_root_3 = mp.cbrt(3)
    ratio_exact_form = mpq(S_np / S_mirror) * cube_root_3      # R_3/R_1 = 3^{1/3}
    ratio_target = -cube_root_3 / 3
    check("P1 ratio = -3^{1/3}/3", abs(ratio_exact_form - ratio_target) < mp.mpf(10) ** -45,
          mp.nstr(ratio_target, 15))


    # ── 3. P2: absolute values on both c arms (shape f identical on both sides) ──
    def em_np(c):
        f = ce.shape_factor(1)                                      # 0s, same derivation as A <= 4
        r_rms = mp.sqrt(mp.mpf(3) / 5) * c * ce.LAMBDA_BAR_PI_FM    # A = 1 cell
        return f * mpq(S_np) * ce.alpha_em_hbar_c_mev_fm() / r_rms


    def mirror3(c):
        return ce.mirror_displacement_mev(2, 1, 3, cell="one") / c               # 1/c scaling of every row


    arms = {"A_c=1": mp.mpf(1), "B_c^3=3/2": mp.cbrt(mp.mpf(3) / 2)}
    rows = {}
    for name, c in arms.items():
        e, m = em_np(c), mirror3(c)
        rows[name] = {"c": mp.nstr(c, 20), "EM_np_MeV": mp.nstr(e, 20),
                      "dE_C_3He_3H_MeV": mp.nstr(m, 20), "ratio": mp.nstr(e / m, 20)}
        check(f"P1 holds numerically on arm {name}", abs(e / m - ratio_target) < mp.mpf(10) ** -40)
        print(f"  arm {name}: EM(n-p) = {mp.nstr(e, 10)} MeV, ΔE_C(3He-3H) = {mp.nstr(m, 10)} MeV")

    # ── 4. comparison boundary (data enter only here) ──────────────────────────
    LIT = {"GLR": mp.mpf("-0.58"), "BMW2015": mp.mpf("-1.00"), "WCM": mp.mpf("-1.30")}
    MIRROR_AME = mp.mpf("0.7638")      # B(3H) − B(3He), AME2020, as in 2026-11-28-coulomb-cell-radius §3
    print("\nComparison (literature QED part of m_n − m_p; not an input):")
    comparison = {}
    for name in arms:
        e = mp.mpf(rows[name]["EM_np_MeV"])
        comparison[name] = {k: mp.nstr(v / e, 6) for k, v in LIT.items()}
        print(f"  arm {name}: needed/model = " + ", ".join(f"{k} {mp.nstr(v / e, 4)}" for k, v in LIT.items()))
    p4 = ratio_target * MIRROR_AME
    print(f"  P4: -3^(1/3)/3 × measured 3H/3He split = {mp.nstr(p4, 8)} MeV")
    check("P3: both arms short of the whole band", all(abs(mp.mpf(r["EM_np_MeV"])) < mp.mpf("0.58") for r in rows.values()))
    check("P4: c-free value short of the band", abs(p4) < mp.mpf("0.58"))
    check("sign: neutron lighter from EM", all(mp.mpf(r["EM_np_MeV"]) < 0 for r in rows.values()))

    out = {
        "description": "n-p EM term on the nucleus cell length (H-cell); c-free ratio to the 3He-3H Coulomb split",
        "preregistration": "computations/probes/np_em_shared_cell/PREREGISTRATION.md (22d9152d7)",
        "q0_anchor": "proton (coulomb_energy.alpha_em_hbar_c_mev_fm, derived alpha)",
        "charge_factors": {"S_p": str(S_p), "S_n": str(S_n), "S_np_ordered": str(S_np),
                           "S_mirror_3He_3H": str(S_mirror)},
        "ratio_c_free": mp.nstr(ratio_target, 30),
        "arms": rows,
        "comparison_needed_over_model": comparison,
        "P4_c_free_times_measured_mirror_MeV": mp.nstr(p4, 12),
        "checks": [{"name": n, "pass": ok, "detail": d} for n, ok, d in checks],
    }
    atomic_write_json(HERE / "np_em_shared_cell_probe.result.json", out, indent=2, ensure_ascii=False)
    print(f"\n{sum(ok for _, ok, _ in checks)}/{len(checks)} checks pass")
