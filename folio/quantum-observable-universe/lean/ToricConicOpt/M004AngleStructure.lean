import MathlibContrib.ConicOptimization.M004AngleStructure
import Mathlib.Data.Set.Function
import Mathlib.Data.Fintype.Basic
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# `ToricConicOpt.M004AngleStructure` (import shim)

This module moved to `MathlibContrib.ConicOptimization.M004AngleStructure` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import ToricConicOpt.M004AngleStructure` lines keep working.
-/

set_option autoImplicit false
namespace QOU.Knot.M004AngleStructure
/-- The first coordinate permutation, on `(α₁, β₁, γ₁, α₂, β₂, γ₂)` over any commutative ring. -/
def sig {R : Type*} (x : Fin 6 → R) : Fin 6 → R := ![x 2, x 1, x 0, x 3, x 5, x 4]
/-- The second coordinate permutation. -/
def tau {R : Type*} (x : Fin 6 → R) : Fin 6 → R := ![x 4, x 3, x 5, x 1, x 0, x 2]

/-- The two tetrahedron equations and the two edge equations. -/
def angleSet (R : Type*) [CommRing R] : Set (Fin 6 → R) :=
  {x | x 0 + x 1 + x 2 = 1 ∧ x 3 + x 4 + x 5 = 1 ∧ 2 * x 0 + x 1 + x 3 + 2 * x 5 = 2 ∧
    x 1 + 2 * x 2 + x 3 + 2 * x 4 = 2}

/-- The point with `α₁ = a`, `β₁ = b`, `γ₂ = c`. -/
def anglePoint {R : Type*} [CommRing R] (p : R × R × R) : Fin 6 → R :=
  ![p.1, p.2.1, 1 - p.1 - p.2.1, 2 - 2 * p.1 - p.2.1 - 2 * p.2.2,
    2 * p.1 + p.2.1 + p.2.2 - 1, p.2.2]

/-- The two permutations are different commuting involutions, neither the identity; the edge equations
add up to twice the sum of the tetrahedron equations; and `α₁, β₁, γ₂` are free coordinates on the
affine set, which therefore has dimension `3`. -/
theorem symmetry_group_and_dimension (R : Type*) [CommRing R] :
    (∀ x : Fin 6 → R, sig (sig x) = x ∧ tau (tau x) = x ∧ sig (tau x) = tau (sig x)) ∧
    ((1 : R) ≠ 0 → (sig : (Fin 6 → R) → _) ≠ id ∧ (tau : (Fin 6 → R) → _) ≠ id ∧
      (sig : (Fin 6 → R) → _) ≠ tau) ∧
    (∀ x : Fin 6 → R, (2 * x 0 + x 1 + x 3 + 2 * x 5) + (x 1 + 2 * x 2 + x 3 + 2 * x 4) =
      2 * ((x 0 + x 1 + x 2) + (x 3 + x 4 + x 5))) ∧
    Set.BijOn anglePoint (Set.univ : Set (R × R × R)) (angleSet R) := by
  refine ⟨fun x => ⟨?_, ?_, ?_⟩, fun h => ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩, fun x => by ring,
    fun p _ => ?_, fun p _ r _ e => ?_, fun x hx => ⟨(x 0, x 1, x 5), trivial, ?_⟩⟩
  · funext i; fin_cases i <;> rfl
  · funext i; fin_cases i <;> rfl
  · funext i; fin_cases i <;> rfl
  · exact h (congrFun (congrFun e ![1, 0, 0, 0, 0, 0]) 2)
  · exact h (congrFun (congrFun e ![1, 0, 0, 0, 0, 0]) 4)
  · exact h (congrFun (congrFun e ![1, 0, 0, 0, 0, 0]) 2)
  · refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [anglePoint] <;> ring
  · exact Prod.ext (congrFun e 0) (Prod.ext (congrFun e 1) (congrFun e 5))
  · obtain ⟨h1, h2, h3, -⟩ := hx
    funext i
    fin_cases i <;> simp [anglePoint]
    · linear_combination -h1
    · linear_combination -h3
    · linear_combination h3 - h2

/-- **Every item of the page.** (1) The two coordinate permutations preserve the affine set and
positivity. (2) A point of the affine set is fixed by both exactly when it is
`(t, 1 − 2t, t, 1 − 2t, t, t)` with `t = α₁`; each such point lies in the affine set, and it is
positive exactly for `0 < t < 1/2`. (3) `min t (1 − 2t)` has the unique maximum `1/3` at
`t = 1/3`. The regular point lies in the affine set, is positive and is fixed. Among the fixed
points of the affine set it is the only one whose smallest angle is largest. The two permutations are
different commuting involutions, neither the identity, so they generate a group of order `4`; the edge
equations add up to twice the sum of the tetrahedron equations; and the affine set is parametrised
bijectively by three free coordinates, over every commutative ring. -/
theorem symmetric_optimum_every_item :
    (∀ α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ, GA α₁ β₁ γ₁ α₂ β₂ γ₂ →
      GA γ₁ β₁ α₁ α₂ γ₂ β₂ ∧ GA β₂ α₂ γ₂ β₁ α₁ γ₁) ∧
    (∀ α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ, Positive α₁ β₁ γ₁ α₂ β₂ γ₂ →
      Positive γ₁ β₁ α₁ α₂ γ₂ β₂ ∧ Positive β₂ α₂ γ₂ β₁ α₁ γ₁) ∧
    (∀ α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ, GA α₁ β₁ γ₁ α₂ β₂ γ₂ →
      (((γ₁, β₁, α₁, α₂, γ₂, β₂) = (α₁, β₁, γ₁, α₂, β₂, γ₂) ∧
          (β₂, α₂, γ₂, β₁, α₁, γ₁) = (α₁, β₁, γ₁, α₂, β₂, γ₂)) ↔
        (α₁, β₁, γ₁, α₂, β₂, γ₂) = (α₁, 1 - 2 * α₁, α₁, 1 - 2 * α₁, α₁, α₁))) ∧
    (∀ t : ℝ, GA t (1 - 2 * t) t (1 - 2 * t) t t ∧
      (Positive t (1 - 2 * t) t (1 - 2 * t) t t ↔ 0 < t ∧ t < 1 / 2)) ∧
    (min (1 / 3 : ℝ) (1 - 2 * (1 / 3)) = 1 / 3 ∧
      (∀ t : ℝ, min t (1 - 2 * t) ≤ min (1 / 3 : ℝ) (1 - 2 * (1 / 3))) ∧
      ∀ t : ℝ, t ≠ 1 / 3 → min t (1 - 2 * t) < min (1 / 3 : ℝ) (1 - 2 * (1 / 3))) ∧
    (GA (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3) ∧
      Positive (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3) ∧
      Fixed (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3)) ∧
    (∀ α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ, GA α₁ β₁ γ₁ α₂ β₂ γ₂ → Fixed α₁ β₁ γ₁ α₂ β₂ γ₂ →
      (α₁, β₁, γ₁, α₂, β₂, γ₂) ≠ (1 / 3, 1 / 3, 1 / 3, 1 / 3, 1 / 3, 1 / 3) →
      min α₁ (min β₁ (min γ₁ (min α₂ (min β₂ γ₂)))) < 1 / 3) ∧
    (∀ x : Fin 6 → ℝ, x ∈ angleSet ℝ ↔ GA (x 0) (x 1) (x 2) (x 3) (x 4) (x 5)) ∧
    ∀ (R : Type*) [CommRing R],
      (∀ x : Fin 6 → R, sig (sig x) = x ∧ tau (tau x) = x ∧ sig (tau x) = tau (sig x)) ∧
      ((1 : R) ≠ 0 → (sig : (Fin 6 → R) → _) ≠ id ∧ (tau : (Fin 6 → R) → _) ≠ id ∧
        (sig : (Fin 6 → R) → _) ≠ tau) ∧
      (∀ x : Fin 6 → R, (2 * x 0 + x 1 + x 3 + 2 * x 5) + (x 1 + 2 * x 2 + x 3 + 2 * x 4) =
        2 * ((x 0 + x 1 + x 2) + (x 3 + x 4 + x 5))) ∧
      Set.BijOn anglePoint (Set.univ : Set (R × R × R)) (angleSet R) := by
  refine ⟨fun _ _ _ _ _ _ h => ⟨h.sigma, h.tau⟩, fun _ _ _ _ _ _ h => ⟨h.sigma, h.tau⟩, ?_,
    fun t => ⟨GA_on_line t, fixed_positive_iff⟩,
    ⟨minAngleOnLine_regular, regular_maximises_on_fixed_locus,
      fun _ ht => regular_unique_on_fixed_locus ht⟩,
    ⟨GA_regular, Positive_regular, Fixed_regular⟩, ?_,
    fun x => ⟨fun h => ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩, fun h => ⟨h.tet₁, h.tet₂, h.edge₁, h.edge₂⟩⟩,
    fun R _ => symmetry_group_and_dimension R⟩
  · intro α₁ β₁ γ₁ α₂ β₂ γ₂ h
    have k := fixed_iff_line h
    simp only [Fixed] at k
    simp only [Prod.mk.injEq, true_and]
    constructor
    · rintro ⟨⟨h1, -, h2, -⟩, h3, h4, h5, -⟩
      exact k.1 ⟨⟨h1, h2⟩, h3, h4, h5⟩
    · intro e
      obtain ⟨⟨h1, h2⟩, h3, h4, h5⟩ := k.2 e
      exact ⟨⟨h1, h1.symm, h2, h2.symm⟩, h3, h4, h5, h4.symm, h3.symm, h5.symm⟩
  · intro α₁ β₁ γ₁ α₂ β₂ γ₂ h hf hne
    obtain ⟨h1, h2, h3, h4, h5⟩ := (fixed_iff_line h).1 hf
    have ht : α₁ ≠ 1 / 3 := by
      intro e
      refine hne ?_
      rw [h1, h2, h3, h4, h5, e]
      norm_num
    have := minAngleOnLine_lt_of_ne ht
    rw [h1]
    exact (min_le_min_left _ (min_le_left _ _)).trans_lt this

end QOU.Knot.M004AngleStructure

