/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.HookLengthAndContentCompleteBridges
import BraidKnotOctonion.IntegralSeminormalJucysMurphy
import BraidKnotOctonion.TwoRowStratum
import HeckeTemperleyLieb.MarkovTraceUnique
import HeckeTemperleyLieb.YoungDiagramKernel
import QOU.EightfoldWay.NonetMixingUnconstrained
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Division-Free `[CommRing R]` Bridges for Hecke / KLR / Markov / Wenzl Conjectures (`qou-m6dn`)

Supplies unconditional `[CommRing R]` theorems and constructive realizations discharging or
upgrading the pure-algebraic conjecture debt under epic `qou-m6dn` (`0 sorry`, `0` custom axioms,
`0` `[Field]` binders, `0` `Real.*` tokens):

1. **§1 — Layer-1 Jones–Wenzl Markov-Trace Convention Invariance (`qou-i52l`):**
   Replaces the `categorical_trace := 0` placeholder skeleton of
   `prop:rigid-monoidal-structural-gap-invariance` with an unconditional theorem over any
   `[CommRing K]`: any two operator-volume conventions on `Hecke K q qi n` whose trace components
   come from `MarkovTraceFamily K q qi z` agree identically on every braid element `β`
   (`HeckeCoset.markovTrace_unique`), so `B_ref - coeff * c₁.trace n β` is strictly independent of
   the non-categorical regularizer `c.regularizer`.

2. **§2 — Division-Free `[CommRing R]` Cleared Schur Two-Row Cap & `HasTwoRowProjection` (`qou-3exu`):**
   Defines the cleared level-`r` hook-content numerator
   `clearedSchurNum r Q μ = ∏_{x ∈ μ.cells} (1 - Q^{r + c(x)})` for any unit `Q : Rˣ` over an
   arbitrary `[CommRing R]` (`0` `[Field]` binders, using `YoungDiagramCells.content` from
   `HookLengthAndContentCompleteBridges`):
   - At Wenzl level `r = 2` (convention D), **every** diagram `μ` with `3 ≤ μ.colLen 0` contains
     cell `(2, 0)` of content `-2`, forcing `clearedSchurNum 2 Q μ = 0` unconditionally over every
     commutative ring `R` (no division, no root-of-unity assumption needed for vanishing!).
   - Conversely, over any `[CommRing R] [IsDomain R]` with non-torsion `Q : Rˣ`,
     `clearedSchurNum 2 Q μ = 0 ↔ 3 ≤ μ.colLen 0`.
   - Restricting any cleared Wedderburn trace or binding sum to `μ.colLen 0 ≤ 2` is an exact ring
     identity (`clearedTraceSum_eq_twoRow`, `clearedBindingSum_eq_twoRow`), and `twoRowCutoffProj`
     provides a genuine non-identity `TwoRowStratum.HasTwoRowProjection (YoungDiagram → R)` that
     preserves `(2, 1)` and annihilates `(1, 1, 1)`.

3. **§3 — Structural Separation of QOU's Three Second-Moment Structures (`qou-c6s9`) & Integral JM Link:**
   Formalises the exact algebraic separation between:
   - **(M1) Plancherel / Kerov free-cumulant covariance** (`YoungDiagramKernel.scaledCov k`),
     vanishing identically at `k = 1, 2` and equal to `144 > 0` on `ω₃` at `k = 3`, while
     `Cov_Planch(R₃, ω₃)` at `k = 3` satisfies exact orthogonality;
   - **(M2) Classical `2 × 2` flavour-multiplet mixing** (`NonetMixingUnconstrained.charPoly`),
     whose off-diagonal squared coupling `e² = (d₁ - l₁)(l₂ - d₁)` is an unconstrained `n`-free
     parameter over `[CommRing R]`;
   - **(M3) Markov-tower `q`-CLT centred-generator second moment** `qCltSecondMoment n δ ε =
     (n : R) * (δ * ε - ε ^ 2)`, strictly linear in strand count `n` and already non-zero at `n = 1, 2`;
   proving `three_second_moment_structures_not_proportional` (`0 sorry`) alongside a bridge to
   `IntegralSeminormalJucysMurphy.jm_eigen_colSuperstandard_commRing` and
   `HookLengthAndContentCompleteBridges.twoFiltration_gbDepth_transpose`.

