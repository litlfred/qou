#!/usr/bin/env python3
"""
mirror_nuclei_coulomb_systematics.py — the mirror binding split is Coulomb across the
WHOLE isobaric chain, bounding the strong-CSB budget any QOU kernel is allowed.

Generalises the A=3 result of #3564 (`mirror_split_coulomb_diagnosis.py`): there the
observed ³H/³He mirror split was shown to be the pp Coulomb displacement energy. This
extends it to the mirror-nuclei chain ³H/³He … ³⁹K/³⁹Ca using the repo's canonical
Coulomb displacement (`computations/coulomb_energy.mirror_displacement_mev`, discrete-
proton self-energy Z(Z−1), R = λ̄_π·A^{1/3} with λ̄_π = ℏc/m_π, the CAL-3 length, and
canonical `coulomb_energy.shape_factor(A, "derived")` — derived 0s q-Hankel f = 0.520011
at A = 3, derived p-shell f(Z) for 5 ≤ A ≤ 16, classical uniform ball f = (3/5)^{3/2}
above, bean qou-mm2j):

    ΔE_C = (f(A)/√(3/5))·(α ħc)·[Z_hi(Z_hi−1) − Z_lo(Z_lo−1)] / (λ̄_π·A^{1/3}).

⚠ MODEL CHANGED 2026-12-07 (owner card 13:37Z, issue #12889). Production Coulomb is now the
FCC site sum for A ≥ 5 (`coulomb_energy.site_sum_coulomb_energy_mev`: charges on the first A
FCC sites at spacing (3/2)λ̄_π, Yukawa range λ̄_π/2, Conditional on `SitePackedCharge`); A = 3
keeps the derived 0s q-Hankel ball at cell q₀². The formula above is the pre-2026-12-07 ball,
still available as mirror_displacement_mev(..., shape="derived", cell="q0sq"). Under the ball the ratio rose
with A (Pearson r = 0.924, 11 % spread); under the site sum it does not (see the witness).

⚠ LABEL CORRECTED 2026-11-27 (bean for the Coulomb/mirror scorecard rows). This
docstring, the printed header, the witness description and the assertion source
all said "r₀ = 1.2 fm — NO free parameter". Both halves were stale. Since
2026-08-09 (bean qou-usft) `coulomb_energy.R0_FM` is λ̄_π = ℏc/m_π = 1.41382 fm,
not the empirical 1.2 fm (kept there as R0_FM_EMPIRICAL, unused), so every
number in this witness was computed with λ̄_π. And λ̄_π·A^{1/3} is not free of
choice: the coefficient 1 is a SELECTION among the framework's mass scales
(GAP 1 of docs/audits/2026-07-13-pion-radius-and-vol-to-radius-gaps.md) and the
A^{1/3} law is a saturation ASSUMPTION (GAP 2). No continuous parameter is
fitted; one discrete choice is. The numbers did not move; only the label did.

The observed split tracks ΔE_C: the ratio split_AME/ΔE_C runs 0.86–1.07 across A=3–39
(it read "~0.8" when r₀ = 1.2 fm was the radius; with λ̄_π the chain mean is 0.99), i.e.
the split is PROPORTIONAL to Coulomb. The scatter of that ratio bounds the
strong charge-symmetry-breaking.

⚠ THE RATIO IS NOT CONSTANT — corrected 2026-08-25. This docstring, the witness
description and the assertion source all said "≈ constant". They were wrong: the ratio
rises MONOTONICALLY with A, and the +/- 0.06 is a trend, not noise about a mean.
Measured on these same eight rows with exact Fraction arithmetic (see the trend block
below): Pearson r = 0.830, t = 3.65 on 6 dof (crit 2.447 => p < 0.05), and a straight
line beats the mean by 44% in rms (0.0329 vs 0.0589).

The proportionality FINDING is unaffected — the split does track Coulomb, and the
charge-symmetry consequence for the strong kernel stands. What was wrong is the
characterisation of the residual as constant scatter.

CONSEQUENCE, and the reason this matters rather than being pedantry: the A=3 datum is
0.765, against the chain mean of 0.838 — 1.15 sd away. A=3 is the He-3 case that the
m_d - m_u front reads. Anyone quoting the chain mean for it is off by that much. The
witness now carries per-A trend data so no consumer has to take a mean on trust.

QOU consequence: any strong/categorical binding kernel (#2089 log-trace `f_bond`,
#3548 connected `tr_M`) must be charge-symmetric — the split is Coulomb, not strong.
The #2089 kernel's pure-strong A=3 mirror split (2.27 MeV, #3564) is ~3× the whole
observed split and the Coulomb systematics shows this is a SYSTEMATIC requirement (all
A), not an A=3 accident. Constrains the kernel derivation (→ #3548); does not fit binding.

EXPLORATORY — scope-limited (a). Canonical shared Coulomb (no free parameter); no
production wiring.
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE / "substrate"))
sys.path.insert(0, str(HERE))
from _precision import set_compute_dps  # noqa: E402
from fractions import Fraction as F  # noqa: E402

from codata_constants import _ame_binding_mev  # noqa: E402

from coulomb_energy import mirror_displacement_mev  # noqa: E402 — canonical Z(Z−1), R = λ̄_π·A^{1/3}
try:
    from witness_base import WitnessBuilder  # noqa: E402
    _HAVE_WB = True
except ImportError:
    WitnessBuilder = None
    _HAVE_WB = False

set_compute_dps(80)

# mirror pairs: (name, Z_light, Z_heavy, A). Same A, Z_heavy = Z_light + 1 (T_z mirror).
PAIRS = [("3H/3He", 1, 2, 3), ("7Li/7Be", 3, 4, 7), ("11B/11C", 5, 6, 11),
         ("13C/13N", 6, 7, 13), ("15N/15O", 7, 8, 15), ("23Na/23Mg", 11, 12, 23),
         ("27Al/27Si", 13, 14, 27), ("39K/39Ca", 19, 20, 39)]


def split_ame(Z1, Z2, A):
    # lighter-Z mirror binds MORE (less Coulomb) ⇒ positive split = B(lo) − B(hi)
    # mpf end to end (was float(): 8 raw float64 fields reached the witness).
    return mp.mpf(str(_ame_binding_mev(Z1, A))) - mp.mpf(str(_ame_binding_mev(Z2, A)))


def main() -> int:
    print("  Canonical Coulomb ΔE_C: 0s q-Hankel ball at cell q₀² for A≤4; FCC site sum (d = (3/2)λ̄_π, "
          "Yukawa λ̄_π/2, SitePackedCharge) for A≥5 (owner card 2026-12-07); computations/coulomb_energy.py.\n")
    print(f"  {'pair':<11}{'A':>3}{'split_AME':>10}{'ΔE_C':>9}{'split/ΔE_C':>12}")
    ratios = []
    rows = []
    for nm, Z1, Z2, A in PAIRS:
        s = split_ame(Z1, Z2, A)
        # cell=None names the production model explicitly (qou-cdrf guard): the FCC site sum for
        # A >= 5, the 0s q-Hankel ball at c = q0^2 for A <= 4 (owner card 2026-12-07, #12889).
        # cell="q0sq" would select the pre-2026-12-07 ball at every A.
        c = mirror_displacement_mev(Z2, Z1, A, cell=None)
        ratio = s / c
        ratios.append(ratio)
        rows.append((nm, A, s, c, ratio))
        print(f"  {nm:<11}{A:>3}{mp.nstr(s, 6):>10}{mp.nstr(c, 6):>9}{mp.nstr(ratio, 6):>12}")

    n_mp = mp.mpf(len(ratios))
    mean_r = mp.fsum(ratios) / n_mp
    rms_dev = mp.sqrt(mp.fsum((r - mean_r) ** 2 for r in ratios) / n_mp)

    # --- trend in A (added 2026-08-25; the ratio is NOT constant) -------------
    # Exact Fraction arithmetic for intermediate moments, evaluated at 80-dps mpmath.
    _A = [F(int(A)) for _, A, _, _, _ in rows]
    _R = [F(mp.nstr(r, 80)) for *_, r in rows]
    _n = len(_A)
    _mA, _mR = sum(_A) / _n, sum(_R) / _n
    _sAA = sum((a - _mA) ** 2 for a in _A)
    _sRR = sum((r - _mR) ** 2 for r in _R)
    _sAR = sum((a - _mA) * (r - _mR) for a, r in zip(_A, _R))
    _r2 = _sAR * _sAR / (_sAA * _sRR)
    _slope = _sAR / _sAA
    _intercept = _mR - _slope * _mA
    _resid = sum((y - (_intercept + _slope * a)) ** 2 for a, y in zip(_A, _R))

    def _fr_mpf(fr: F) -> mp.mpf:
        return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)

    r2_mp = _fr_mpf(_r2)
    pearson_r = mp.sqrt(r2_mp)
    t_stat = pearson_r * mp.sqrt(mp.mpf(_n - 2)) / mp.sqrt(mp.mpf(1) - r2_mp)
    rms_about_line = mp.sqrt(_fr_mpf(_resid) / mp.mpf(_n))
    ratio_at_A3 = _fr_mpf(_R[0])
    pct_better = mp.mpf(100) * (mp.mpf(1) - rms_about_line / rms_dev)
    pct_spread = mp.mpf(100) * rms_dev / mean_r

    print("\n  TREND IN A (significant under the old ball; tested again here):")
    print(f"    Pearson r = {mp.nstr(pearson_r, 4)}, t = {mp.nstr(t_stat, 4)} on {_n-2} dof "
          f"(crit 2.447 ⇒ p < 0.05)")
    print(f"    slope = {mp.nstr(_fr_mpf(_slope), 5)} per unit A; "
          f"line: {mp.nstr(_fr_mpf(_intercept + _slope*3), 4)} at A=3 → "
          f"{mp.nstr(_fr_mpf(_intercept + _slope*39), 4)} at A=39")
    print(f"    rms about the line {mp.nstr(rms_about_line, 4)} vs about the mean {mp.nstr(rms_dev, 4)} "
          f"({mp.nstr(pct_better, 3)}% better)")
    print(f"    ⇒ quote the A you need: A=3 (³H/³He) is {mp.nstr(ratio_at_A3, 4)}, NOT the mean "
          f"{mp.nstr(mean_r, 4)}")
    print(f"\n  split/ΔE_C = {mp.nstr(mean_r, 4)} ± {mp.nstr(rms_dev, 3)}  (mean ± RMS scatter, {mp.nstr(pct_spread, 3)}%)")

    # QOU consequence
    kernel_a3 = mp.mpf("2.271")                # #2089 pure-strong A=3 mirror split (#3564)
    split_a3 = rows[0][2]
    print("\n### QOU consequence — the strong kernel must be charge-symmetric")
    print("  The observed split is Coulomb (∝ ΔE_C, one shared radius law, all A), so the")
    print("  strong/categorical kernel must NOT carry it. The #2089 pure-strong A=3 mirror")
    print(f"  split = {mp.nstr(kernel_a3, 4)} MeV (#3564) is {mp.nstr(kernel_a3 / split_a3, 3)}× the whole observed")
    print(f"  A=3 split ({mp.nstr(split_a3, 4)} MeV) — and the systematics shows charge symmetry is")
    print("  required at ALL A, not an A=3 accident. Any QOU strong kernel (#2089 f_bond,")
    print("  #3548 connected tr_M) must be charge-symmetric, Coulomb sourced separately.")
    print("  Scope-(a): constrains the kernel derivation, does not fit binding.")

    if _HAVE_WB:
        wb = WitnessBuilder("mirror-nuclei-coulomb-systematics", engine="mpmath")
        wb.set_description(
            "The mirror binding split is Coulomb across the isobaric chain ³H/³He…³⁹K/³⁹Ca: "
            "using the repo's production Coulomb displacement (owner card 2026-12-07, issue #12889): "
            "A = 3 the derived 0s q-Hankel ball f = 0.520011 at cell c = q₀² (Conditional on CellFibreSteps); "
            "A >= 5 the FCC site sum, charges on the first A FCC sites at spacing (3/2)λ̄_π (NOT derived, "
            "bean qou-mbfv), Yukawa range λ̄_π/2, isospin average Z(Z−1)S(A)/(A(A−1)) "
            "(Conditional on SitePackedCharge), λ̄_π = ℏc/m_π; "
            "the ratio split_AME/ΔE_C has mean "
            f"{mp.nstr(mean_r, 3)} ± {mp.nstr(rms_dev, 2)} across A=3–39. "
            "Trend in A (the old ball gave Pearson r = 0.924, t = 5.9): now "
            f"Pearson r = {mp.nstr(pearson_r, 3)}, t = {mp.nstr(t_stat, 3)} on 6 dof (critical 2.447), "
            f"and a line beats the mean by {mp.nstr(pct_better, 2)}% in rms. "
            f"At A=3 (³H/³He, 0s q-Hankel shape) the ratio is {mp.nstr(ratio_at_A3, 3)}, "
            f"not the chain mean {mp.nstr(mean_r, 3)}. Scope-(a), no fitting."
        )
        wb.add_data("mirror_pairs", [
            {"pair": nm, "A": A, "split_AME": s, "coulomb_canonical": c, "ratio": r}
            for nm, A, s, c, r in rows])
        wb.add_data("ratio_mean", mean_r)
        wb.add_data("ratio_rms_scatter", rms_dev)
        wb.add_data("ratio_trend_in_A", {
            "pearson_r": pearson_r,
            "t_statistic": t_stat,
            "dof": _n - 2,
            "t_critical_p05": mp.mpf("2.447"),
            "slope_per_A": _fr_mpf(_slope),
            "line_at_A3": _fr_mpf(_intercept + _slope * 3),
            "line_at_A39": _fr_mpf(_intercept + _slope * 39),
            "rms_about_line": rms_about_line,
            "rms_about_mean": rms_dev,
            "ratio_at_A3": ratio_at_A3,
            "note": ("A=3 uses the derived 0s q-Hankel ball at cell q₀²; A=7..39 use the FCC site sum "
                     "(owner card 2026-12-07). Under the pre-2026-12-07 ball the ratio rose with A "
                     "(r = 0.924); quote the A you need, not ratio_mean."),
        })
        wb.add_assertion(
            name="mirror_split_proportional_to_canonical_coulomb_all_A",
            computed=str(int(rms_dev / mean_r < mp.mpf("0.15"))), expected="1", tolerance=0,
            source=(f"split_AME/ΔE_C(production Coulomb: A=3 q-Hankel ball at q₀², A>=5 FCC site sum) = "
                    f"{mp.nstr(mean_r, 4)} ± {mp.nstr(rms_dev, 3)} ({mp.nstr(pct_spread, 2)}% spread) "
                    "across 8 mirror pairs A=3–39 ⇒ the split is proportional to Coulomb ⇒ "
                    "the strong kernel must be charge-symmetric."))
        wb.add_assertion(
            name="mirror_ratio_no_significant_trend_in_A",
            computed=str(int(abs(t_stat) < mp.mpf("2.447"))), expected="1", tolerance=0,
            source=(f"Pearson r = {mp.nstr(pearson_r, 4)} between split/ΔE_C and A over the 8 pairs; "
                    f"|t| = {mp.nstr(abs(t_stat), 4)} on 6 dof against the 2.447 two-sided p=0.05 critical "
                    "value (the pre-2026-12-07 ball gave t = 5.9, a significant rise; this assertion was "
                    "mirror_ratio_trends_monotonically_with_A under that model). "
                    f"A straight line has rms {mp.nstr(rms_about_line, 4)} against the "
                    f"mean's {mp.nstr(rms_dev, 4)}. At A=3 (0s q-Hankel) the ratio is {mp.nstr(ratio_at_A3, 4)}."))
        import q_parameter as _qp  # anchor of every q this run read (qou-po7i)
        _a = "muon" if _qp._anchor in ("ideal", "muon") else "proton"
        out = wb.save({"q0Anchor": _a, "q0Value": _qp.Q_50_DIGIT_STR,
                 "q0AnchorReason": "reads q through q_parameter"})
        print(f"\nWitness: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
