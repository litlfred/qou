# Consolidation of the `ℏ_q` (`hbarQ = 1 - q⁻¹`) Spelling & Body Family (`qou-6bla`)

**Date:** 2026-11-28 · **Bean:** `qou-6bla` (Half One; Half Two closed in `qou-qint` `#10186`) · **Discipline:** `0 sorry`, `0` custom axioms, `0 Real.*`, `0 [Field]` / `0 field_simp` in new `[CommRing R]` module, `#never-self-merge`.

## 1. Canonical `[CommRing R]` Home (`MathlibExt/HbarQCanonical.lean`)

[`MathlibExt/HbarQCanonical.lean`](../../folio/quantum-observable-universe/lean/MathlibExt/HbarQCanonical.lean) (`namespace QOU.HbarQ`, wired into `QOU.lean`) establishes the single canonical division-free definition and algebraic toolkit over **any `[CommRing R]`** (`0 [Field]`, `0 field_simp`, `0 Real.*`):

* `hbarQ (q : Rˣ) : R := 1 - (↑q⁻¹ : R)` and `hbarQSq (q : Rˣ) : R := (hbarQ q) ^ 2`
* `hbarQOfInv (qinv : R) : R := 1 - qinv`
* `barOddGen (q : Rˣ) : R := (q : R) - (↑q⁻¹ : R)` (`h = q - q⁻¹`)
* **Division-free normal-form identities:** `sub_one_mul_inv_eq_hbarQ` (`(q - 1) · q⁻¹ = hbarQ q`), `hbarQ_mul_eq_sub_one` (`hbarQ q · q = q - 1`), `hbarQSq_mul_sq_eq_sub_one_sq`, and `one_sub_hbarQSq_mul_sq` (`(1 - hbarQSq q) · q² = 2q - 1`).
* **Bar-parity identities (`q ↦ q⁻¹`):** `hbarQ_bar_covariant` (`hbarQ q⁻¹ = -q · hbarQ q`), `hbarQSq_bar_covariant` (`hbarQSq q⁻¹ = q² · hbarQSq q`), `neg_hbarQ_mul_bar_eq_q_mul_hbarQSq`, `q_mul_hbarQSq_eq_chord` (`q · hbarQSq q = q + q⁻¹ - 2`), `q_mul_hbarQSq_bar_invariant`, and `hbarQ_pow_two_mul_bar_invariant`.
* **Separation of `barOddGen` (`q - q⁻¹`) from `hbarQ` (`1 - q⁻¹`):** `barOddGen_eq_hbarQ_mul_add_one` (`barOddGen q = hbarQ q · (q + 1)`), `barOddGen_sub_hbarQ` (`barOddGen q - hbarQ q = q - 1`), and `barOddGen_eq_hbarQ_iff` (`barOddGen q = hbarQ q ↔ q = 1`).

## 2. Consolidated Identifier & Body Sites (`qou-6bla` Half One)

Every `1 - q⁻¹` / `(q - 1) / q` / `1 - 1 / q` definition in the `ℏ_q` family has been consolidated onto canonical identifier **`hbarQ`** and division-free body **`1 - q⁻¹`** (eliminating the `QOU.QBeta.hbarQ` `L~L DRIFTED` collision and `QOU.BraidKnot.hbarQ` `L~S DRIFTED` collision in `lean-name-surface-audit.py`):