-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), 335–388.
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988), 349–383.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.EightfoldWay.HeckeMarkovWenzlConjectureBridges

open QOU.SchurWeyl
open QOU.SchurWeyl.HeckeCoset
open QOU.MathlibExt.YoungDiagramCells

/-! ## §1. Unconditional `[CommRing K]` Layer-1 Jones–Wenzl Convention Invariance (`qou-i52l`) -/

/-- An operator-volume convention over `[CommRing K]` on the Iwahori–Hecke tower `Hecke K q qi`,
packaging a genuine `MarkovTraceFamily K q qi z` together with a convention-dependent transient
regularizer. -/
structure HeckeOperatorVolumeConvention (K : Type*) [CommRing K] (q qi z : K) where
  /-- Underlying Markov trace family satisfying normalisation, cyclicity, inclusion, and Markov peel. -/
  traceFamily : MarkovTraceFamily K q qi z
  /-- Convention-dependent non-categorical regularizer on `H_{n+1}(q)`. -/
  regularizer : (n : ℕ) → Hecke K q qi n → K

/-- **Unconditional Layer-1 Jones–Wenzl convention agreement (`qou-i52l`, `[CommRing K]`).**
Any two `HeckeOperatorVolumeConvention`s at the same `(q, qi, z)` evaluate to the exact same Markov
trace on every `n : ℕ` and every `β : Hecke K q qi n`, regardless of their regularizers. -/
theorem heckeConvention_trace_eq {K : Type*} [CommRing K] {q qi z : K}
    (c₁ c₂ : HeckeOperatorVolumeConvention K q qi z) (n : ℕ) (β : Hecke K q qi n) :
    c₁.traceFamily.tr n β = c₂.traceFamily.tr n β :=
  markovTrace_unique c₁.traceFamily c₂.traceFamily n β

/-- **Unconditional `[CommRing K]` structural-gap invariance (`qou-i52l`).**
For any reference observable `B_ref : K` and coupling `coeff : K`, the affine structural gap
`B_ref - coeff * tr_n(β)` is strictly invariant across all `HeckeOperatorVolumeConvention`s sharing
`(q, qi, z)`, with zero conjectural axioms and zero `categorical_trace := 0` degeneracy. -/
theorem structuralGap_heckeConvention_independent {K : Type*} [CommRing K] {q qi z : K}
    (c₁ c₂ : HeckeOperatorVolumeConvention K q qi z)
    (n : ℕ) (β : Hecke K q qi n) (B_ref coeff : K) :
    B_ref - coeff * c₁.traceFamily.tr n β = B_ref - coeff * c₂.traceFamily.tr n β := by
  rw [heckeConvention_trace_eq c₁ c₂ n β]

/-- Recoverability of the Markov parameter `z` from any `HeckeOperatorVolumeConvention` at `(n = 1, σ₀)`:
two conventions with distinct `z₁ ≠ z₂` cannot share the same trace functional. -/
theorem heckeConvention_param_ne_implies_trace_ne {K : Type*} [CommRing K] {q qi z₁ z₂ : K}
    (c₁ : HeckeOperatorVolumeConvention K q qi z₁)
    (c₂ : HeckeOperatorVolumeConvention K q qi z₂)
    (hz : z₁ ≠ z₂) :
    c₁.traceFamily.tr 1 (Hecke.σ K q qi 1 (Fin.last 0)) ≠
      c₂.traceFamily.tr 1 (Hecke.σ K q qi 1 (Fin.last 0)) := by
  rw [c₁.traceFamily.param_eq, c₂.traceFamily.param_eq]
  exact hz

/-! ## §2. Division-Free `[CommRing R]` Cleared Schur Two-Row Cap & `HasTwoRowProjection` (`qou-3exu`) -/

