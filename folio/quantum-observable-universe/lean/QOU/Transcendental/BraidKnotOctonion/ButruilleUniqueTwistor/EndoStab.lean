import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor.FormStab

/-!
# The invariant nearly Kähler structure of `Sp(2)/U(1)Sp(1)` is unique, step 3 of 7: `endo_stab`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.endo_stab`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  sq_unit unit_sign form_line form_off planar_map)

/-- An endomorphism of `ℝ⁶` that commutes with the stabiliser belongs to the family. -/
theorem endo_stab {A : E6 →L[ℝ] E6}
    (hA : ∀ g ∈ U1Sp1, ∀ v,
      A (fderiv ℝ (charted.move g) 0 v) = fderiv ℝ (charted.move g) 0 (A v)) :
    ∃ p q : ℂ, ∀ x y v, A v = cpxE ⟨x, y, p, q⟩ 0 v := by
  obtain ⟨m1, m2, m3, m4⟩ := factors_mem
  let c (i j : Fin 3) : ℂ →L[ℝ] ℂ := ContinuousLinearMap.proj j ∘L toCL ∘L A ∘L inC i
  have hf {f : C3} (hf : f ∈ factors) (i j : Fin 3) (z : ℂ) : c i j (f i * z) = f j * c i j z := by
    obtain ⟨g, hg, h⟩ := exists_factor f hf
    have h1 := hA g hg (inC i z)
    have h2 (v : E6) : toC (fderiv ℝ (charted.move g) 0 v) j = f j * toC v j := by
      conv_lhs => rw [sum_inC v]
      rw [map_add, map_add, h, h, h]
      change toCL _ j = _
      rw [map_add, map_add]
      change toC _ j + toC _ j + toC _ j = _
      rw [toC_inC, toC_inC, toC_inC]
      fin_cases j <;> simp
    rw [h] at h1
    exact (congrArg (fun v => toC v j) h1).trans (h2 _)
  have o1 {i j : Fin 3} (z : ℂ) (h : c i j (-1 * z) = 1 * c i j z) : c i j z = 0 := by
    rw [neg_one_mul, one_mul, map_neg] at h
    linear_combination (-1 / 2) * h
  have o2 {i j : Fin 3} (z : ℂ) (h : c i j (1 * z) = -1 * c i j z) : c i j z = 0 := by
    rw [neg_one_mul, one_mul] at h
    linear_combination h / 2
  have o01 (z : ℂ) : c 0 1 z = 0 := o2 z (hf m2 0 1 z)
  have o02 (z : ℂ) : c 0 2 z = 0 := o2 z (hf m2 0 2 z)
  have o10 (z : ℂ) : c 1 0 z = 0 := o1 z (hf m2 1 0 z)
  have o20 (z : ℂ) : c 2 0 z = 0 := o1 z (hf m2 2 0 z)
  have o12 (z : ℂ) : c 1 2 z = 0 := o1 z (hf m1 1 2 z)
  have o21 (z : ℂ) : c 2 1 z = 0 := o2 z (hf m1 2 1 z)
  have h0 : c 0 0 Complex.I = Complex.I * c 0 0 1 := by
    have h := hf m4 0 0 1
    change c 0 0 (Complex.I * 1) = _ at h
    rwa [mul_one] at h
  have h1 : c 1 1 Complex.I = Complex.I * c 1 1 1 := by
    have h := hf m3 1 1 1
    change c 1 1 (Complex.I * 1) = _ at h
    rwa [mul_one] at h
  have h2 (z : ℂ) : c 2 2 z = c 1 1 z := by
    obtain ⟨g, hg, h⟩ := exists_swap
    have k := hA g hg (inC 1 z)
    rw [(h z).2.1, sum_inC (A (inC 1 z)), map_add, map_add, (h _).1, (h _).2.1, (h _).2.2] at k
    have k1 : toC (A (inC 2 z)) 2 = toC (inC 0 (toC (A (inC 1 z)) 0)) 2 +
        toC (inC 2 (toC (A (inC 1 z)) 1)) 2 + toC (inC 1 (-toC (A (inC 1 z)) 2)) 2 := by
      rw [k]
      change toCL _ 2 = _
      rw [map_add, map_add]; rfl
    rw [toC_inC, toC_inC, toC_inC] at k1
    have k2 : toC (A (inC 2 z)) 2 = toC (A (inC 1 z)) 1 := by simpa using k1
    exact k2
  refine ⟨c 0 0 1, c 1 1 1, fun x y v => toC_inj ?_⟩
  have e (j : Fin 3) : toC (A v) j = c 0 j (toC v 0) + c 1 j (toC v 1) + c 2 j (toC v 2) := by
    conv_lhs => rw [sum_inC v]
    rw [map_add, map_add]
    change toCL _ j = _
    rw [map_add, map_add]; rfl
  rw [cpx_zero]
  refine funext3 ?_ ?_ ?_
  · rw [e, o10, o20, add_zero, add_zero]; exact planar_map h0 _
  · rw [e, o01, o21, add_zero, zero_add]; exact planar_map h1 _
  · rw [e, o02, o12, zero_add, zero_add, h2]; exact planar_map h1 _

end QOU.Eightfold.ButruilleNK.Twistor
