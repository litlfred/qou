import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereLiouville
import Mathlib.MeasureTheory.Constructions.Pi
import MathlibExt.StereographicAlgebra

/-!
# The inverse stereographic projection `ℝ³ → S³`

`sph x = (2h x, 1 - 2h)` with `h = (1 + |x|²)⁻¹`. Its derivative `Dsph x` multiplies lengths by
`2h` (`Stereographic.dot_dsphR`), and
`det (sph x, Dsph x u, Dsph x v, Dsph x w) = 8 h³ det (u, v, w)` (`Stereographic.alt4_sphR`), so `sph` is
orientation-preserving for the outer normal first. In these coordinates the area measure is
`8 h³ dx` (`area_eq_map`). The identities themselves hold over any commutative ring and are proved in
`MathlibExt/StereographicAlgebra`.

Archimedean step: T2 change of variables for the stereographic chart
-/

open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal RealInnerProductSpace
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.Stereographic

namespace MathlibExt.ArnoldSphere

/-- Euclidean `ℝ⁴`. -/
abbrev Eu4 := EuclideanSpace ℝ (Fin 4)

/-- The standard volume form on `ℝ⁴`. -/
noncomputable def vol4 (a b c d : Eu4) : ℝ :=
  (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.det ![a, b, c, d]

lemma vol4_eq (a b c d : Eu4) :
    vol4 a b c d = alt4 ![WithLp.ofLp a, WithLp.ofLp b, WithLp.ofLp c, WithLp.ofLp d] := by
  let A : Eu4 [⋀^Fin 4]→ₗ[ℝ] ℝ :=
    alt4.compLinearMap (WithLp.linearEquiv 2 ℝ (Fin 4 → ℝ)).toLinearMap
  have h1 : A (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis = 1 := by
    simp [A, alt4]
  have h2 := A.eq_smul_basis_det (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  rw [h1, one_smul] at h2
  rw [vol4, ← h2]
  rfl

lemma h1_mul (x : E3) : h1 x * (1 + x ⬝ᵥ x) = 1 := by
  rw [← nrm_sq, h1]
  exact inv_mul_cancel₀ (by positivity)

/-- The inverse stereographic projection from the pole `(0, 0, 0, 1)`. -/
noncomputable def sph (x : E3) : Eu4 := WithLp.toLp 2 (sphR (h1 x) x)

/-- The derivative of `sph` (`fderiv_sph`). -/
noncomputable def Dsph (x u : E3) : Eu4 := WithLp.toLp 2 (dsphR (h1 x) x u)

lemma inner_eq_dot (a b : Eu4) : ⟪a, b⟫ = WithLp.ofLp a ⬝ᵥ WithLp.ofLp b := by
  simp [PiLp.inner_apply, dotProduct, mul_comm]

lemma norm_sph (x : E3) : ‖sph x‖ = 1 := by
  have h := real_inner_self_eq_norm_sq (sph x)
  rw [inner_eq_dot, show WithLp.ofLp (sph x) ⬝ᵥ WithLp.ofLp (sph x) = 1 from dot_sphR (h1_mul x)] at h
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h.symm

lemma h1_eq : h1 = fun x : E3 => (1 + (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2))⁻¹ := by
  funext x
  refine eq_inv_of_mul_eq_one_left ?_
  have h := h1_mul x
  rw [dotProduct, Fin.sum_univ_three] at h
  linear_combination h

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
    simp [Dsph, dsphR]; ring

lemma fderiv_sph (x u : E3) : fderiv ℝ sph x u = Dsph x u := by
  have h1 : HasFDerivAt sph (fderiv ℝ sph x) (x + (0 : ℝ) • u) := by
    rw [zero_smul, add_zero]
    exact ((contDiff_sph (k := 1)).differentiable one_ne_zero x).hasFDerivAt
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
  have e : (1 - (sph x) 3)⁻¹ = (2 * h1 x)⁻¹ := by simp [sph, sphR]
  rw [ster, e]
  funext i
  fin_cases i <;> simp [sph, sphR] <;> field_simp

lemma eq_pole_of {p : Sph 4} (hp : (p : Eu4) 3 = 1) : p = pole := by
  have h := real_inner_self_eq_norm_sq (p : Eu4)
  rw [norm_eq_of_mem_sphere, inner_eq_dot, dotProduct, Fin.sum_univ_four] at h
  replace h : (p : Eu4) 0 * (p : Eu4) 0 + (p : Eu4) 1 * (p : Eu4) 1 + (p : Eu4) 2 * (p : Eu4) 2 +
    (p : Eu4) 3 * (p : Eu4) 3 = 1 ^ 2 := h
  rw [hp] at h
  have h0 : (p : Eu4) 0 = 0 := by nlinarith [sq_nonneg ((p : Eu4) 0), sq_nonneg ((p : Eu4) 1), sq_nonneg ((p : Eu4) 2)]
  have h1 : (p : Eu4) 1 = 0 := by nlinarith [sq_nonneg ((p : Eu4) 0), sq_nonneg ((p : Eu4) 1), sq_nonneg ((p : Eu4) 2)]
  have h2 : (p : Eu4) 2 = 0 := by nlinarith [sq_nonneg ((p : Eu4) 0), sq_nonneg ((p : Eu4) 1), sq_nonneg ((p : Eu4) 2)]
  refine Subtype.ext ?_
  ext i
  fin_cases i <;> simp [pole, ee, h0, h1, h2, hp]

lemma sph_ster {p : Sph 4} (hp : p ≠ pole) : sph (ster p) = p := by
  have h := real_inner_self_eq_norm_sq (p : Eu4)
  rw [norm_eq_of_mem_sphere, inner_eq_dot, one_pow] at h
  have h3 : 1 - (p : Eu4) 3 ≠ 0 := fun h => hp (eq_pole_of (by linarith))
  have h4 : 2 * ((1 - (p : Eu4) 3) / 2) = 1 - (p : Eu4) 3 := by ring
  obtain ⟨k1, k2⟩ := sphR_proj h (inv_mul_cancel₀ h3) h4
  have e : h1 (ster p) = (1 - (p : Eu4) 3) / 2 :=
    mul_right_cancel₀ (right_ne_zero_of_mul_eq_one k1) ((h1_mul (ster p)).trans k1.symm)
  rw [sph, e]
  exact congrArg (WithLp.toLp 2) k2

end MathlibExt.ArnoldSphere