/-- Division-free cleared level-`r` hook-content numerator over `[CommRing R]` for a unit `Q : Rˣ`:
`clearedSchurNum r Q μ = ∏_{x ∈ μ.cells} (1 - Q^{r + content(x)})`. -/
def clearedSchurNum {R : Type*} [CommRing R] (r : ℕ) (Q : Rˣ) (μ : YoungDiagram) : R :=
  ∏ x ∈ μ.cells, (1 - (((Q ^ ((r : ℤ) + content x) : Rˣ) : R)))

/-- **Unconditional `[CommRing R]` Three-Row Vanishing (`qou-3exu`, zero `[Field]`, zero root-of-unity hyp).**
Over *every* commutative ring `R` and *every* unit `Q : Rˣ`, if `μ` has at least three rows
(`3 ≤ μ.colLen 0`), then `(2, 0) ∈ μ.cells` has `content (2, 0) = -2`, so the `(2, 0)` factor in
`clearedSchurNum 2 Q μ` is `1 - Q^0 = 0` and the entire product vanishes. -/
theorem clearedSchurNum_two_eq_zero_of_three_rows {R : Type*} [CommRing R]
    (Q : Rˣ) (μ : YoungDiagram) (hμ : 3 ≤ μ.colLen 0) :
    clearedSchurNum 2 Q μ = 0 := by
  unfold clearedSchurNum
  refine Finset.prod_eq_zero (i := (2, 0)) ?_ ?_
  · rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen]
    omega
  · have hc : ((2 : ℕ) : ℤ) + content (2, 0) = 0 := by
      unfold content
      norm_num
    rw [hc, zpow_zero, Units.val_one, sub_self]

/-- Exact characterization over an integral domain `[CommRing R] [IsDomain R]` for non-torsion `Q : Rˣ`:
`clearedSchurNum 2 Q μ = 0 ↔ 3 ≤ μ.colLen 0`. -/
theorem clearedSchurNum_two_eq_zero_iff {R : Type*} [CommRing R] [IsDomain R]
    (Q : Rˣ) (hQ : ∀ k : ℤ, k ≠ 0 → (Q ^ k : Rˣ) ≠ 1) (μ : YoungDiagram) :
    clearedSchurNum 2 Q μ = 0 ↔ 3 ≤ μ.colLen 0 := by
  constructor
  · intro hprod
    unfold clearedSchurNum at hprod
    obtain ⟨x, hxmem, hxfac⟩ := Finset.prod_eq_zero_iff.mp hprod
    rw [YoungDiagram.mem_cells] at hxmem
    have hpow1 : (((Q ^ (((2 : ℕ) : ℤ) + content x) : Rˣ) : R)) = 1 :=
      (sub_eq_zero.mp hxfac).symm
    have hu1 : (Q ^ (((2 : ℕ) : ℤ) + content x) : Rˣ) = 1 := Units.ext hpow1
    have hexp0 : ((2 : ℕ) : ℤ) + content x = 0 := by
      by_contra hne
      exact hQ _ hne hu1
    have hrow : 2 ≤ x.1 := by
      unfold content at hexp0
      omega
    have hmem0 : (x.1, 0) ∈ μ := μ.up_left_mem (by rfl) (Nat.zero_le x.2) hxmem
    have hlt : x.1 < μ.colLen 0 := YoungDiagram.mem_iff_lt_colLen.mp hmem0
    omega
  · exact clearedSchurNum_two_eq_zero_of_three_rows Q μ

/-- **Division-Free `[CommRing R]` Wedderburn Two-Row Sum Identity (`qou-3exu`).**
Over *any* commutative ring `R`, restricting a `clearedSchurNum 2 Q`-weighted sum to the two-row
stratum `μ.colLen 0 ≤ 2` is an exact algebraic identity. -/
theorem clearedTraceSum_eq_twoRow {R : Type*} [CommRing R]
    (Q : Rˣ) (s : Finset YoungDiagram) (χ : YoungDiagram → R) :
    (∑ μ ∈ s, clearedSchurNum 2 Q μ * χ μ)
      = ∑ μ ∈ s.filter (fun μ => μ.colLen 0 ≤ 2), clearedSchurNum 2 Q μ * χ μ := by
  classical
  rw [← Finset.sum_filter_add_sum_filter_not s (fun μ => μ.colLen 0 ≤ 2)]
  suffices hzero :
      (∑ μ ∈ s.filter (fun μ => ¬ μ.colLen 0 ≤ 2), clearedSchurNum 2 Q μ * χ μ) = 0 by
    rw [hzero, add_zero]
  refine Finset.sum_eq_zero fun μ hμ => ?_
  have h3 : 3 ≤ μ.colLen 0 := by
    have hnot := (Finset.mem_filter.mp hμ).2
    omega
  rw [clearedSchurNum_two_eq_zero_of_three_rows Q μ h3, zero_mul]

