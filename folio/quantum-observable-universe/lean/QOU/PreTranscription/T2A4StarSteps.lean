import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# The ten steps of `A₄*` in a `ℤ⁴` basis

`p₁, …, p₄` are the standard basis vectors of `ℤ⁴` and `p₀ = −(p₁ + p₂ + p₃ + p₄)`. The steps are `±pᵢ`,
each with weight `1`. `a4_green_hypotheses` is the list of hypotheses of
`LatticeGreen.existsUnique_green` for these steps.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2A4StarSteps

open Finset

/-- `p₀ = −(1,1,1,1)`, and `p₁, …, p₄` the standard basis. -/
def p : Fin 5 → Fin 4 → ℤ :=
  ![![-1, -1, -1, -1], ![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]

/-- The ten steps `±pᵢ`. -/
def steps : Finset (Fin 4 → ℤ) := univ.image p ∪ univ.image fun i => -p i

/-- `5 · v` in the coordinates of `ℤ⁵`: the lattice vector `∑ v_{i} p_{i+1}` with
`5 pᵢ = 5 eᵢ − 𝟙`. -/
def emb (v : Fin 4 → ℤ) : Fin 5 → ℤ :=
  let s := v 0 + v 1 + v 2 + v 3
  ![-s, 5 * v 0 - s, 5 * v 1 - s, 5 * v 2 - s, 5 * v 3 - s]

/-- **The coordinates are faithful.** `emb` is additive and injective, its values have coordinate
sum `0`, and it sends `pᵢ` to `5 eᵢ − 𝟙`. -/
theorem emb_spec :
    (∀ v w, emb (v + w) = emb v + emb w) ∧ Function.Injective emb ∧
      (∀ v, ∑ i, emb v i = 0) ∧ ∀ i l, emb (p i) l = (if l = i then 5 else 0) - 1 := by
  refine ⟨fun v w => ?_, fun v w h => ?_, fun v => ?_, by decide⟩
  · funext i
    fin_cases i
    · change -((v 0 + w 0) + (v 1 + w 1) + (v 2 + w 2) + (v 3 + w 3))
        = -(v 0 + v 1 + v 2 + v 3) + -(w 0 + w 1 + w 2 + w 3); ring
    · change 5 * (v 0 + w 0) - ((v 0 + w 0) + (v 1 + w 1) + (v 2 + w 2) + (v 3 + w 3))
        = 5 * v 0 - (v 0 + v 1 + v 2 + v 3) + (5 * w 0 - (w 0 + w 1 + w 2 + w 3)); ring
    · change 5 * (v 1 + w 1) - ((v 0 + w 0) + (v 1 + w 1) + (v 2 + w 2) + (v 3 + w 3))
        = 5 * v 1 - (v 0 + v 1 + v 2 + v 3) + (5 * w 1 - (w 0 + w 1 + w 2 + w 3)); ring
    · change 5 * (v 2 + w 2) - ((v 0 + w 0) + (v 1 + w 1) + (v 2 + w 2) + (v 3 + w 3))
        = 5 * v 2 - (v 0 + v 1 + v 2 + v 3) + (5 * w 2 - (w 0 + w 1 + w 2 + w 3)); ring
    · change 5 * (v 3 + w 3) - ((v 0 + w 0) + (v 1 + w 1) + (v 2 + w 2) + (v 3 + w 3))
        = 5 * v 3 - (v 0 + v 1 + v 2 + v 3) + (5 * w 3 - (w 0 + w 1 + w 2 + w 3)); ring
  · have h0 : -(v 0 + v 1 + v 2 + v 3) = -(w 0 + w 1 + w 2 + w 3) := congrFun h 0
    have h1 : 5 * v 0 - (v 0 + v 1 + v 2 + v 3) = 5 * w 0 - (w 0 + w 1 + w 2 + w 3) := congrFun h 1
    have h2 : 5 * v 1 - (v 0 + v 1 + v 2 + v 3) = 5 * w 1 - (w 0 + w 1 + w 2 + w 3) := congrFun h 2
    have h3 : 5 * v 2 - (v 0 + v 1 + v 2 + v 3) = 5 * w 2 - (w 0 + w 1 + w 2 + w 3) := congrFun h 3
    have h4 : 5 * v 3 - (v 0 + v 1 + v 2 + v 3) = 5 * w 3 - (w 0 + w 1 + w 2 + w 3) := congrFun h 4
    funext i
    fin_cases i
    · change v 0 = w 0; omega
    · change v 1 = w 1; omega
    · change v 2 = w 2; omega
    · change v 3 = w 3; omega
  · rw [Fin.sum_univ_five]
    change -(v 0 + v 1 + v 2 + v 3) + (5 * v 0 - (v 0 + v 1 + v 2 + v 3))
      + (5 * v 1 - (v 0 + v 1 + v 2 + v 3)) + (5 * v 2 - (v 0 + v 1 + v 2 + v 3))
      + (5 * v 3 - (v 0 + v 1 + v 2 + v 3)) = 0
    ring

/-- **The hypotheses of the lattice Green function theorem hold** for the ten steps of weight `1`:
dimension at least three, nonnegative weights, four linearly independent steps of positive weight,
and symmetry. -/
theorem a4_green_hypotheses :
    3 ≤ Fintype.card (Fin 4) ∧
      (∀ e ∈ steps, (0 : ℤ) ≤ (fun _ => 1 : (Fin 4 → ℤ) → ℤ) e) ∧
      LinearIndependent ℤ (fun i : Fin 4 => p i.succ) ∧
      (∀ i : Fin 4, p i.succ ∈ steps) ∧
      ∀ e ∈ steps, -e ∈ steps := by
  refine ⟨by simp, fun _ _ => by simp, ?_, by decide, by decide⟩
  rw [Fintype.linearIndependent_iff]
  intro g hg i
  rw [Fin.sum_univ_four] at hg
  have h : ∀ j : Fin 4, g 0 * p 1 j + g 1 * p 2 j + g 2 * p 3 j + g 3 * p 4 j = 0 :=
    fun j => congrFun hg j
  have h0 : g 0 * 1 + g 1 * 0 + g 2 * 0 + g 3 * 0 = 0 := h 0
  have h1 : g 0 * 0 + g 1 * 1 + g 2 * 0 + g 3 * 0 = 0 := h 1
  have h2 : g 0 * 0 + g 1 * 0 + g 2 * 1 + g 3 * 0 = 0 := h 2
  have h3 : g 0 * 0 + g 1 * 0 + g 2 * 0 + g 3 * 1 = 0 := h 3
  fin_cases i
  · change g 0 = 0; omega
  · change g 1 = 0; omega
  · change g 2 = 0; omega
  · change g 3 = 0; omega

/-- **Ten steps, an odd cycle, and the quadratic form.** The steps are ten; `∑ pᵢ = 0`, so the graph
has a cycle of length five and no two-colouring; the second moment is `2 (δ_{ab} + 1)`, and
`5 δ_{ab} − 1` is `5` times the inverse of `δ_{ab} + 1`. -/
theorem steps_moments :
    steps.card = 10 ∧ ∑ i, p i = 0 ∧
      (∀ a b : Fin 4, ∑ e ∈ steps, e a * e b = 2 * ((if a = b then 1 else 0) + 1)) ∧
      ∀ a b : Fin 4, ∑ c : Fin 4, ((if a = c then 1 else 0) + 1 : ℤ)
        * (5 * (if c = b then 1 else 0) - 1) = 5 * if a = b then 1 else 0 := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- **The leading Green function is a function of the length on `W₄`.** The inverse quadratic form
`5 ∑ vᵢ² − (∑ vᵢ)²` is the squared length of the lattice vector: `5 (5 |v|² − (∑ v)²) = |emb v|²`. -/
theorem inverse_form_eq_length (v : Fin 4 → ℤ) :
    5 * (5 * ∑ i, v i ^ 2 - (∑ i, v i) ^ 2) = ∑ i, emb v i ^ 2 := by
  rw [Fin.sum_univ_five, Fin.sum_univ_four, Fin.sum_univ_four]
  change _ = (-(v 0 + v 1 + v 2 + v 3)) ^ 2 + (5 * v 0 - (v 0 + v 1 + v 2 + v 3)) ^ 2
    + (5 * v 1 - (v 0 + v 1 + v 2 + v 3)) ^ 2 + (5 * v 2 - (v 0 + v 1 + v 2 + v 3)) ^ 2
    + (5 * v 3 - (v 0 + v 1 + v 2 + v 3)) ^ 2
  ring

end QOU.PreTranscription.T2A4StarSteps

