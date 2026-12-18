import Mathlib.Tactic
import HeckeTemperleyLieb.OcneanuWeight

/-!
# The two-channel strand trace: weak `z₂` times colour `z₃`

A quark strand carries colour `W` (rank three, N34) and the weak doublet `V` (rank two, N46),
so its object is `W ⊗ V` and one strand per constituent (N26) gives `3A` strands for `A` nucleons.
Each factor has its own forced Markov parameter, the Wenzl level of its fibre rank:
`z_N = q^{2N-1}(q²-1)/(q^{2N}-1)`, the unique `z` at which the first cell of row `N+1` has zero
Ocneanu numerator (`cellFactor_row_eq`, `cellFactor_row_eq_zero_iff`). `N = 2` is convention D,
`z₂ = q³/(q²+1)`; `N = 3` is `z₃ = q⁵/(q⁴+q²+1)`.

The audit `docs/audits/2026-12-12-colour-vs-convention-d-tension.md` (PR 13837) found that the
clash between N34 and convention D is the unstated premise that one Markov trace serves both
channels. This file states the two-channel alternative and proves what it gives, ring-first:

* `ProductMarkov`: on any tower of monoids with an inclusion and a new generator, the product of a
  Markov functional with parameter `z₁` and one with parameter `z₂` is Markov with parameter
  `z₁ z₂`, normalised, and tracial when both are (`markov_mul`, `norm_mul`, `cyclic_mul`).
  It is applied to the diagonal braid `σ_i ↦ σ_i^V ⊗ σ_i^W` by pulling both traces back to the
  braid monoid, which needs no Hecke relation for the diagonal crossing.
* `blockWeight_mul`: block weights factorise, `Σ_λ Σ_μ (y_λ y'_μ) χ_λ χ'_μ`.
* `product_weight_eq_zero_of_three_rows`: over any commutative ring with `q²+1` a unit, the product
  weight vanishes on every weak shape with three or more rows, so the weak truncation of convention D is kept on the two-channel strand.

Nothing here is wired into production. The colour-singlet positivity at `z₃` is the probe output
of PR 13837 (scope (a)), not a theorem here.
-/

namespace QOU.MassTheory.TwoChannelStrandTrace

open Finset

/-! ## The forced parameter of a rank-`N` fibre -/

/-- The Ocneanu numerator factor of the cell `(N, 0)` (row `N+1`, column one). -/
def cellFactor {R : Type*} [CommRing R] (q z : R) (N : ℕ) : R :=
  q ^ (2 * N) * (q ^ 2 - 1 - q * z) + q ^ (2 * 0 + 1) * z

/-- Ring identity: the factor is `q^{2N}(q²-1) - z·q·(q^{2N}-1)`. -/
theorem cellFactor_row_eq {R : Type*} [CommRing R] (q z : R) (N : ℕ) :
    cellFactor q z N = q ^ (2 * N) * (q ^ 2 - 1) - z * q * (q ^ (2 * N) - 1) := by
  unfold cellFactor; ring

/-- The first cell of row `N+1` has zero numerator exactly at the level-`N` parameter, in the
division-free form `z·q·(q^{2N}-1) = q^{2N}(q²-1)`. -/
theorem cellFactor_row_eq_zero_iff {R : Type*} [CommRing R] (q z : R) (N : ℕ) :
    cellFactor q z N = 0 ↔ z * q * (q ^ (2 * N) - 1) = q ^ (2 * N) * (q ^ 2 - 1) := by
  rw [cellFactor_row_eq, sub_eq_zero, eq_comm]

/-- Level three (colour): with `d₃ (q⁴+q²+1) = 1`, the parameter `z₃ = q⁵ d₃` kills row four. -/
theorem cellFactor_colour {R : Type*} [CommRing R] (q d3 : R) (hd : d3 * (q ^ 4 + q ^ 2 + 1) = 1) :
    cellFactor q (q ^ 5 * d3) 3 = 0 := by
  rw [cellFactor_row_eq_zero_iff]
  linear_combination (q ^ 6 * (q ^ 2 - 1)) * hd

/-- Level two (weak, convention D): with `d₂ (q²+1) = 1`, `z₂ = q³ d₂` kills row three. -/
theorem cellFactor_weak {R : Type*} [CommRing R] (q d2 : R) (hd : d2 * (q ^ 2 + 1) = 1) :
    cellFactor q (q ^ 3 * d2) 2 = 0 := by
  rw [cellFactor_row_eq_zero_iff]
  linear_combination (q ^ 4 * (q ^ 2 - 1)) * hd

/-! ## Product of Markov functionals -/

