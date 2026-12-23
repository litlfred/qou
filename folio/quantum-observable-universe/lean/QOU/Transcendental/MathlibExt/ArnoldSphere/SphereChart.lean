import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereLiouville
import Mathlib.MeasureTheory.Constructions.Pi

/-!
# The inverse stereographic projection `ℝ³ → S³`

`sph x = (2h x, 1 - 2h)` with `h = (1 + |x|²)⁻¹`. Its derivative `Dsph x` multiplies lengths by
`2h` (`inner_Dsph`), and
`det (sph x, Dsph x u, Dsph x v, Dsph x w) = 8 h³ det (u, v, w)` (`vol4_sph`), so `sph` is
orientation-preserving for the outer normal first. In these coordinates the area measure is
`8 h³ dx` (`area_eq_map`).

Archimedean step: T2 change of variables for the stereographic chart
-/

open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal RealInnerProductSpace
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

/-- Euclidean `ℝ⁴`. -/
abbrev Eu4 := EuclideanSpace ℝ (Fin 4)

private lemma upd [DecidableEq (Fin 4)] (m : Fin 4 → Fin 4 → ℝ) (x : Fin 4 → ℝ) :
    Function.update m 0 x 1 = m 1 ∧ Function.update m 0 x 2 = m 2 ∧
    Function.update m 0 x 3 = m 3 ∧ Function.update m 1 x 0 = m 0 ∧
    Function.update m 1 x 2 = m 2 ∧ Function.update m 1 x 3 = m 3 ∧
    Function.update m 2 x 0 = m 0 ∧ Function.update m 2 x 1 = m 1 ∧
    Function.update m 2 x 3 = m 3 ∧ Function.update m 3 x 0 = m 0 ∧
    Function.update m 3 x 1 = m 1 ∧ Function.update m 3 x 2 = m 2 := by
  have h : ∀ i j : Fin 4, (j : ℕ) ≠ i → Function.update m i x j = m j := fun i j hij =>
    Function.update_of_ne (fun e => hij (congrArg Fin.val e)) _ _
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> exact h _ _ (by simp)

/-- The determinant of four vectors of `ℝ⁴`, as an alternating form. -/
def alt4 : (Fin 4 → ℝ) [⋀^Fin 4]→ₗ[ℝ] ℝ where
  toFun v :=
    v 0 0 * (v 1 1 * (v 2 2 * v 3 3 - v 2 3 * v 3 2) - v 1 2 * (v 2 1 * v 3 3 - v 2 3 * v 3 1)
      + v 1 3 * (v 2 1 * v 3 2 - v 2 2 * v 3 1))
    - v 0 1 * (v 1 0 * (v 2 2 * v 3 3 - v 2 3 * v 3 2) - v 1 2 * (v 2 0 * v 3 3 - v 2 3 * v 3 0)
      + v 1 3 * (v 2 0 * v 3 2 - v 2 2 * v 3 0))
    + v 0 2 * (v 1 0 * (v 2 1 * v 3 3 - v 2 3 * v 3 1) - v 1 1 * (v 2 0 * v 3 3 - v 2 3 * v 3 0)
      + v 1 3 * (v 2 0 * v 3 1 - v 2 1 * v 3 0))
    - v 0 3 * (v 1 0 * (v 2 1 * v 3 2 - v 2 2 * v 3 1) - v 1 1 * (v 2 0 * v 3 2 - v 2 2 * v 3 0)
      + v 1 2 * (v 2 0 * v 3 1 - v 2 1 * v 3 0))
  map_update_add' m i x y := by
    obtain rfl | rfl | rfl | rfl : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
    all_goals simp only [Function.update_self, upd, Pi.add_apply]; ring
  map_update_smul' m i c x := by
    obtain rfl | rfl | rfl | rfl : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
    all_goals simp only [Function.update_self, upd, Pi.smul_apply, smul_eq_mul]; ring
  map_eq_zero_of_eq' v i j h hij := by
    have h' : ∀ k, v i k = v j k := fun k => congrFun h k
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | (simp at h'; simp only [h']; ring)

