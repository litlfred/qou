import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Module.Rat
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

/-!
# Potentials for a pair of involutions

Let `r₂` and `r₃` be involutions, and `f` a function with `f (r₂ x) = -f x` whose sums over the cycles of `r₃ r₂` vanish. Then `f` is the change under `r₂` of a
function that `r₃` preserves. If a third involution commutes with both and changes the sign of `f`, it also changes the sign of that function.
-/

set_option autoImplicit false

namespace MathlibExt.DihedralPotential

open Finset Function

variable {X M : Type*} [AddCommGroup M] [Module ℚ M]

/-- A function whose sums over the cycles of a map vanish is a difference. -/
theorem exists_sub {ρ : X → X} (hp : ∀ x, 0 < minimalPeriod ρ x) {f : X → M} (hf : ∀ x, ∑ j ∈ range (minimalPeriod ρ x), f (ρ^[j] x) = 0) :
    ∃ u : X → M, ∀ x, u (ρ x) = u x + f x := by
  refine ⟨fun x => (-(minimalPeriod ρ x : ℚ)⁻¹) • ∑ k ∈ range (minimalPeriod ρ x), ∑ j ∈ range k, f (ρ^[j] x), fun x => ?_⟩
  have hm : minimalPeriod ρ (ρ x) = minimalPeriod ρ x := minimalPeriod_apply (minimalPeriod_pos_iff_mem_periodicPts.1 (hp x))
  have h0 : (minimalPeriod ρ x : ℚ) ≠ 0 := by exact_mod_cast (hp x).ne'
  have h1 : ∀ k, ∑ j ∈ range k, f (ρ^[j] (ρ x)) = ∑ j ∈ range k, f (ρ^[j] x) + f (ρ^[k] x) - f x := fun k => by
    have := sum_range_succ' (fun j => f (ρ^[j] x)) k
    rw [sum_range_succ] at this
    simp only [← iterate_succ_apply]
    rw [this]
    simp
  dsimp only
  rw [hm]
  simp only [h1, sum_sub_distrib, sum_add_distrib, hf, sum_const, card_range]
  rw [add_zero, smul_sub, neg_smul _ (minimalPeriod ρ x • f x), ← Nat.cast_smul_eq_nsmul ℚ, smul_smul, inv_mul_cancel₀ h0, one_smul, sub_neg_eq_add]

/-- **A potential for two involutions**, and a third one that commutes with them. -/
theorem exists_potential {r₀ r₂ r₃ : X → X} (i0 : Involutive r₀) (i2 : Involutive r₂) (i3 : Involutive r₃) (c2 : ∀ x, r₀ (r₂ x) = r₂ (r₀ x))
    (c3 : ∀ x, r₀ (r₃ x) = r₃ (r₀ x)) {f : X → M} (f2 : ∀ x, f (r₂ x) = -f x) (f0 : ∀ x, f (r₀ x) = -f x)
    (hp : ∀ x, 0 < minimalPeriod (r₃ ∘ r₂) x) (hf : ∀ x, ∑ j ∈ range (minimalPeriod (r₃ ∘ r₂) x), f ((r₃ ∘ r₂)^[j] x) = 0) :
    ∃ u : X → M, (∀ x, u (r₃ x) = u x) ∧ (∀ x, u (r₂ x) = u x + f x) ∧ ∀ x, u (r₀ x) = -u x := by
  obtain ⟨u, hu⟩ := exists_sub hp hf
  simp only [comp_apply] at hu
  have h2 : ∀ x, u (r₂ x) = u (r₃ x) + f x := fun x => by
    have := hu (r₂ (r₃ x))
    rw [i2, i3, f2] at this
    have h3 := hu (r₂ x)
    rw [i2, f2] at h3
    rw [h3]
    abel
  let w : X → M := fun x => u x + u (r₃ x)
  have w3 : ∀ x, w (r₃ x) = w x := fun x => by simp only [w, i3 x]; exact add_comm _ _
  have w2 : ∀ x, w (r₂ x) = w x + (2 : ℚ) • f x := fun x => by
    simp only [w]
    rw [hu, h2]
    module
  refine ⟨fun x => (1 / 4 : ℚ) • (w x - w (r₀ x)), fun x => ?_, fun x => ?_, fun x => ?_⟩
  · dsimp only
    rw [c3, w3, w3]
  · dsimp only
    rw [c2, w2, w2, f0]
    module
  · dsimp only
    rw [i0]
    module

end MathlibExt.DihedralPotential
