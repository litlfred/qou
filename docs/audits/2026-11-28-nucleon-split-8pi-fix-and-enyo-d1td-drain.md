# Audit Report — Form-B `(8π)` Fix in `nucleon_split_*` & Drain of Beans `qou-enyo` and `qou-d1td` (`cj118`)

**Date:** `2026-11-28`  
**Branch:** `claude/fix-nucleon-split-8pi-and-drain-enyo-d1td-20261128`  
**Beans:** `qou-mbfv` / `qou-npdq` (adjacent Form-B bug fix), `qou-enyo` (parent `qou-trd0`), `qou-d1td` & `cj118` (parent `b9cj`)  
**Pin & Discipline:** `q0Anchor = "proton"`, `WORK_DPS = 85`, `0 float64`, `0 sorry`, `0` custom axioms (`NO FITTING EXCEPT CAL-1/2/3`)

---

## 1. Upstream Form-B `(8\pi)^2 \to 8\pi` $\alpha_{\mathrm{EM}}^{-1}$ Bug Fix (`nucleon_split_two_scale_probe.py` & `nucleon_split_scale_ratio_probe.py`)

### 1.1 Defect & Contamination Check
- In `computations/probes/nucleon_split_two_scale/nucleon_split_two_scale_probe.py:37` and its upstream source `computations/probes/nucleon_split_scale_ratio/nucleon_split_scale_ratio_probe.py:23`, the Form-B Habiro self-energy normalization was written as `((q**2 - q**-2) / h) / (mpf(8) * pi) ** 2` instead of the canonical `[2]_q / (8\pi)` (`alpha_em_schwinger_ladder_probe.py`, `accuracy_conditional_discharge_probe.py:426`).
- **Measured 85-dps shift at $q_0^{(p)} = 1.109978582751381115797899850164193529723\dots$:**
  - **Before (`(8\pi)^2` bug):** $\alpha_{\mathrm{EM}}^{-1} = 137.0354386684586475878887\dots$
  - **After (`8\pi` exact Form-B):** $\alpha_{\mathrm{EM}}^{-1} = 137.0359991269509124201727\dots$ (relative shift $+4.0899\;\mathrm{ppm}$).
- Both probes are upgraded from 50-dps `Q_50_DIGIT_STR` to `WORK_DPS = 85` via `qou_substrate.constants.q_at(85)` (`0` `float64` entry points), registered under `physical_proton` in `computations/q0_anchor_manifest.json`, and `nucleon_split_two_scale_probe.py` now emits a two-step SHA-stamped witness `computations/probes/nucleon_split_two_scale/nucleon_split_two_scale_probe.witness.json`.
- **Corpus contamination search (`git grep "8.*pi.*\*\*.*2"` across `computations/`):** Only `nucleon_split_two_scale_probe.py` and `nucleon_split_scale_ratio_probe.py` carried this 1-loop Form-B typo (`nucleon_split_gibbs_coulomb_probe.py` calls `meson_em_sinh_closed_form.alpha_em_inv_derived`, which was unaffected; 2-loop probes legitimately carry `(8\pi)^2` in the 2-loop coefficient $c_2$).

---

## 2. Bean `qou-enyo` — Per-Item Inspection & Resolution of Residual Shadow / Divergent Stubs

### 2.1 Complete Accounting of the `2026-06-14` Shadow Residue
1. Of the `13` residual shadow stubs remaining before `f2c9b51b9d9`:
   - `7` were deleted in `f2c9b51b9d9` (`birthday-grading`, `surreal-blowup-calculus`, `jet-horizon`, `quantum-dilogarithm-disambiguation`, `canonical-braid-interface-composition`, `gs-archimedean-agreement-trace`, `gs-archimedean-agreement-residue`);
   - `4` were deleted in `7a82a5453a3` (`brunnian-property-of-borromean`, `gs-graded-markov-trace-existence`, `hyperbolic-volume-transcendence`, `q-gl-conjecture`);
   - `mass-theory/reidemeister-mass-invariance.lean` (`350` lines) was re-verified directly: it carries genuine proofs (`knot_invariant_is_regular`, `writhe_R2_invariant`, `writhe_R3_invariant`, `identity_preserved_by_shell_transition`, `calibrated_mass_pos_of_borromeanQuark`) with no library twin for `identity_preserved_by_shell_transition`, and **stays** per `qou-enyo`'s standing rule;
   - The remaining `4` library-matched stubs (`staircase-partition`, `hecke-anyonic-substrate`, `quantum-langlands-dual`, `reverse-limit-q-to-infinity`) were already cleared on `main`.

