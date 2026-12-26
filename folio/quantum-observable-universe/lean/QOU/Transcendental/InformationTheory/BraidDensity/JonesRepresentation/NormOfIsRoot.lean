import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.CosPos

/-!
# norm of isRoot

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `norm_of_isRoot`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Jones

variable {r : ℕ}

/-- The paths on the linear graph with vertices `0, …, r - 2`. -/
noncomputable def pathData (hr : 3 ≤ r) : Data ℂ (Fin (r - 1)) where
  A a b := a.val + 1 = b.val ∨ b.val + 1 = a.val
  dec _ _ := inferInstance
  symm h := h.symm
  base := ⟨0, by omega⟩
  ν a := (Real.sqrt (sineAmp r (a.val + 1)) : ℂ)
  ν' a := (Real.sqrt (sineAmp r (a.val + 1)) : ℂ)⁻¹
  δ := ((2 * Real.cos (Real.pi / r) : ℝ) : ℂ)
  inv a := mul_inv_cancel₀ (Complex.ofReal_ne_zero.2
    (Real.sqrt_pos.2 (sineAmp_pos r (by omega) (by have := a.2; omega))).ne')
  eig c := by
    have hsq : ∀ a : Fin (r - 1), (Real.sqrt (sineAmp r (a.val + 1)) : ℂ) ^ 2 = (sineAmp r (a.val + 1) : ℂ) :=
      fun a => by
        rw [← Complex.ofReal_pow, Real.sq_sqrt (sineAmp_pos r (by omega) (by have := a.2; omega)).le]
    simp only [hsq]
    rw [sum_neighbours c (fun k => (sineAmp r k : ℂ)) (by simp [sineAmp_zero])
      (by simp [show r - 1 + 1 = r by omega, sineAmp_self r (by omega)])]
    exact_mod_cast sineAmp_add r c.val

theorem norm_of_isRoot {q : ℂ} (hq : IsRoot r q) : ‖q‖ = 1 := by
  obtain ⟨s, -, h⟩ := hq
  have : ‖q‖ ^ 2 = 1 := by rw [← norm_pow, h, Complex.norm_exp_ofReal_mul_I]
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 this

end Jones

end QOU.PathTower
