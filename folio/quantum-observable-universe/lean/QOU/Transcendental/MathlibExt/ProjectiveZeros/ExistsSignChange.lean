/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.ProjectiveZeros.Points
import Mathlib.Topology.Algebra.Ring.Basic

set_option autoImplicit false

/-!
# Zeros of polynomials: `exists_sign_change`


Archimedean step: T3 `exists_sign_change`
-/

open MvPolynomial

namespace ProjectiveZeros

/-- A change of signs of the coordinates that keeps the equations is a continuous map of the zeros. -/
theorem exists_sign_change {n : ℕ} {I : Set (MvPolynomial (Fin n) ℂ)} {ε : Fin n → ℂ} (hε : ∀ i, ε i = 1 ∨ ε i = -1)
    (hI : ∀ v, (∀ p ∈ I, eval v p = 0) → ∀ p ∈ I, eval (fun i => ε i * v i) p = 0) :
    ∃ σ : zeros I → zeros I, Continuous σ ∧ ∀ x v, v ≠ 0 → x.1 = proj v → (σ x).1 = proj fun i => ε i * v i := by
  have hst : ∀ i, star (ε i) = ε i := fun i => by rcases hε i with h | h <;> simp [h]
  have hsq : ∀ i, ε i * ε i = 1 := fun i => by rcases hε i with h | h <;> simp [h]
  have hp : ∀ v, (proj fun i => ε i * v i) = fun a b => ε a * ε b * proj v a b := fun v => by
    have h1 : sq (fun i => ε i * v i) = sq v := Finset.sum_congr rfl fun i _ => by
      rw [star_mul', hst]; linear_combination v i * star (v i) * hsq i
    funext a b
    rw [proj, proj, h1, star_mul', hst]; ring
  have hz : ∀ x : zeros I, (fun a b => ε a * ε b * x.1 a b) ∈ zeros I := by
    rintro ⟨_, v, h0, hz, rfl⟩
    refine ⟨fun i => ε i * v i, fun h => h0 (funext fun i => ?_), hI v hz, (hp v).symm⟩
    have := congrFun h i
    change ε i * v i = 0 at this
    change v i = 0
    linear_combination ε i * this - v i * hsq i
  refine ⟨fun x => ⟨_, hz x⟩, ?_, fun x v _ hx => ?_⟩
  · refine Continuous.subtype_mk (continuous_pi fun a => continuous_pi fun b => continuous_const.mul ?_) _
    exact (continuous_apply b).comp ((continuous_apply a).comp continuous_subtype_val)
  · change (fun a b => ε a * ε b * x.1 a b) = _
    rw [hp, hx]

end ProjectiveZeros