### 2.2 Live Residual Shadow & §0a-Inverse Repairs Executed in This PR
Running `scripts/lean-sibling-library-divergence-audit.py`, `scripts/lean-prop-field-carrier-audit.py`, and a full `905`-sibling scan surfaced three actionable residual defects, all resolved here:
1. **`folio/quantum-observable-universe/mass-theory/hq-bi-filtration.lean` & `lean/QOU/BringsSurface/HqBiFiltration/BiFiltration.lean`:**
   - **Before:** `mass-theory/hq-bi-filtration.lean` was the **sole** `"sibling ASSUMES, library does not"` epistemic-risk hit across all `905` siblings (`4` `opaque` types + tautological `P → P` `bar_compatible`, plus a broken `Mathlib.Algebra.Hopf.Basic` / `HopfAlgebra` import flagged in `hq-bi-filtration.qa.json`), shadowing the genuine `[Ring A]` `structure BiFiltration` in `lean/QOU/BringsSurface/HqBiFiltration/BiFiltration.lean`.
   - **After:** Replaced all `4` `opaque` declarations and the tautological `bar_compatible` with the `[Ring A]` `structure BiFiltration` in exact lockstep between sibling and library, adding `stratum_mono`, `zero_mem_stratum`, `mul_mem_stratum` (convolution closure on `e`-fixed elements), and `bar_maps_stratum` (anti-multiplicative mirror map `F.stratum n → F'.stratum n`). `lean-sibling-library-divergence-audit.py` now reports **`0` `"sibling ASSUMES, library does not"`** across the entire repository.
2. **`folio/quantum-observable-universe/lean/QOU/FluidDynamics/kelvin_dispersion_derivation.lean`:**
   - **Before:** Last unpromoted fluid-dynamics §0a-inverse twin left after `qou-klr1` (`#8180`), carrying the decoy `dispersion_derived : Prop` + `dispersion_active : dispersion_derived` fields flagged by `lean-prop-field-carrier-audit.py`.
   - **After:** Promoted the non-decoy `KelvinDispersionContext` from `fluid-dynamics/kelvin-dispersion-derivation.lean`, proving `kelvin_dispersion_derivation : ctx.laplacian k = -(ctx.qInt k) ^ 2` from `zDq_ladder` and `laplacian_def` (`0` decoy/prop-field hits).
3. **`folio/quantum-observable-universe/mass-theory/mass-element-nf.lean`:**
   - **Before:** Carried `gamma_zero : True` and a fabricated global `instance canonical (β : Type*) : HeckeMassNF β` (`(1, 1, 1)`, `gamma_zero := trivial`), violating `AGENTS.md §3b`.
   - **After:** Replaced `gamma_zero : True` with `a₀ : R` and `gamma_zero : a₀ = 0` over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, proved `coeff_gamma_eq_zero` and `coeff_sum_pos`, and removed the fabricated global instance.

---

## 3. Beans `qou-d1td` & `cj118` — Non-Vacuous §3b Upgrades for `q`-BSD and Yang–Mills

1. **Yang–Mills Mass-Gap §3b Carrier (`QOU/LiftingDescent/MassGap.lean` & `QOU/BraidsAndKnots/CrossingGradedModel.lean`):**
   - Removed the decoy `mass_gap_holds : Prop` + `gap_present : mass_gap_holds` fields from `HasYangMillsMassGap` (clearing `HasYangMillsMassGap.gap_present` from `lean-prop-field-carrier-audit.py`).
   - `HasYangMillsMassGap (q : ℝ) (tm : CategoricalTransferMatrix) : Prop` now carries `hq : 1 < q` and `mass_gap : massGapBound q ≤ tm.gapValue`, unconditionally **deriving** `HasYangMillsMassGap.gap_positive`, `HasYangMillsMassGap.toYangMillsMassGap`, and `yangMillsMassGap_construction`, and updating `instHasYangMillsMassGapCrossingGraded`.
   - Added division-free `[CommRing R]` `clearedCrossingGap q = (q + 1)(q - 1)³`, `crossingEnergyGap_at_neg_one`, and `crossingEnergyGap_eq_zero_iff` (`q ≠ 0 → (crossingEnergyGap q = 0 ↔ q = 1 ∨ q = -1)`), formally discharging the $\mu_2 = \{1, -1\}$ vanishing statement in `yang-mills-mass-gap.md`.
2. **`q`-Birch and Swinnerton-Dyer §3b Carrier (`QOU/Observations/QBirchSwinnertonDyer.lean`, wired into `QOU.lean`):**
   - Aligned namespace `QOU.Observations.QBirchSwinnertonDyer` with `q-birch-swinnerton-dyer.ts`'s `lean.ref` (retaining `abbrev QOU.AppendixSurreals.QBirchSwinnertonDyer` for compatibility) and lifted the carrier to **`[CommRing R]`** (`0 [Field]`, `0 field_simp`, `0 Real.*`, `0 sorry`, `0` global instances).
   - Encoded both Weak `q`-BSD (`ordVanishing = qRank`) and cleared arbitrary-rank Full `q`-BSD (`torsOrderSq * leadingDeriv = qFactorialRank * omega * regulator * shaOrder * tamagawaProd` + `rank0_unit_factors`), **deriving** `full_bsd_rank0` as a theorem rather than an extra axiom, and bridging to `QOU.descartes_rank_zero` (`descartes_qou_rank_zero_bsd_collapse`).