/-- A Markov functional on a tower of monoids `M n` with inclusions `ι n` and new generators
`σ n ∈ M (n+1)`: normalised, tracial, and `t (n+1) (ι x * σ) = z * t n x`. -/
structure ProductMarkov {R : Type*} [CommRing R] (M : ℕ → Type*) [∀ n, Monoid (M n)]
    (ι : ∀ n, M n → M (n + 1)) (σ : ∀ n, M (n + 1)) (z : R) (t : ∀ n, M n → R) : Prop where
  norm : ∀ n, t n 1 = 1
  cyclic : ∀ n (x y : M n), t n (x * y) = t n (y * x)
  markov : ∀ n (x : M n), t (n + 1) (ι n x * σ n) = z * t n x

variable {R : Type*} [CommRing R] {M : ℕ → Type*} [∀ n, Monoid (M n)]
  {ι : ∀ n, M n → M (n + 1)} {σ : ∀ n, M (n + 1)}

/-- **The product of Markov functionals with parameters `z₁`, `z₂` is Markov with `z₁ z₂`.** -/
theorem ProductMarkov.mul {z₁ z₂ : R} {t₁ t₂ : ∀ n, M n → R}
    (h₁ : ProductMarkov M ι σ z₁ t₁) (h₂ : ProductMarkov M ι σ z₂ t₂) :
    ProductMarkov M ι σ (z₁ * z₂) (fun n x => t₁ n x * t₂ n x) where
  norm n := by simp [h₁.norm n, h₂.norm n]
  cyclic n x y := by rw [h₁.cyclic, h₂.cyclic]
  markov n x := by rw [h₁.markov, h₂.markov]; ring

/-- Pull-back along compatible monoid maps keeps the Markov property: this is how the weak and the
colour trace, each defined on its own tower, are both read on the braid monoid of the diagonal
strand `W ⊗ V`. -/
theorem ProductMarkov.comap {N : ℕ → Type*} [∀ n, Monoid (N n)]
    {ι' : ∀ n, N n → N (n + 1)} {σ' : ∀ n, N (n + 1)} (ρ : ∀ n, N n →* M n)
    (hι : ∀ n x, ρ (n + 1) (ι' n x) = ι n (ρ n x)) (hσ : ∀ n, ρ (n + 1) (σ' n) = σ n)
    {z : R} {t : ∀ n, M n → R} (h : ProductMarkov M ι σ z t) :
    ProductMarkov N ι' σ' z (fun n x => t n (ρ n x)) where
  norm n := by simp [h.norm n]
  cyclic n x y := by simp only [map_mul]; exact h.cyclic n _ _
  markov n x := by simp only [map_mul, hι, hσ]; exact h.markov n _

/-! ## Block weights factorise -/

/-- Writing each trace as a weighted sum of characters, the product trace has weight `y_λ y'_μ` on
the pair `(λ, μ)`. -/
theorem blockWeight_mul {ι₁ ι₂ : Type*} (s₁ : Finset ι₁) (s₂ : Finset ι₂)
    (y : ι₁ → R) (χ : ι₁ → R) (y' : ι₂ → R) (χ' : ι₂ → R) :
    (∑ a ∈ s₁, y a * χ a) * (∑ b ∈ s₂, y' b * χ' b)
      = ∑ a ∈ s₁, ∑ b ∈ s₂, (y a * y' b) * (χ a * χ' b) := by
  rw [sum_mul_sum]
  refine sum_congr rfl (fun a _ => sum_congr rfl (fun b _ => by ring))

/-- **The weak truncation survives on the two-channel strand.** At convention D, `z₂ = q³ d₂` with
`d₂ (q²+1) = 1`, the product weight of a weak shape with three or more rows is zero, whatever the
colour shape. Ring-first: the third row contains the cell `(2,0)`, whose numerator factor is
`cellFactor q z₂ 2 = 0` (`cellFactor_weak`). -/
theorem product_weight_eq_zero_of_three_rows (q d2 zc : R) (hd : d2 * (q ^ 2 + 1) = 1)
    (lam mu : YoungDiagram) (h : 0 < lam.rowLen 2) :
    QOU.SchurWeyl.ocneanuWeight q (q ^ 3 * d2) lam
      * QOU.SchurWeyl.ocneanuWeight q zc mu = 0 := by
  have hmem : (2, 0) ∈ lam.cells := by
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen]
    exact h
  have hzero : ∏ c ∈ lam.cells,
      (q ^ (2 * c.1) * (q ^ 2 - 1 - q * (q ^ 3 * d2)) + q ^ (2 * c.2 + 1) * (q ^ 3 * d2)) = 0 :=
    prod_eq_zero hmem (by simpa [cellFactor] using cellFactor_weak q d2 hd)
  rw [QOU.SchurWeyl.ocneanuWeight, hzero, zero_mul, zero_mul]

end QOU.MassTheory.TwoChannelStrandTrace
