import QOU.MassTheory.Backing.PhotonVertexRoots
import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.LinearAlgebra.Complex.Module

/-!
# An elliptic vertex is the exponential of a traceless element

For `prop:photon-vertex-sl2`, last paragraph: over the real numbers a block whose vertex `V` has
`tr V > -2`, that is `h² < 1`, has `V = exp X` with `tr X = 0`.
Archimedean step: T1 vertex_eq_exp
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory

open QOU.QBeta.PhotonVertexEigenphase

/-- **The vertex as an exponential.** If `h² < 1` there are `θ` in `[0, π]` and a `J` with `J² = -1`, `tr J = 0`,
`tr V = 2 cos θ`, `V = cos θ + sin θ J` and `V = exp (θ J)`. -/
theorem vertex_eq_exp {h : ℝ} (B : HeckeBlock h) (hh : h ^ 2 < 1) :
    ∃ (θ : ℝ) (J : type_of% (vertex B)), J * J = -1 ∧ J.trace = 0 ∧ (θ • J).trace = 0 ∧ 0 ≤ θ ∧ θ ≤ Real.pi ∧
      (vertex B).trace = 2 * Real.cos θ ∧ vertex B = Real.cos θ • 1 + Real.sin θ • J ∧
      vertex B = NormedSpace.exp ℝ (θ • J) := by
  have ht := trace_vertex B
  have hCH0 := (QOU.MassTheory.Backing.PhotonVertexRoots.cayley B).1
  set V := vertex B
  set c : ℝ := -(1 + h ^ 2) / 2 with hc
  have h0 := sq_nonneg h
  have hc1 : -1 < c := by rw [hc]; linarith
  have hc2 : c < 1 := by rw [hc]; linarith
  set θ := Real.arccos c
  have hcos : Real.cos θ = c := Real.cos_arccos hc1.le hc2.le
  have hsin : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi (Real.arccos_pos.2 hc2)
    (lt_of_le_of_ne (Real.arccos_le_pi c) fun h => by
      rw [Real.arccos_eq_pi] at h; linarith)
  have hcs : Real.sin θ ^ 2 + c ^ 2 = 1 := by rw [← hcos]; exact Real.sin_sq_add_cos_sq θ
  have htr : V.trace = 2 * c := by rw [ht, hc]; ring
  have hCH : V * V = (2 * c) • V - 1 := by rw [hCH0, show 2 * c = -(1 + h ^ 2) by rw [hc]; ring]
  set J := (Real.sin θ)⁻¹ • (V - c • 1) with hJ
  have hsJ : Real.sin θ • J = V - c • 1 := by rw [hJ, smul_smul, mul_inv_cancel₀ hsin.ne', one_smul]
  have hJJ : J * J = -1 := by
    have h1 : (V - c • 1) * (V - c • 1) = (Real.sin θ ^ 2) • (-1 : type_of% V) := by
      have e : (V - c • 1) * (V - c • 1) = V * V - (2 * c) • V + (c ^ 2) • 1 := by
        simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
        module
      rw [e, hCH, show Real.sin θ ^ 2 = 1 - c ^ 2 by linarith]
      module
    rw [hJ, smul_mul_smul_comm, h1, smul_smul]
    rw [show (Real.sin θ)⁻¹ * (Real.sin θ)⁻¹ * Real.sin θ ^ 2 = 1 by field_simp, one_smul]
  have hJt : J.trace = 0 := by
    rw [hJ, Matrix.trace_smul, Matrix.trace_sub, htr, Matrix.trace_smul, Matrix.trace_one]
    simp only [Fintype.card_fin, smul_eq_mul]; push_cast; ring
  have hV : V = Real.cos θ • 1 + Real.sin θ • J := by rw [hcos, hsJ]; abel
  refine ⟨θ, J, hJJ, hJt, by rw [Matrix.trace_smul, hJt, smul_zero], Real.arccos_nonneg c,
    Real.arccos_le_pi c, by rw [hcos, htr], hV, ?_⟩
  letI : NormedRing (type_of% V) := Matrix.linftyOpNormedRing
  letI : NormedAlgebra ℝ (type_of% V) := Matrix.linftyOpNormedAlgebra
  let f : ℂ →ₐ[ℝ] (type_of% V) := Complex.lift ⟨J, hJJ⟩
  have hf : Continuous f := LinearMap.continuous_of_finiteDimensional f.toLinearMap
  have h1 : f (NormedSpace.exp ℝ ((θ : ℂ) * Complex.I)) = NormedSpace.exp ℝ (f ((θ : ℂ) * Complex.I)) :=
    NormedSpace.map_exp ℝ f hf _
  have h2 : f ((θ : ℂ) * Complex.I) = θ • J := by
    simp [f, Complex.lift_apply, Complex.liftAux_apply]
  have h3 : NormedSpace.exp ℝ ((θ : ℂ) * Complex.I) = (Real.cos θ : ℂ) + Real.sin θ * Complex.I := by
    rw [NormedSpace.exp_eq_exp ℝ ℂ, ← Complex.exp_eq_exp_ℂ, Complex.exp_mul_I, Complex.ofReal_cos, Complex.ofReal_sin]
  rw [← h2, ← h1, h3, hV]
  simp [f, Complex.lift_apply, Complex.liftAux_apply, Algebra.algebraMap_eq_smul_one, Complex.cos_ofReal_re,
    Complex.sin_ofReal_re, Complex.cos_ofReal_im, Complex.sin_ofReal_im]

end QOU.Transcendental.MassTheory
