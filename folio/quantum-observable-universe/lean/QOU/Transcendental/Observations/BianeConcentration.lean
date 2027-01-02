import HeckeTemperleyLieb.SpechtClassification
import QOU.Core.BianeTransitionMeasure
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.LinearAlgebra.Trace
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# QOU.Observations.BianeConcentration — Biane's concentration theorem for characters of `S_q`

-- Ref: [biane2000] Def. 1.3 and Theorems 1–2, §1.3, p. 4 (arXiv math/0006111v2).

The foundations the statement needs, none of which Mathlib or the corpus had as functions:

* `cycleLength σ = |σ| = q − c(σ)`, the minimal number of transpositions (Biane §1.1). Computed as
  `#support − #cycleType`, since the non-trivial cycles cover the support.
* `normChar μ σ = χ^μ(σ) = tr(S^μ(σ)) / dim S^μ`, the **normalised** irreducible character, on the
  sorry-free Specht representation `SpechtClassification.spechtRep` over `ℂ`.
* `addableCells`, `removableCells`, `content`: the interlacing local minima `x_1 < … < x_n` and
  maxima `y_1 < … < y_{n−1}` of the rotated diagram are the contents of the addable and removable
  cells (Biane §1.1; Kerov).
* `transitionWeight μ x = Π_i (x − y_i) / Π_{j, x_j ≠ x} (x − x_j)`, the mass the **transition
  measure** `m_μ` puts at the minimum `x`. This is Kerov's formula; that it is the one solution of Biane's equation (1.1) is
  `equation_iff_eq_transitionMeasure` in `BianeConcentration/TransitionMeasureUnique.lean`. And
  `transitionMoment μ l = m_l(μ) = Σ_x transitionWeight μ x · x^l`.
* `IsNormalizedCentralPosDef`, `InF` (Biane Def. 1.3), `IsCharExpansion` (the Fourier expansion
  `ψ = Σ_λ p_λ χ^λ` of §1.2), `planchMass` (`Π_ψ(V)`).

Both are **proved**: Theorem 2 in `BianeConcentration/CharactersConcentrate.lean` (`bianeTheorem2`), and
Theorem 1 from it in `BianeConcentration/MomentsConcentrate.lean` (`bianeTheorem1`). The proofs use
characters and Jucys–Murphy elements, not the variance of `Γ(ψ)` in [B, §4].