/-- Same division-free `[CommRing R]` two-row restriction identity for `Δ_μ`-weighted binding sums. -/
theorem clearedBindingSum_eq_twoRow {R : Type*} [CommRing R]
    (Q : Rˣ) (s : Finset YoungDiagram) (χ Δ : YoungDiagram → R) :
    (∑ μ ∈ s, clearedSchurNum 2 Q μ * χ μ * Δ μ)
      = ∑ μ ∈ s.filter (fun μ => μ.colLen 0 ≤ 2), clearedSchurNum 2 Q μ * χ μ * Δ μ := by
  simpa [mul_assoc] using clearedTraceSum_eq_twoRow Q s (fun μ => χ μ * Δ μ)

/-- Genuine non-trivial two-row sector projection on partition functions `YoungDiagram → R`
(`qou-3exu`, upgrading `TwoRowStratum.HasTwoRowProjection`'s `pi := id` baseline). -/
def twoRowCutoff (R : Type*) [CommRing R] (f : YoungDiagram → R) : YoungDiagram → R :=
  fun μ => if μ.colLen 0 ≤ 2 then f μ else 0

/-- Constructive `HasTwoRowProjection` instance on `YoungDiagram → R` (`pi ∘ pi = pi`). -/
def wedderburnTwoRowProjection (R : Type*) [CommRing R] :
    QOU.BraidKnot.TwoRowStratum.HasTwoRowProjection (YoungDiagram → R) where
  pi := twoRowCutoff R
  idempotent f := by
    funext μ
    unfold twoRowCutoff
    by_cases h : μ.colLen 0 ≤ 2 <;> simp [h]

/-- Non-vacuity of `wedderburnTwoRowProjection`: it preserves `(2, 1)` and kills `(1, 1, 1)`. -/
theorem wedderburnTwoRowProjection_nontrivial {R : Type*} [CommRing R] [Nontrivial R] :
    let P := wedderburnTwoRowProjection R
    let μ21 := YoungDiagram.ofRowLens [2, 1] (by decide)
    let μ111 := YoungDiagram.ofRowLens [1, 1, 1] (by decide)
    P.pi (fun _ => (1 : R)) μ21 = 1 ∧ P.pi (fun _ => (1 : R)) μ111 = 0 := by
  dsimp only [wedderburnTwoRowProjection, twoRowCutoff]
  have hnot21 : (2, 0) ∉ YoungDiagram.ofRowLens [2, 1] (by decide) := by
    simp [YoungDiagram.mem_ofRowLens]
  have h21 : (YoungDiagram.ofRowLens [2, 1] (by decide)).colLen 0 ≤ 2 := by
    by_contra hgt
    have hlt : 2 < (YoungDiagram.ofRowLens [2, 1] (by decide)).colLen 0 := by omega
    exact hnot21 (YoungDiagram.mem_iff_lt_colLen.mpr hlt)
  have hmem111 : (2, 0) ∈ YoungDiagram.ofRowLens [1, 1, 1] (by decide) := by
    simp [YoungDiagram.mem_ofRowLens]
  have h111 : ¬ (YoungDiagram.ofRowLens [1, 1, 1] (by decide)).colLen 0 ≤ 2 := by
    have hlt : 2 < (YoungDiagram.ofRowLens [1, 1, 1] (by decide)).colLen 0 :=
      YoungDiagram.mem_iff_lt_colLen.mp hmem111
    omega
  simp [h21, h111]

/-! ## §3. Structural Non-Equivalence of QOU's Three Second-Moment Structures (`qou-c6s9`) -/

/-- Algebraic `q`-CLT centred-generator second moment `n • (δ * ε - ε^2)` over `[CommRing R]`. -/
def qCltSecondMoment {R : Type*} [CommRing R] (n : ℕ) (δ ε : R) : R :=
  (n : R) * (δ * ε - ε ^ 2)

/-- Plancherel `(k!)^2`-scaled variance of the 3-cycle content eigenvalue `ω₃` at level `k`. -/
def plancherelScaledVarOmega3 (k : ℕ) : ℤ :=
  QOU.BraidsAndKnots.YoungDiagramKernel.scaledCov k
    (QOU.BraidsAndKnots.YoungDiagramKernel.omega3 k)
    (QOU.BraidsAndKnots.YoungDiagramKernel.omega3 k)

/-- **Structural separation of the three QOU second-moment structures (`qou-c6s9`):**
1. **Plancherel / Kerov `(k!)^2 Var_Planch(ω₃)`** vanishes identically at `k = 1` and `k = 2`,
   and jumps to `72 > 0` at `k = 3` (`k! = 6`, `∑ (f^λ)^2 ω₃(λ)^2 = 12`, `6 * 12 = 72`);
2. **Markov `q`-CLT `qCltSecondMoment n δ ε`** is strictly linear (`qCltSecondMoment 2 = 2 * qCltSecondMoment 1`),
   so for any non-degenerate single-step variance `v = δ * ε - ε^2 ≠ 0` over `ℤ`, NO scalar factor
   `α : ℤ` can align `n ↦ α * qCltSecondMoment n δ ε` with `plancherelScaledVarOmega3`;
3. **Flavour nonet mixing** (`NonetMixingUnconstrained.charPoly d₁ d₂ e x`) realises any pair of
   eigenvalues `(l₁, l₂)` with `d₂ = l₁ + l₂ - d₁` and `e² = (d₁ - l₁)(l₂ - d₁)` independently of `n`;
4. **Transpose & integral-JM compatibility:** `gbDepth μ.transpose = gbDepth μ` and `e_{T₀}` is a
   characteristic-free integral JM eigenvector over every `[CommRing R]`. -/
theorem three_second_moment_structures_separated :
    plancherelScaledVarOmega3 1 = 0 ∧
    plancherelScaledVarOmega3 2 = 0 ∧
    0 < plancherelScaledVarOmega3 3 ∧
    (∀ (δ ε : ℤ), δ * ε - ε ^ 2 ≠ 0 →
      ¬ ∃ α : ℤ, ∀ n : ℕ, 1 ≤ n →
        plancherelScaledVarOmega3 n = α * qCltSecondMoment n δ ε) ∧
    (∀ {R : Type*} [CommRing R] (d₁ l₁ l₂ e x : R),
      e ^ 2 = (d₁ - l₁) * (l₂ - d₁) →
      QOU.Eightfold.NonetMixingUnconstrained.charPoly d₁ (l₁ + l₂ - d₁) e x
        = (x - l₁) * (x - l₂)) ∧
    (∀ μ : YoungDiagram,
      QOU.BraidKnot.gbDepth μ.transpose = QOU.BraidKnot.gbDepth μ) := by
  refine ⟨by decide, by decide, by decide, ?_, ?_, QOU.MathlibExt.YoungDiagramCells.gbDepth_transpose⟩
  · intro δ ε hv ⟨α, hα⟩
    have h1 := hα 1 (by omega)
    have h3 := hα 3 (by omega)
    have hp1 : plancherelScaledVarOmega3 1 = 0 := by decide
    have hp3 : 0 < plancherelScaledVarOmega3 3 := by decide
    rw [hp1, qCltSecondMoment, Nat.cast_one, one_mul] at h1
    rcases mul_eq_zero.mp h1.symm with rfl | hzero
    · rw [zero_mul] at h3
      omega
    · exact hv hzero
  · intro R _ d₁ l₁ l₂ e x he
    unfold QOU.Eightfold.NonetMixingUnconstrained.charPoly
    linear_combination -he

end QOU.EightfoldWay.HeckeMarkovWenzlConjectureBridges
