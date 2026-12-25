import QOU.Core.HyperbolicVolume.TruncatedChain
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSymmetry

/-!
# The truncated tetrahedron as a sum of signed cones: `d4_ne_zero`

A step of `Pointwise.lean`.

Archimedean step: T3 d4_ne_zero
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {K : Fin 4 → ℝ × ℂ × ℝ} {s : Fin 4 → Fin 4 → ℝ} {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}

theorem d4_ne_zero (hK : det4 K ≠ 0) {i j k : Fin 4} (h1 : i ≠ j) (h2 : i ≠ k) (h3 : j ≠ k) :
    ∃ l, d4 (K i) (K j) (K k) (K l) ≠ 0 := by
  by_contra h
  push_neg at h
  refine hK ?_
  obtain ⟨l, h4, h5, h6⟩ := (by decide : ∀ i j k : Fin 4, ∃ l, i ≠ l ∧ j ≠ l ∧ k ≠ l) i j k
  have hinj : Function.Injective ![i, j, k, l] := by
    intro a b hab
    fin_cases a <;> fin_cases b <;> simp_all
  have := det4_perm K (Equiv.ofBijective _ (Finite.injective_iff_bijective.1 hinj))
  rw [show det4 (K ∘ Equiv.ofBijective _ (Finite.injective_iff_bijective.1 hinj)) = 0 from h l] at this
  rcases Int.units_eq_one_or (Equiv.Perm.sign (Equiv.ofBijective _
    (Finite.injective_iff_bijective.1 hinj))) with h | h <;> rw [h] at this <;>
    simpa using this.symm

end QOU.HyperbolicVolume.TruncatedTetrahedron