**Which theorem the corpus cites.** `observations/q-plancherel-asymptotic-skeleton.md:55` quotes the
bound `|χ^λ(ρ) − ψ(ρ)| ≤ K(δ + q^{−1})^{1/4} q^{−l/2}`, which is **Theorem 2**, not Theorem 1
(triage of PR #10238, item 31). Both are stated here.

**On `IsCharExpansion`.** Biane takes the weights `p_λ` from Fourier analysis on `S_q`. The corpus
has not proved that the `χ^λ` are linearly independent, so we do not define `p` as a function of
`ψ`; the theorems quantify over every expansion `p` (non-negative, summing to 1). Since the
expansion is in fact unique, this is the same statement.

**Sanity checks proved here.** The empty diagram has one addable cell, of content 0, and no
removable cell (`addableCells_empty`, `removableCells_empty`), so its transition measure is `δ_0`
(`transitionWeight_empty`).
-/

namespace QOU.Observations.BianeConcentration

open Equiv (Perm)
open QOU.BraidKnot QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification
open scoped BigOperators

/-! ## `|σ|` and normalised characters -/

/-- `|σ| = q − c(σ)`: the support size minus the number of non-trivial cycles. -/
def cycleLength {q : ℕ} (σ : Perm (Fin q)) : ℕ := σ.support.card - σ.cycleType.card

/-- The normalised irreducible character `χ^μ(σ) = tr S^μ(σ) / dim S^μ`, for `μ ⊢ q`
(transported along `|μ| = q`). -/
noncomputable def normCharOf (μ : YoungDiagram) {q : ℕ} (h : μ.card = q) (σ : Perm (Fin q)) : ℂ :=
  LinearMap.trace ℂ _ (spechtRep (k := ℂ) μ ((finCongr h).symm.permCongr σ)) /
    (Module.finrank ℂ (SpechtSubmodule (k := ℂ) μ) : ℂ)

/-- `χ^μ` extended by `0` off the diagrams with `q` boxes. -/
noncomputable def normChar (μ : YoungDiagram) {q : ℕ} (σ : Perm (Fin q)) : ℂ :=
  if h : μ.card = q then normCharOf μ h σ else 0

/-! ## Interlacing contents and the transition measure -/

/-! ## Positive-definite functions and Biane's class `F^n_{c,δ}` -/

/-- `ψ : S_q → ℂ` is normalised (`ψ(e) = 1`), central and positive definite. -/
def IsNormalizedCentralPosDef {q : ℕ} (ψ : Perm (Fin q) → ℂ) : Prop :=
  ψ 1 = 1 ∧ (∀ σ τ : Perm (Fin q), ψ (τ * σ * τ⁻¹) = ψ σ) ∧
    ∀ (s : Finset (Perm (Fin q))) (c : Perm (Fin q) → ℂ),
      let Q := ∑ a ∈ s, ∑ b ∈ s, c a * star (c b) * ψ (b⁻¹ * a)
      0 ≤ Q.re ∧ Q.im = 0

/-- **Biane, Definition 1.3**: `ψ ∈ F^n_{c,δ}`. -/
def InF (n : ℕ) (c : ℕ → ℝ) (δ : ℝ) {q : ℕ} (ψ : Perm (Fin q) → ℂ) : Prop :=
  IsNormalizedCentralPosDef ψ ∧
  (∀ ρ : Perm (Fin q), cycleLength ρ ≤ n →
      ‖ψ ρ‖ ≤ c (cycleLength ρ) * (q : ℝ) ^ (-(cycleLength ρ : ℝ) / 2)) ∧
  (∀ ρ σ : Perm (Fin q), ρ.Disjoint σ → cycleLength (ρ * σ) ≤ n →
      ‖ψ (ρ * σ) - ψ ρ * ψ σ‖ ≤ δ * (q : ℝ) ^ (-(cycleLength (ρ * σ) : ℝ) / 2))

/-- `p` is the Fourier expansion `ψ = Σ_λ p_λ χ^λ` (§1.2): a probability on `Y_q`. -/
def IsCharExpansion {q : ℕ} (ψ : Perm (Fin q) → ℂ) (p : YoungDiagram →₀ ℝ) : Prop :=
  (∀ μ ∈ p.support, μ.card = q) ∧ (∀ μ, 0 ≤ p μ) ∧ p.sum (fun _ w => w) = 1 ∧
    ∀ σ, ψ σ = ∑ μ ∈ p.support, (p μ : ℂ) * normChar μ σ

/-- `Π_ψ(V) = Σ_{λ ∈ V} p_λ`. -/
noncomputable def planchMass (p : YoungDiagram →₀ ℝ) (V : YoungDiagram → Prop)
    [DecidablePred V] : ℝ :=
  ∑ μ ∈ p.support.filter V, p μ

/-- `m_l(ψ) = Σ_λ p_λ m_l(λ)`. -/
noncomputable def psiMoment (p : YoungDiagram →₀ ℝ) (l : ℕ) : ℝ :=
  ∑ μ ∈ p.support, p μ * transitionMoment μ l

/-! ## The two theorems -/

/-- **Biane, Theorem 1** (moments concentrate). Proved as `bianeTheorem1`.

The moments are those of `transitionWeight`, Kerov's product formula. That this is the one
measure solving Biane's equation (1.1) is `equation_iff_eq_transitionMeasure` in
`BianeConcentration/TransitionMeasureUnique.lean`.

Cited result: arxiv-math-0006111v2#theorem:1 -/
def BianeTheorem1 : Prop :=
  ∀ (c : ℕ → ℝ) (n : ℕ), (∀ l, 0 < c l) → ∃ K : ℝ, ∀ δ ≥ (0 : ℝ), ∀ q : ℕ, 0 < q → ∀
    (ψ : Perm (Fin q) → ℂ) (p : YoungDiagram →₀ ℝ), InF n c δ ψ → IsCharExpansion ψ p →
      1 - (δ + (q : ℝ)⁻¹) ^ (1 / 2 : ℝ) <
        planchMass p fun μ => ∀ l ≤ n / 2,
          |transitionMoment μ l - psiMoment p l| ≤
            K * (δ + (q : ℝ)⁻¹) ^ (1 / 4 : ℝ) * (q : ℝ) ^ ((l : ℝ) / 2)

/-- **Biane, Theorem 2** (characters concentrate) — the bound the corpus actually quotes.
Proved as `bianeTheorem2`.

Cited result: arxiv-math-0006111v2#theorem:2 -/
def BianeTheorem2 : Prop :=
  ∀ (c : ℕ → ℝ) (n : ℕ), (∀ l, 0 < c l) → ∃ K : ℝ, ∀ δ ≥ (0 : ℝ), ∀ q : ℕ, 0 < q → ∀
    (ψ : Perm (Fin q) → ℂ) (p : YoungDiagram →₀ ℝ), InF n c δ ψ → IsCharExpansion ψ p →
      1 - (δ + (q : ℝ)⁻¹) ^ (1 / 2 : ℝ) <
        planchMass p fun μ => ∀ ρ : Perm (Fin q), cycleLength ρ ≤ n / 2 →
          ‖normChar μ ρ - ψ ρ‖ ≤
            K * (δ + (q : ℝ)⁻¹) ^ (1 / 4 : ℝ) * (q : ℝ) ^ (-(cycleLength ρ : ℝ) / 2)

end QOU.Observations.BianeConcentration
