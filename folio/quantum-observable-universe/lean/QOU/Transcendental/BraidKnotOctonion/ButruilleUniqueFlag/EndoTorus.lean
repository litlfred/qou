import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag.FormTorus

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique, step 7 of 11: `endo_torus`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.endo_torus`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

/-- An endomorphism of `ℝ⁶` that commutes with the torus is diagonal. -/
theorem endo_torus {A : E6 →L[ℝ] E6}
    (hA : ∀ g ∈ torusSU3, ∀ v,
      A (fderiv ℝ (charted.move g) 0 v) = fderiv ℝ (charted.move g) 0 (A v)) :
    ∃ p q r : ℂ, ∀ x y z v, A v = cpxE ⟨x, y, z, p, q, r⟩ 0 v := by
  let c (i j : Fin 3) : ℂ →L[ℝ] ℂ := ContinuousLinearMap.proj j ∘L toCL ∘L A ∘L inC i
  have hf {f : C3} (hf : f ∈ ({![-1, -1, 1], ![1, -1, -1], ![Complex.I, -Complex.I, -1],
      ![-Complex.I, -1, -Complex.I]} : Set C3)) (i j : Fin 3) (z : ℂ) :
      c i j (f i * z) = f j * c i j z := by
    obtain ⟨g, hg, h⟩ := four_torus f hf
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
  have m : (![1, -1, -1] : C3) ∈ ({![-1, -1, 1], ![1, -1, -1], ![Complex.I, -Complex.I, -1],
      ![-Complex.I, -1, -Complex.I]} : Set C3) := by simp
  have m' : (![-1, -1, 1] : C3) ∈ ({![-1, -1, 1], ![1, -1, -1], ![Complex.I, -Complex.I, -1],
      ![-Complex.I, -1, -Complex.I]} : Set C3) := by simp
  have o01 (z : ℂ) : c 0 1 z = 0 := o2 z (hf m 0 1 z)
  have o02 (z : ℂ) : c 0 2 z = 0 := o2 z (hf m 0 2 z)
  have o10 (z : ℂ) : c 1 0 z = 0 := o1 z (hf m 1 0 z)
  have o20 (z : ℂ) : c 2 0 z = 0 := o1 z (hf m 2 0 z)
  have o12 (z : ℂ) : c 1 2 z = 0 := o1 z (hf m' 1 2 z)
  have o21 (z : ℂ) : c 2 1 z = 0 := o2 z (hf m' 2 1 z)
  have neg (i : Fin 3) (h : c i i (-Complex.I * 1) = -Complex.I * c i i 1) :
      c i i Complex.I = Complex.I * c i i 1 := by
    rw [neg_mul, neg_mul, mul_one, map_neg] at h
    exact neg_inj.mp h
  have h0 : c 0 0 Complex.I = Complex.I * c 0 0 1 := by
    have h := hf (f := ![Complex.I, -Complex.I, -1]) (by simp) 0 0 1
    change c 0 0 (Complex.I * 1) = _ at h
    rwa [mul_one] at h
  have h1 := neg 1 (hf (f := ![Complex.I, -Complex.I, -1]) (by simp) 1 1 1)
  have h2 := neg 2 (hf (f := ![-Complex.I, -1, -Complex.I]) (by simp) 2 2 1)
  refine ⟨c 0 0 1, c 1 1 1, c 2 2 1, fun x y z v => toC_inj ?_⟩
  have e (j : Fin 3) : toC (A v) j = c 0 j (toC v 0) + c 1 j (toC v 1) + c 2 j (toC v 2) := by
    conv_lhs => rw [sum_inC v]
    rw [map_add, map_add]
    change toCL _ j = _
    rw [map_add, map_add]; rfl
  rw [cpx_zero]
  refine funext3 ?_ ?_ ?_
  · rw [e, o10, o20, add_zero, add_zero]; exact planar_map h0 _
  · rw [e, o01, o21, add_zero, zero_add]; exact planar_map h1 _
  · rw [e, o02, o12, zero_add, zero_add]; exact planar_map h2 _

end QOU.Eightfold.ButruilleNK.Flag
