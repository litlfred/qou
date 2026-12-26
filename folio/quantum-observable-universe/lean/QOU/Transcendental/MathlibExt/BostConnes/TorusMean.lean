import QOU.Transcendental.MathlibExt.BostConnes.Torus
import Mathlib.Analysis.CStarAlgebra.Spectrum

/-!
# The mean of a state over the torus of phases

For automorphisms `θ_z` of a C*-algebra `A`, indexed by the torus and pointwise continuous, `torusMean P` is
`x ↦ ∫ P(θ_z x) dz`. For a positive functional `P` it is zero at `x* x` only if `P (x* x) = 0`
(`eq_zero_of_torusMean`).
-/

set_option autoImplicit false

namespace BostConnes

open MeasureTheory
open scoped ComplexOrder ComplexConjugate

variable {A : Type*} [CStarAlgebra A]

/-- `∫ P(θ_z x) dz`. -/
noncomputable def torusMean (P : A →L[ℂ] ℂ) {θ : Torus → A →⋆ₐ[ℂ] A}
    (hθ : ∀ x, Continuous fun z => θ z x) : A →ₗ[ℂ] ℂ where
  toFun x := ∫ z, P (θ z x) ∂Measure.haar
  map_add' x y := by
    simp only [map_add]
    exact integral_add ((P.continuous.comp (hθ x)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      ((P.continuous.comp (hθ y)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
  map_smul' c x := by
    simp only [map_smul, smul_eq_mul, RingHom.id_apply]
    exact integral_const_mul c _

theorem norm_torusMean_le (P : A →L[ℂ] ℂ) {θ : Torus → A →⋆ₐ[ℂ] A}
    (hθ : ∀ x, Continuous fun z => θ z x) (x : A) :
    ‖torusMean P hθ x‖ ≤ ‖P‖ * ‖x‖ * (Measure.haar (G := Torus)).real Set.univ :=
  norm_integral_le_of_norm_le_const (Filter.Eventually.of_forall fun z => (P.le_opNorm _).trans
    (mul_le_mul_of_nonneg_left (NonUnitalStarAlgHom.norm_apply_le (θ z) x) (norm_nonneg _)))

section

variable (P : A →L[ℂ] ℂ) {θ : Torus → A →⋆ₐ[ℂ] A} (hθ : ∀ x, Continuous fun z => θ z x)

theorem torusMean_eigen {x : A} {a b : ℕ}
    (h : ∀ z, θ z x = ((ph z a : ℂ) * conj (ph z b : ℂ)) • x) :
    torusMean P hθ x = (∫ z, (ph z a : ℂ) * conj (ph z b : ℂ) ∂Measure.haar) * P x := by
  show ∫ z, P (θ z x) ∂Measure.haar = _
  simp only [h, map_smul, smul_eq_mul]
  exact integral_mul_const _ _

theorem integral_ph_self {a : ℕ} : ∫ z : Torus, (ph z a : ℂ) * conj (ph z a : ℂ) ∂Measure.haar =
    ((Measure.haar (G := Torus)).real Set.univ : ℂ) := by
  have h2 : ∀ z : Torus, (ph z a : ℂ) * conj (ph z a : ℂ) = 1 := fun z => by
    rw [Complex.mul_conj, Circle.normSq_coe, Complex.ofReal_one]
  simp only [h2]
  rw [integral_const, Complex.real_smul, mul_one]

end

theorem ph_one (n : ℕ) : ph 1 n = 1 := by
  have h := ph_mul_left 1 1 n
  rw [mul_one] at h
  exact mul_eq_left.1 h.symm

/-- **A continuous nonnegative function on the torus with integral zero vanishes.** -/
theorem eq_zero_of_integral {g : Torus → ℂ} (hg : Continuous g) (h0 : ∀ z, 0 ≤ g z)
    (h : ∫ z, g z ∂Measure.haar = 0) (z : Torus) : g z = 0 := by
  have h1 : ∀ z, g z = ((g z).re : ℂ) := fun z => Complex.eq_re_of_ofReal_le (h0 z)
  have hr : Continuous fun z => (g z).re := Complex.continuous_re.comp hg
  by_contra hne
  have h2 := hr.integral_pos_of_hasCompactSupport_nonneg_nonzero (μ := Measure.haar) (x := z)
    (HasCompactSupport.of_compactSpace _) (fun z => (Complex.le_def.1 (h0 z)).1)
    fun h3 => hne (by rw [h1, h3, Complex.ofReal_zero])
  have h4 : ∫ z, g z ∂Measure.haar = ((∫ z, (g z).re ∂Measure.haar : ℝ) : ℂ) := by
    rw [← integral_complex_ofReal]
    exact integral_congr_ae (Filter.Eventually.of_forall h1)
  rw [h, eq_comm, Complex.ofReal_eq_zero] at h4
  exact h2.ne' h4

/-- The mean vanishes if it is small near `y`. -/
theorem torusMean_eq_zero (P : A →L[ℂ] ℂ) {θ : Torus → A →⋆ₐ[ℂ] A} (hθ : ∀ x, Continuous fun z => θ z x) {y : A}
    {C : ℝ} (hC : 0 ≤ C) (h : ∀ ε > 0, ∃ w, ‖y - w‖ < ε ∧ ‖torusMean P hθ w‖ ≤ C * ε) : torusMean P hθ y = 0 := by
  set D := (Measure.haar (G := Torus)).real Set.univ
  have hD0 : 0 ≤ D := measureReal_nonneg
  refine norm_le_zero_iff.1 (le_of_forall_pos_le_add fun ε hε => ?_)
  rw [zero_add]
  have hD : 0 < C + ‖P‖ * D + 1 := by positivity
  obtain ⟨w, hv, h2⟩ := h _ (div_pos hε hD)
  set δ := ε / (C + ‖P‖ * D + 1)
  have h4 : torusMean P hθ y = torusMean P hθ (y - w) + torusMean P hθ w := by
    rw [← map_add, sub_add_cancel]
  rw [h4]
  have h6 : ‖torusMean P hθ (y - w)‖ ≤ ‖P‖ * δ * D :=
    (norm_torusMean_le P hθ _).trans (by gcongr)
  have h7 : (C + ‖P‖ * D + 1) * δ = ε := mul_div_cancel₀ _ hD.ne'
  have h8 : 0 < δ := div_pos hε hD
  refine (norm_add_le _ _).trans ((add_le_add h6 h2).trans ?_)
  nlinarith

/-- **A positive functional with mean zero at `x* x` is zero there.** -/
theorem eq_zero_of_torusMean {P : A →L[ℂ] ℂ} (hP : ∀ x, 0 ≤ P (star x * x)) {θ : Torus → A →⋆ₐ[ℂ] A}
    (hθ : ∀ x, Continuous fun z => θ z x) {x : A} (h : torusMean P hθ (star x * x) = 0) (z : Torus) :
    P (θ z (star x * x)) = 0 :=
  eq_zero_of_integral (g := fun z => P (θ z (star x * x))) (P.continuous.comp (hθ (star x * x)))
    (fun z => by
      show 0 ≤ P (θ z (star x * x))
      rw [map_mul, map_star]; exact hP _) h z

end BostConnes