/-- An endomorphism of `ℝ⁴` has the determinant of the images of the standard basis. -/
lemma det_eq_alt4 (L : (Fin 4 → ℝ) →ₗ[ℝ] Fin 4 → ℝ) :
    LinearMap.det L = alt4 fun i => L (Pi.single i 1) := by
  have h1 : alt4 (Pi.basisFun ℝ (Fin 4)) = 1 := by simp [alt4]
  have h2 := (Pi.basisFun ℝ (Fin 4)).det_comp L (Pi.basisFun ℝ (Fin 4))
  rw [Module.Basis.det_self, mul_one] at h2
  rw [← h2, alt4.eq_smul_basis_det (Pi.basisFun ℝ (Fin 4)), h1, one_smul]
  congr 1
  ext i
  simp

/-- The standard volume form on `ℝ⁴`. -/
noncomputable def vol4 (a b c d : Eu4) : ℝ :=
  (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.det ![a, b, c, d]

lemma vol4_eq (a b c d : Eu4) : vol4 a b c d =
    a 0 * (b 1 * (c 2 * d 3 - c 3 * d 2) - b 2 * (c 1 * d 3 - c 3 * d 1)
      + b 3 * (c 1 * d 2 - c 2 * d 1))
    - a 1 * (b 0 * (c 2 * d 3 - c 3 * d 2) - b 2 * (c 0 * d 3 - c 3 * d 0)
      + b 3 * (c 0 * d 2 - c 2 * d 0))
    + a 2 * (b 0 * (c 1 * d 3 - c 3 * d 1) - b 1 * (c 0 * d 3 - c 3 * d 0)
      + b 3 * (c 0 * d 1 - c 1 * d 0))
    - a 3 * (b 0 * (c 1 * d 2 - c 2 * d 1) - b 1 * (c 0 * d 2 - c 2 * d 0)
      + b 2 * (c 0 * d 1 - c 1 * d 0)) := by
  let A : Eu4 [⋀^Fin 4]→ₗ[ℝ] ℝ :=
    alt4.compLinearMap (WithLp.linearEquiv 2 ℝ (Fin 4 → ℝ)).toLinearMap
  have h1 : A (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis = 1 := by
    simp [A, alt4]
  have h2 := A.eq_smul_basis_det (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  rw [h1, one_smul] at h2
  rw [vol4, ← h2]
  rfl

lemma h1_mul (x : E3) : h1 x * (1 + (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2)) = 1 := by
  have : nrm x ^ 2 = x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 := by
    rw [nrm_sq, dotProduct, Fin.sum_univ_three]; ring
  rw [h1, this]
  exact inv_mul_cancel₀ (by positivity)

/-- The inverse stereographic projection from the pole `(0, 0, 0, 1)`. -/
noncomputable def sph (x : E3) : Eu4 :=
  WithLp.toLp 2 ![2 * h1 x * x 0, 2 * h1 x * x 1, 2 * h1 x * x 2, 1 - 2 * h1 x]

/-- The derivative of `sph` (`fderiv_sph`). -/
noncomputable def Dsph (x u : E3) : Eu4 :=
  WithLp.toLp 2 ![2 * h1 x * u 0 - 4 * h1 x ^ 2 * (x ⬝ᵥ u) * x 0,
    2 * h1 x * u 1 - 4 * h1 x ^ 2 * (x ⬝ᵥ u) * x 1,
    2 * h1 x * u 2 - 4 * h1 x ^ 2 * (x ⬝ᵥ u) * x 2, 4 * h1 x ^ 2 * (x ⬝ᵥ u)]

lemma sph_0 (x : E3) : sph x 0 = 2 * h1 x * x 0 := rfl
lemma sph_1 (x : E3) : sph x 1 = 2 * h1 x * x 1 := rfl
lemma sph_2 (x : E3) : sph x 2 = 2 * h1 x * x 2 := rfl
lemma sph_3 (x : E3) : sph x 3 = 1 - 2 * h1 x := rfl
lemma Dsph_0 (x u : E3) : Dsph x u 0 = 2 * h1 x * u 0 - 4 * h1 x ^ 2 * (x ⬝ᵥ u) * x 0 := rfl
lemma Dsph_1 (x u : E3) : Dsph x u 1 = 2 * h1 x * u 1 - 4 * h1 x ^ 2 * (x ⬝ᵥ u) * x 1 := rfl
lemma Dsph_2 (x u : E3) : Dsph x u 2 = 2 * h1 x * u 2 - 4 * h1 x ^ 2 * (x ⬝ᵥ u) * x 2 := rfl
lemma Dsph_3 (x u : E3) : Dsph x u 3 = 4 * h1 x ^ 2 * (x ⬝ᵥ u) := rfl

lemma inner_eq4 (a b : Eu4) : ⟪a, b⟫ = a 0 * b 0 + a 1 * b 1 + a 2 * b 2 + a 3 * b 3 := by
  simp [PiLp.inner_apply, Fin.sum_univ_four, mul_comm]

lemma inner_sph (x : E3) : ⟪sph x, sph x⟫ = 1 := by
  rw [inner_eq4]
  simp only [sph_0, sph_1, sph_2, sph_3]
  linear_combination (4 * h1 x) * h1_mul x

lemma norm_sph (x : E3) : ‖sph x‖ = 1 := by
  have h := real_inner_self_eq_norm_sq (sph x)
  rw [inner_sph] at h
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h.symm

lemma inner_sph_Dsph (x u : E3) : ⟪sph x, Dsph x u⟫ = 0 := by
  rw [inner_eq4]
  simp only [sph_0, sph_1, sph_2, sph_3, Dsph_0, Dsph_1, Dsph_2, Dsph_3, dotProduct,
    Fin.sum_univ_three]
  linear_combination (-8 * h1 x ^ 2 * (x 0 * u 0 + x 1 * u 1 + x 2 * u 2)) * h1_mul x

/-- `sph` is conformal with factor `2h`. -/
lemma inner_Dsph (x u v : E3) : ⟪Dsph x u, Dsph x v⟫ = 4 * h1 x ^ 2 * (u ⬝ᵥ v) := by
  rw [inner_eq4]
  simp only [Dsph_0, Dsph_1, Dsph_2, Dsph_3, dotProduct,
    Fin.sum_univ_three]
  linear_combination (16 * h1 x ^ 3 * (x 0 * u 0 + x 1 * u 1 + x 2 * u 2) *
    (x 0 * v 0 + x 1 * v 1 + x 2 * v 2)) * h1_mul x

lemma vol4_sph (x u v w : E3) : vol4 (sph x) (Dsph x u) (Dsph x v) (Dsph x w) =
    8 * h1 x ^ 3 * (u ⬝ᵥ crossProduct v w) := by
  rw [vol4_eq]
  simp only [sph_0, sph_1, sph_2, sph_3, Dsph_0, Dsph_1, Dsph_2, Dsph_3, dotProduct,
    Fin.sum_univ_three, cross_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  linear_combination (16 * h1 x ^ 3 * (u 0 * v 1 * w 2 - u 0 * v 2 * w 1 - u 1 * v 0 * w 2
    + u 1 * v 2 * w 0 + u 2 * v 0 * w 1 - u 2 * v 1 * w 0)) * h1_mul x

lemma h1_eq : h1 = fun x : E3 => (1 + (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2))⁻¹ := by
  funext x
  exact eq_inv_of_mul_eq_one_left (h1_mul x)

lemma contDiff_h1 {k : WithTop ℕ∞} : ContDiff ℝ k h1 := by
  rw [h1_eq]
  refine ContDiff.inv ?_ fun x => by positivity
  fun_prop

lemma contDiff_sph {k : WithTop ℕ∞} : ContDiff ℝ k sph := by
  have hh := contDiff_h1 (k := k)
  refine (contDiff_piLp 2).2 fun i => ?_
  fin_cases i
  · exact (contDiff_const.mul hh).mul (contDiff_apply ℝ ℝ (0 : Fin 3))
  · exact (contDiff_const.mul hh).mul (contDiff_apply ℝ ℝ (1 : Fin 3))
  · exact (contDiff_const.mul hh).mul (contDiff_apply ℝ ℝ (2 : Fin 3))
  · exact contDiff_const.sub (contDiff_const.mul hh)

lemma hasDerivAt_h1_line (x u : E3) :
    HasDerivAt (fun t : ℝ => h1 (x + t • u)) (-(2 * h1 x ^ 2 * (x ⬝ᵥ u))) 0 := by
  have hl : ∀ i : Fin 3, HasDerivAt (fun t : ℝ => x i + t * u i) (u i) 0 := fun i => by
    simpa using ((hasDerivAt_id (0 : ℝ)).mul_const (u i)).const_add (x i)
  have h2 := ((((hl 0).pow 2).add ((hl 1).pow 2)).add ((hl 2).pow 2)).const_add 1
  have h3 := h2.inv (by simp; positivity)
  have e : (fun t : ℝ => h1 (x + t • u)) = fun t : ℝ =>
      (1 + ((x 0 + t * u 0) ^ 2 + (x 1 + t * u 1) ^ 2 + (x 2 + t * u 2) ^ 2))⁻¹ := by
    funext t; rw [h1_eq]; simp
  rw [e]
  refine h3.congr_deriv ?_
  have h4 : h1 x = (1 + (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2))⁻¹ := congrFun h1_eq x
  rw [h4]
  simp [dotProduct, Fin.sum_univ_three]
  field_simp
  ring

lemma hasDerivAt_sph_line (x u : E3) :
    HasDerivAt (fun t : ℝ => sph (x + t • u)) (Dsph x u) 0 := by
  have hh := hasDerivAt_h1_line x u
  have hl : ∀ i : Fin 3, HasDerivAt (fun t : ℝ => (x + t • u) i) (u i) 0 := fun i => by
    simpa using ((hasDerivAt_id (0 : ℝ)).mul_const (u i)).const_add (x i)
  have hp : ∀ i : Fin 3, HasDerivAt (fun t : ℝ => 2 * h1 (x + t • u) * (x + t • u) i)
      (2 * h1 x * u i - 4 * h1 x ^ 2 * (x ⬝ᵥ u) * x i) 0 := fun i => by
    refine ((hh.const_mul 2).mul (hl i)).congr_deriv ?_
    simp; ring
  have hpi : HasDerivAt (fun t : ℝ => WithLp.ofLp (sph (x + t • u))) (WithLp.ofLp (Dsph x u)) 0 := ?_
  · exact ((PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 4 => ℝ).symm :
      (Fin 4 → ℝ) →L[ℝ] Eu4).hasFDerivAt.comp_hasDerivAt (0 : ℝ) hpi
  refine hasDerivAt_pi.2 fun i => ?_
  fin_cases i
  · exact hp 0
  · exact hp 1
  · exact hp 2
  · refine ((hh.const_mul 2).const_sub 1).congr_deriv ?_
    simp [Dsph]; ring

lemma fderiv_sph (x u : E3) : fderiv ℝ sph x u = Dsph x u := by
  have h1 : HasFDerivAt sph (fderiv ℝ sph x) (x + (0 : ℝ) • u) := by
    rw [zero_smul, add_zero]
    exact ((contDiff_sph (k := 1)).differentiable le_rfl x).hasFDerivAt
  have h2 : HasDerivAt (fun t : ℝ => x + t • u) u 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const u).const_add x
  have h3 : HasDerivAt (fun t : ℝ => sph (x + t • u)) (fderiv ℝ sph x u) 0 :=
    HasFDerivAt.comp_hasDerivAt (l := sph) (f := fun t : ℝ => x + t • u) (0 : ℝ) h1 h2
  exact h3.unique (hasDerivAt_sph_line x u)

/-- `sph` as a map to the sphere. -/
noncomputable def sphS (x : E3) : Sph 4 := ⟨sph x, by rw [mem_sphere_zero_iff_norm]; exact norm_sph x⟩

/-- The pole `(0, 0, 0, 1)`. -/
noncomputable def pole : Sph 4 := ⟨ee 3, by simp [ee]⟩

/-- The stereographic projection. -/
noncomputable def ster (p : Eu4) : E3 := (1 - p 3)⁻¹ • ![p 0, p 1, p 2]

lemma ster_sph (x : E3) : ster (sph x) = x := by
  have h := h1_pos x
  have e : (1 - (sph x) 3)⁻¹ = (2 * h1 x)⁻¹ := by simp [sph]
  rw [ster, e]
  funext i
  fin_cases i <;> simp [sph] <;> field_simp

lemma eq_pole_of {p : Sph 4} (hp : (p : Eu4) 3 = 1) : p = pole := by
  have h := real_inner_self_eq_norm_sq (p : Eu4)
  rw [norm_eq_of_mem_sphere, inner_eq4, hp] at h
  have h0 : (p : Eu4) 0 = 0 := by nlinarith [sq_nonneg ((p : Eu4) 0), sq_nonneg ((p : Eu4) 1), sq_nonneg ((p : Eu4) 2)]
  have h1 : (p : Eu4) 1 = 0 := by nlinarith [sq_nonneg ((p : Eu4) 0), sq_nonneg ((p : Eu4) 1), sq_nonneg ((p : Eu4) 2)]
  have h2 : (p : Eu4) 2 = 0 := by nlinarith [sq_nonneg ((p : Eu4) 0), sq_nonneg ((p : Eu4) 1), sq_nonneg ((p : Eu4) 2)]
  refine Subtype.ext ?_
  ext i
  fin_cases i <;> simp [pole, ee, h0, h1, h2, hp]

lemma sph_ster {p : Sph 4} (hp : p ≠ pole) : sph (ster p) = p := by
  have h := real_inner_self_eq_norm_sq (p : Eu4)
  rw [norm_eq_of_mem_sphere, inner_eq4] at h
  have h3 : 1 - (p : Eu4) 3 ≠ 0 := fun h => hp (eq_pole_of (by linarith))
  have e : h1 (ster p) = (1 - (p : Eu4) 3) / 2 := by
    rw [h1_eq]
    simp only [ster, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val]
    rw [inv_eq_iff_eq_inv, inv_div]
    field_simp
    linear_combination h
  have t0 : ster (p : Eu4) 0 = (1 - (p : Eu4) 3)⁻¹ * (p : Eu4) 0 := rfl
  have t1 : ster (p : Eu4) 1 = (1 - (p : Eu4) 3)⁻¹ * (p : Eu4) 1 := rfl
  have t2 : ster (p : Eu4) 2 = (1 - (p : Eu4) 3)⁻¹ * (p : Eu4) 2 := rfl
  ext i
  fin_cases i
  · change sph (ster (p : Eu4)) 0 = (p : Eu4) 0
    rw [sph_0, e, t0]; field_simp
  · change sph (ster (p : Eu4)) 1 = (p : Eu4) 1
    rw [sph_1, e, t1]; field_simp
  · change sph (ster (p : Eu4)) 2 = (p : Eu4) 2
    rw [sph_2, e, t2]; field_simp
  · change sph (ster (p : Eu4)) 3 = (p : Eu4) 3
    rw [sph_3, e]; ring

end MathlibExt.ArnoldSphere
