#!/usr/bin/env python3
"""n − p EM term: nucleon cell size (N0 H-cell, N1 FCC contact ball) × strand charge
(S0 point, S1 strand = nucleon cloud, S2 three contact balls inside the nucleon).

Pre-registration: PREREGISTRATION.md (commit c7a31222f, before this file). Issue #11082.
Charges exact Fractions; geometry and energies mpmath 50 dps; data only in section 5.
"""
from fractions import Fraction as F
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))          # computations/
import coulomb_energy as ce                         # noqa: E402
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP                        # noqa: E402  (proton pin)
from qou_substrate.witness import atomic_write_json  # noqa: E402

with mp.workdps(max(50, mp.mp.dps)):
    TOL = mp.mpf(10) ** -40
    QU, QD = F(2, 3), F(-1, 3)
    P_CH, N_CH = [QU, QU, QD], [QU, QD, QD]
    checks = []


    def check(name, ok, detail=""):
        checks.append((name, bool(ok), detail))
        print(("PASS " if ok else "FAIL ") + name + ("  " + detail if detail else ""))


    def mpq(fr):
        return mp.mpf(fr.numerator) / fr.denominator


    def pairs_unordered(ch):
        return sum(ch[i] * ch[j] for i in range(3) for j in range(i + 1, 3))


    def self_sum(ch):
        return sum(x * x for x in ch)


    dPair = pairs_unordered(N_CH) - pairs_unordered(P_CH)
    dSelf = self_sum(N_CH) - self_sum(P_CH)
    check("charge: Δ unordered pairs = −1/3, Δ ΣQ² = −1/3", dPair == F(-1, 3) and dSelf == F(-1, 3))

    # ── 1. P1 geometry ───────────────────────────────────────────────────────
    eta = mp.pi / (3 * mp.sqrt(2))
    d = mp.mpf(1)
    check("P1 FCC contact ball fills π/(3√2) of the site volume",
          abs((d / 2) ** 3 * 4 * mp.pi / 3 / (d ** 3 / mp.sqrt(2)) - eta) < TOL, mp.nstr(eta, 20))
    t = 2 * mp.sqrt(3) - 3
    check("P1 three-in-one ratio (2√3−3)(1+2/√3) = 1", abs(t * (1 + 2 / mp.sqrt(3)) - 1) < TOL, mp.nstr(t, 20))
    kN1 = mp.cbrt(eta)                                  # R_N / R_cell under N1
    print(f"  η^(1/3) = {mp.nstr(kN1, 20)},  η^(-1/3) = {mp.nstr(1 / kN1, 20)}")

    # ── 2. energies, generic in the cell length c ─────────────────────────────
    K = ce.alpha_em_hbar_c_mev_fm()
    f1 = ce.shape_factor(1)
    lam = ce.LAMBDA_BAR_PI_FM


    def mirror(c):                                      # ³He − ³H on the nucleus volume law
        return ce.mirror_displacement_mev(2, 1, 3, cell="one") / c


    def em(cell, strand, c):
        """n − p EM energy (MeV). cell ∈ {N0, N1}, strand ∈ {S0, S1, S2}."""
        R_N = c * lam * (1 if cell == "N0" else kN1)    # uniform-ball-equivalent nucleon radius
        if strand in ("S0", "S1"):
            r_rms = mp.sqrt(mp.mpf(3) / 5) * R_N
            # corpus normalisation E_C = f·(Σ_{a≠b} Q_aQ_b)·αħc/r_rms: an unordered pair carries 2f/r_rms
            I_pair = 2 * f1 / r_rms                     # same 0s shape as #10962/#11052
            rho = 0 if strand == "S0" else 1
            return K * I_pair * (mpq(dPair) + mpq(dSelf) * rho / 2)
        r_s = t * R_N                                   # S2: contact balls
        I_pair, I_self = 1 / (2 * r_s), mp.mpf(6) / (5 * r_s)
        return K * (mpq(dPair) * I_pair + mpq(dSelf) * I_self / 2)


    # P3
    for c in (mp.mpf(1), Q_MP ** 2):
        r_s = t * c * lam
        check(f"P3 S2 energy = −(11/30)αħc/r_s (c = {mp.nstr(c, 8)})",
              abs(em("N0", "S2", c) + mp.mpf(11) / 30 * K / r_s) < TOL)

    # reproduce #10962 / #11052 c-free ratios
    s3 = mp.cbrt(3)
    check("N0·S0 ratio = −3^{1/3}/3 (#10962)", abs(em("N0", "S0", 1) / mirror(1) + s3 / 3) < TOL)
    check("N0·S1 ratio = −3^{1/3}/2 (#11052)", abs(em("N0", "S1", 1) / mirror(1) + s3 / 2) < TOL)

    grid = {}
    for cell in ("N0", "N1"):
        for strand in ("S0", "S1", "S2"):
            r1 = em(cell, strand, mp.mpf(1)) / mirror(mp.mpf(1))
            r2 = em(cell, strand, mp.mpf(3)) / mirror(mp.mpf(3))
            grid[(cell, strand)] = r1
            check(f"P4 {cell}·{strand} ratio independent of c", abs(r1 - r2) < TOL, mp.nstr(r1, 15))
    for strand in ("S0", "S1", "S2"):
        check(f"P2 N1/N0 = η^(-1/3) for {strand}",
              abs(grid[("N1", strand)] / grid[("N0", strand)] - 1 / kN1) < TOL)
    check("S2/S1 ratio is the same on both cells (size-free)",
          abs(grid[("N1", "S2")] / grid[("N1", "S1")] - grid[("N0", "S2")] / grid[("N0", "S1")]) < TOL,
          mp.nstr(grid[("N0", "S2")] / grid[("N0", "S1")], 15))

    # ── 5. comparison boundary (data enter only here) ─────────────────────────
    BAND = (mp.mpf("-0.58"), mp.mpf("-1.30"))
    MIRROR_AME = mp.mpf("0.7638")
    DM_CODATA = mp.mpf("1.29333236")
    GIBBS_CELL_E0 = mp.mpf("0.873537")
    TOT_11052 = GIBBS_CELL_E0 + grid[("N0", "S1")] * MIRROR_AME
    rows = {}
    in_band = []
    print("\n  cell·strand   ratio        c-free×AME   arm c=q0²     total n−p")
    for (cell, strand), r in grid.items():
        cf = r * MIRROR_AME
        arm = em(cell, strand, Q_MP ** 2)
        tot = GIBBS_CELL_E0 + cf
        if BAND[1] <= cf <= BAND[0]:
            in_band.append(f"{cell}·{strand}")
        rows[f"{cell}.{strand}"] = {"ratio_to_3He_3H": mp.nstr(r, 25), "c_free_times_measured_MeV": mp.nstr(cf, 12),
                                    "arm_c_q0sq_MeV": mp.nstr(arm, 12), "total_np_with_E0_cell_MeV": mp.nstr(tot, 12),
                                    "strong_cell_factor_needed": mp.nstr((DM_CODATA - cf) / GIBBS_CELL_E0, 8)}
        print(f"  {cell}·{strand}      {mp.nstr(r, 8):>10}   {mp.nstr(cf, 6):>9}   {mp.nstr(arm, 6):>9}   {mp.nstr(tot, 6):>8}")
    check("P5 N1 rows more negative than N0 rows",
          all(grid[("N1", s)] < grid[("N0", s)] for s in ("S0", "S1", "S2")))
    check("P5 at least one grid cell inside the literature band", len(in_band) > 0, ", ".join(in_band))
    check("P6 no grid cell raises the total above #11052's 0.323 MeV (+1e-12)",
          all(GIBBS_CELL_E0 + r * MIRROR_AME <= TOT_11052 + mp.mpf(10) ** -12
              for (c_, s_), r in grid.items() if s_ != "S0"),
          "S0 rows excluded: they are #10962's pair-only bookkeeping")
    print("  note: S0 rows are the old (P) bookkeeping; P6 is stated for the own-cloud rows S1, S2")

    out = {
        "description": "n-p EM: nucleon cell (H-cell vs FCC contact ball) x strand charge (point, cell cloud, contact balls)",
        "preregistration": "computations/probes/np_em_cell_and_strand/PREREGISTRATION.md",
        "issue": 11082,
        "q0_anchor": "proton",
        "geometry": {"eta_fcc": mp.nstr(eta, 30), "eta_cuberoot": mp.nstr(kN1, 30),
                     "three_in_one_ratio": mp.nstr(t, 30), "rho_S2": "12/5"},
        "grid": rows,
        "in_band": in_band,
        "checks": [{"name": n, "pass": ok, "detail": dd} for n, ok, dd in checks],
    }
    atomic_write_json(HERE / "np_em_cell_and_strand_probe.result.json", out, indent=2, ensure_ascii=False)
    print(f"\n{sum(ok for _, ok, _ in checks)}/{len(checks)} checks pass")
