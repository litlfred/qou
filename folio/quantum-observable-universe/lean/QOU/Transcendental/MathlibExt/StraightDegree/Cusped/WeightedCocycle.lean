/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.VolumeCocycle

/-!
# The signed integral of a density over simplices with ideal vertices

Let `f` be a function on `Y` that is integrable over every simplex. Its signed integral over the simplex with vertices `w` is zero if two
vertices are equal, alternating, a cocycle, and invariant under `Γ` if `f` is.

Archimedean step: T3 Geom.Ideal.weighted_cocycle
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter MeasureTheory MathlibExt.OrderedConeCocycle

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {Y : Type*} [TopologicalSpace Y]
  [MeasurableSpace Y] {Γ S : Type*} [Group Γ] [MulAction Γ S] [MulAction Γ Y] {g : Geom d V Y} {ν : Measure Y}

/-- The signed integral of `f` over the simplex with vertices `w`. -/
def Geom.Ideal.wvol (J : g.Ideal ν Γ S) (f : Y → ℂ) (w : Fin (d + 1) → Y ⊕ S) : ℂ := ∫ y, (J.dg w y : ℂ) * f y ∂ν

/-- **The signed integral of a density** vanishes if two vertices are equal, and is invariant, alternating and a cocycle. -/
theorem Geom.Ideal.weighted_cocycle [BorelSpace Y] (hν : g.NullPlanes ν) (J : g.Ideal ν Γ S) {f : Y → ℂ}
    (hf : ∀ w, Integrable (fun y => (J.dg w y : ℂ) * f y) ν) :
    (∀ w, ¬ Function.Injective w → J.wvol f w = 0) ∧ (∀ γ : Γ, (∀ y, f (γ • y) = f y) → ∀ w, J.wvol f (γ • w) = J.wvol f w) ∧
      (∀ w (π : Equiv.Perm (Fin (d + 1))), J.wvol f (w ∘ π) = ((Equiv.Perm.sign π : ℤ) : ℂ) * J.wvol f w) ∧
      ∀ u : Fin (d + 2) → Y ⊕ S, ∑ j : Fin (d + 2), (-1 : ℂ) ^ (j : ℕ) * J.wvol f (u ∘ j.succAbove) = 0 := by
  haveI := g.finiteDimensional
  refine ⟨fun w hw => ?_, fun γ hγ w => ?_, fun w π => ?_, fun u => ?_⟩
  · have : g.ω (Sum.elim g.L J.b ∘ w) = 0 := g.ω.map_eq_zero_of_not_injective _ fun h => hw h.of_comp
    simp [wvol, dg, deg_of_apply_eq_zero this]
  · obtain ⟨φ, hφ, hmp⟩ := J.symm γ
    rw [wvol, ← hmp.integral_comp φ.measurableEmbedding]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    show (J.dg (γ • w) (φ y) : ℂ) * f (φ y) = J.dg w y * f y
    rw [hφ, hγ]; exact congrArg (fun n : ℤ => (n : ℂ) * f y) (J.deg_smul γ w y)
  · rw [wvol, wvol, ← integral_const_mul]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    show ((deg g.ω ((Sum.elim g.L J.b ∘ w) ∘ π) (g.L y) : ℤ) : ℂ) * f y = _
    rw [deg_perm, Int.cast_mul, mul_assoc]; rfl
  · simp only [wvol, ← integral_const_mul]
    rw [← integral_finset_sum _ fun j _ => (hf _).const_mul _]
    refine integral_eq_zero_of_ae ?_
    have h : ∀ᵐ y ∂ν, ∀ i j, i ≠ j → ¬ Special (K := ℝ) (Sum.elim g.L J.b ∘ u) i j (g.L y) := by
      refine eventually_all.2 fun i => eventually_all.2 fun j => ?_
      by_cases hij : i = j
      · exact Eventually.of_forall fun _ h => absurd hij h
      · obtain ⟨χ, hχ, hk⟩ := exists_kill_special g.rank (Sum.elim g.L J.b ∘ u) hij
        filter_upwards [(ae_iff (p := fun y => χ (g.L y) ≠ 0)).2 (by simpa using hν χ hχ)] with y hy _ hs using hy (hk _ hs)
    filter_upwards [h] with y hy
    have := sum_deg_faces g.top g.ω (Sum.elim g.L J.b ∘ u) J.ψ (fun k => by
      show 0 < J.ψ (Sum.elim g.L J.b (u k))
      cases u k with
      | inl y => exact J.ψ_L y
      | inr c => exact J.ψ_b c) hy
    show ∑ j : Fin (d + 2), (-1 : ℂ) ^ (j : ℕ) * ((J.dg (u ∘ j.succAbove) y : ℂ) * f y) = 0
    simp only [← mul_assoc]
    rw [← Finset.sum_mul, show ∑ j : Fin (d + 2), (-1 : ℂ) ^ (j : ℕ) * (J.dg (u ∘ j.succAbove) y : ℂ) = 0 by exact_mod_cast this, zero_mul]

end MathlibExt.StraightDegree
