import Mathlib.Analysis.InnerProductSpace.ProdL2
import QOU.Transcendental.MathlibExt.BostConnes.Factor

/-!
# The density theorem for an operator and its adjoint

Let `ρ` be a `*`-representation of a `*`-algebra `A` and `X` an operator in the bicommutant of `ρ(A)`. For a vector `ω`
and `ε > 0` there is an `a` in `A` with `‖X ω - ρ(a) ω‖ < ε` and `‖X* ω - ρ(a)* ω‖ < ε`
(`exists_approx_star`). The pairs `(ρ(a) ω, ρ(a)* ω)` form a real subspace; a pair orthogonal to it is orthogonal to
`(X ω, X* ω)` by the density theorem at two vectors.
-/

set_option autoImplicit false

namespace TypeThree

open BostConnes
open scoped InnerProductSpace ComplexConjugate

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] {L : Type*} [NormedAddCommGroup L] [InnerProductSpace ℂ L]
  [CompleteSpace L]

/-- A linear identity between matrix coefficients passes to the bicommutant. -/
theorem weak_ext (ρ : A →⋆ₐ[ℂ] (L →L[ℂ] L)) {X : L →L[ℂ] L}
    (hX : ∀ Y : L →L[ℂ] L, (∀ a, ρ a * Y = Y * ρ a) → X * Y = Y * X) (u v u' v' : L) (c : ℂ)
    (h : ∀ a, ⟪u, ρ a v⟫_ℂ = c * ⟪u', ρ a v'⟫_ℂ) : ⟪u, X v⟫_ℂ = c * ⟪u', X v'⟫_ℂ := by
  refine sub_eq_zero.1 (norm_le_zero_iff.1 (le_of_forall_pos_le_add fun ε hε => ?_))
  rw [zero_add]
  set D := ‖u‖ + ‖c‖ * ‖u'‖ with hD
  have hD0 : 0 ≤ D := by positivity
  obtain ⟨a, h1, h2⟩ := exists_approx₂ ρ hX v v' (ε := ε / (D + 1)) (by positivity)
  have h3 : ⟪u, X v⟫_ℂ - c * ⟪u', X v'⟫_ℂ = ⟪u, X v - ρ a v⟫_ℂ - c * ⟪u', X v' - ρ a v'⟫_ℂ := by
    rw [inner_sub_right, inner_sub_right, h a]; ring
  have h4 : ‖⟪u, X v - ρ a v⟫_ℂ‖ ≤ ‖u‖ * (ε / (D + 1)) :=
    (norm_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left h1.le (norm_nonneg _))
  have h5 : ‖c * ⟪u', X v' - ρ a v'⟫_ℂ‖ ≤ ‖c‖ * (‖u'‖ * (ε / (D + 1))) := by
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_left
      ((norm_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left h2.le (norm_nonneg _))) (norm_nonneg _)
  have h6 : (D + 1) * (ε / (D + 1)) = ε := mul_div_cancel₀ _ (by positivity)
  have h7 : 0 < ε / (D + 1) := by positivity
  rw [h3]
  refine (norm_sub_le _ _).trans ((add_le_add h4 h5).trans ?_)
  rw [← mul_assoc, ← add_mul]
  linarith

/-- **Approximation of an operator and its adjoint at one vector.** -/
theorem exists_approx_star (ρ : A →⋆ₐ[ℂ] (L →L[ℂ] L)) {X : L →L[ℂ] L}
    (hX : ∀ Y : L →L[ℂ] L, (∀ a, ρ a * Y = Y * ρ a) → X * Y = Y * X) (ω : L) {ε : ℝ} (hε : 0 < ε) :
    ∃ a, ‖X ω - ρ a ω‖ < ε ∧ ‖star X ω - star (ρ a) ω‖ < ε := by
  letI : InnerProductSpace ℝ L := InnerProductSpace.rclikeToReal ℂ L
  letI : Module ℝ A := Module.compHom A (algebraMap ℝ ℂ)
  let f : A →ₗ[ℝ] WithLp 2 (L × L) :=
    { toFun := fun a => WithLp.toLp 2 (ρ a ω, star (ρ a) ω)
      map_add' := fun a b => by
        rw [map_add, star_add]; rfl
      map_smul' := fun r a => by
        have h1 : ρ (r • a) = (r : ℂ) • ρ a := map_smul ρ (r : ℂ) a
        have h2 : star (ρ (r • a)) = (r : ℂ) • star (ρ a) := by
          rw [h1, star_smul]
          exact congrArg (· • star (ρ a)) (Complex.conj_ofReal r)
        rw [h2, h1]; rfl }
  let S : Submodule ℝ (WithLp 2 (L × L)) := (LinearMap.range f).topologicalClosure
  haveI : CompleteSpace S := (show IsClosed (S : Set (WithLp 2 (L × L))) from
    Submodule.isClosed_topologicalClosure _).completeSpace_coe
  have hre : ∀ x y : L, ⟪x, y⟫_ℝ = (⟪x, y⟫_ℂ).re := fun _ _ => rfl
  have h1 : WithLp.toLp 2 (X ω, star X ω) ∈ Sᗮᗮ := by
    rw [Submodule.mem_orthogonal]
    intro z hz
    rw [Submodule.mem_orthogonal] at hz
    have h2 : ∀ a, (⟪ρ a ω, z.fst⟫_ℂ).re + (⟪star (ρ a) ω, z.snd⟫_ℂ).re = 0 := fun a => by
      have h3 := hz (f a) (subset_closure ⟨a, rfl⟩)
      rw [WithLp.prod_inner_apply] at h3
      exact h3
    have hsw : ∀ Y : L →L[ℂ] L, ⟪star Y ω, z.snd⟫_ℂ = ⟪ω, Y z.snd⟫_ℂ := fun Y => by
      rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_left]
    have h4 : ∀ a, ⟪z.fst, ρ a ω⟫_ℂ = (-1) * ⟪ω, ρ a z.snd⟫_ℂ := fun a => by
      have h5 := h2 a
      have h6 := h2 (Complex.I • a)
      rw [hsw, ← inner_conj_symm, Complex.conj_re] at h5
      rw [hsw, ← inner_conj_symm, Complex.conj_re, map_smul, ContinuousLinearMap.smul_apply,
        ContinuousLinearMap.smul_apply, inner_smul_right, inner_smul_right] at h6
      simp only [Complex.mul_re, Complex.I_re, Complex.I_im, zero_mul, one_mul, zero_sub] at h6
      refine Complex.ext ?_ ?_
      · simp only [neg_mul, one_mul, Complex.neg_re]; linarith
      · simp only [neg_mul, one_mul, Complex.neg_im]; linarith
    have h7 := weak_ext ρ hX z.fst ω ω z.snd (-1) h4
    rw [WithLp.prod_inner_apply, hre, hre]
    show (⟪z.fst, X ω⟫_ℂ).re + (⟪z.snd, star X ω⟫_ℂ).re = 0
    rw [← inner_conj_symm z.snd, Complex.conj_re, hsw, h7]
    simp
  rw [Submodule.orthogonal_orthogonal] at h1
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := Metric.mem_closure_iff.1 h1 ε hε
  rw [dist_eq_norm] at ha
  refine ⟨a, lt_of_le_of_lt ?_ ha, lt_of_le_of_lt ?_ ha⟩
  · exact WithLp.norm_fst_le _ (WithLp.toLp 2 (X ω, star X ω) - f a)
  · exact WithLp.norm_snd_le _ (WithLp.toLp 2 (X ω, star X ω) - f a)

end TypeThree