| Module | Before | After (`qou-6bla`) |
|---|---|---|
| `QOU/BraidsAndKnots/QBetaLadderPrimitives.lean` (+ `QBetaCategoricalPrecisionLadder`, `LadderConventionLocalisation`) | `def hbarQ' (q : ℝ) := (q - 1) / q` | `def hbarQ (q : ℝ) := 1 - q⁻¹` |
| `QOU/BraidsAndKnots/MmuR9V9Closure.lean` | Duplicate `def hbarQ (q : ℝ) := hbarQ' q` | Reuses `QBetaLadderPrimitives.hbarQ` directly |
| `QOU/BraidsAndKnots/MuPCarrierBarParity.lean` (+ `MuPCarrierOrderWindow`, `MuPCorrectionAdmissibility`) | `def hbarGen (q : K) := 1 - q⁻¹` | `def hbarQ (q : K) := 1 - q⁻¹` (`rfl` agreement on `ℝ`!) |
| `HeckeTemperleyLieb/MarkovCrossingReversal.lean` | `def hbarOf (q : R) := 1 - q⁻¹` | `def hbarQ (q : R) := 1 - q⁻¹` |
| `QOU/BraidsAndKnots/FlavourSplitBarParity.lean` | `def hbarOf (q : R) := 1 - q⁻¹` | `def hbarQ (q : R) := 1 - q⁻¹` |
| `QOU/Core/CategoricalHamiltonianLegendre.lean` (+ `ReebHamiltonianChartBridge`) | `def hbarChart (q : K) := 1 - q⁻¹` | `def hbarQ (q : K) := 1 - q⁻¹` |
| `QOU/MassTheory/LevelWeightEnergy.lean` | `def hbar (q : F) := 1 - q⁻¹` | `def hbarQ (q : F) := 1 - q⁻¹` |
| `QOU/MassTheory/MuonLevelRatio.lean` | `def hbar (q : F) := 1 - q⁻¹` | `def hbarQ (q : F) := 1 - q⁻¹` |
| `QOU/MassTheory/ProtonTwelveOrigin.lean` | `def hbar (q : K) := 1 - q⁻¹` | `def hbarQ (q : K) := 1 - q⁻¹` |
| `QOU/Nuclear/E0MuonUnit.lean` | `def hbar (q : R) := 1 - q⁻¹` | `def hbarQ (q : R) := 1 - q⁻¹` |
| `QOU/Nuclear/E0WeightAllWords.lean` (+ `EnergyScaleMap`) | `def hbar (q : ℝ) := 1 - q⁻¹` | `def hbarQ (q : ℝ) := 1 - q⁻¹` |
| `QOU/Observations/ElectronUnitSplit.lean` (+ `InhomogeneousLeptonLoopResolvent`, `LowCrossingThreeBraidTauSelection`) | `def hbar (q : R) := 1 - q⁻¹` | `def hbarQ (q : R) := 1 - q⁻¹` |
| `QOU/StandardModel/ElectroweakBringSchwingerBridge.lean` (+ 7 callers) | `def ewHbarQ (q : ℝ) := 1 - q⁻¹` | `def hbarQ (q : ℝ) := 1 - q⁻¹` |
| `QOU/Observations/Conjectures.lean` | `def surrealHbarScale (q : K) := 1 - q⁻¹` | `def hbarQ (q : K) := 1 - q⁻¹` |
| `QOU/BraidsAndKnots/BindingScaleCandidates.lean` | `def hbarQ (q : R) := (q - 1) / q` | `def hbarQ (q : R) := 1 - q⁻¹` |
| `QOU/BraidsAndKnots/QSubstrate.lean` | `def hbarQ : ℝ := (q_0 - 1) / q_0` | `def hbarQ : ℝ := 1 - q_0⁻¹` |
| `QOU/BraidsAndKnots/TwoRoutesProtonMass.lean` | `def hbarQ : ℝ := (q - 1) / q` | `def hbarQ : ℝ := 1 - q⁻¹` |
| `QOU/Confinement/silver_ratio_beta_decay_null.lean` | `def hbarQ (q : ℝ) := 1 - 1 / q` | `def hbarQ (q : ℝ) := 1 - q⁻¹` |
| `QOU/Nuclear/TowerGeometricSum.lean` | `def hbarQ (q : ℝ) := 1 - 1 / q` | `def hbarQ (q : ℝ) := 1 - q⁻¹` |
| `predicted-spectra/q-value-transition.lean`, `categorical-{neutron,proton}.lean` | `hbarQ' := 1 - 1 / q`, `let hbar_q` | `hbarQ := 1 - q⁻¹`, `let hbarQ` |

## 3. Verified Non-`ℏ_q` Exclusions Preserved Untouched

* `PinRobustnessOfRatios.hbarInvSq`, `FiniteJetNormPoleOrder.hbarInvSq` (`ℏ_q⁻²`)
* `QuantumTwoIdentity.qHbarSq` (`q · ℏ_q² = [2]_q - 2`)
* `ToddDilogExpansion.hbarLogPoch{,Coeff}` (formal power series in `ℏ`)
* `discrete_vortex_spectrum.hbar`, `kelvin_dispersion_derivation.hbar` (physical reduced Planck constant `ℏ`)
* `quantumPlanckConstant` (`quantum-planck-constant.ts` `lean.ref` on manifold field `ArchimedeanAetherField M`)

## 4. Adjacent Pre-Existing Compile Fixes Caught During Full-Cone Verification

Full-cone compilation (`75/75` touched + downstream library modules + `3/3` block siblings) surfaced and repaired two pre-existing tactic bugs in downstream modules:
* `QOU/StandardModel/ElectroweakConditionalDischarge.lean:871`: `linear_combination hlin + htarget` → `linear_combination hlin - htarget` (`hlin` and `htarget` share `-(1 + q²)`, so subtraction cancels `1 + q²` to isolate `(2q)(D - [2]_q/2) = 0`).
* `QOU/EightfoldWay/MesonH4StrandPairAndUvGate.lean:165,173`: `exact_mod_cast h1_int` and `simp only [qBalU_two_rat] at h2_rat` (replacing positional `rw [qBalU_two_rat, ..., qBalU_two_rat 2, ...]` which failed when `l₂ + 2 = 2` or `l₃ + 1 = 2` already rewrote `qBalU q₂ 2` on the RHS).
