import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue

/-!
# The residue along a closed curve

Archimedean step: T3 exists_integral_pathResidue
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem hasDerivAt_path {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) (i j : Fin 2) (x : ℝ) :
    HasDerivAt (fun x => F x i j) (pathDeriv F x i j) x := ((hF i j).differentiable (by norm_num) x).hasDerivAt

theorem continuous_pathDeriv {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) (i j : Fin 2) :
    Continuous fun x => pathDeriv F x i j := (hF i j).continuous_deriv (by norm_num)

theorem continuous_formH_path {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) : Continuous fun x => formH (F x) (pathDeriv F x) :=
  ((hF 1 1).continuous.mul (continuous_pathDeriv hF 0 0)).sub ((hF 0 1).continuous.mul (continuous_pathDeriv hF 1 0))

/-- The form does not change under a constant element on the left. -/
theorem formH_mul_left (γ : SL2C) {F : ℝ → SL2C} (hF : ∀ i j, ContDiff ℝ 2 fun x => F x i j) (x : ℝ) :
    formH (γ * F x) (pathDeriv (fun x => γ * F x) x) = formH (F x) (pathDeriv F x) := by
  have h1 : ∀ i j, pathDeriv (fun x => γ * F x) x i j = γ i 0 * pathDeriv F x 0 j + γ i 1 * pathDeriv F x 1 j := fun i j =>
    ((((hasDerivAt_path hF 0 j x).const_mul (γ i 0)).add ((hasDerivAt_path hF 1 j x).const_mul (γ i 1))).congr_of_eventuallyEq
      (Eventually.of_forall fun y => mul_entry _ _ _ _)).deriv
  simp only [formH, h1, mul_entry]
  linear_combination (F x 1 1 * pathDeriv F x 0 0 - F x 0 1 * pathDeriv F x 1 0) * sl_det γ

/-- The residue is a continuous function on the curve. -/
theorem continuous_pathResidue {ψ : ℝ → ℝ} (hψ : Continuous ψ) {E G : ℝ → SL2C} (hE : ∀ i j, ContDiff ℝ 2 fun x => E x i j)
    (hG : ∀ i j, ContDiff ℝ 2 fun x => G x i j) : Continuous (pathResidue ψ E G) := by
  have g0 := (hG 0 0).continuous
  have g1 := (hG 0 1).continuous
  have d0 := continuous_pathDeriv hG 0 0
  have d1 := continuous_pathDeriv hG 0 1
  have hh := continuous_halfTurn
  have hc : Continuous fun z : ℝ × ℝ => torusForm ψ (G z.1 0 0) (G z.1 0 1) (pathDeriv G z.1 0 0) (pathDeriv G z.1 0 1) (halfTurn z.2) := by
    simp only [torusForm, tri, tail, pairVec]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val, Matrix.head_cons, Matrix.tail_cons]
    fun_prop
  exact (continuous_const.mul ((continuous_formH_path hE).sub (continuous_formH_path hG))).sub (continuous_const.mul
    (Complex.continuous_ofReal.comp (intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hc _ _)))

/-- The residue is periodic. -/
theorem periodic_pathResidue {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) {E G : ℝ → SL2C} (hE : ∀ i j, ContDiff ℝ 2 fun x => E x i j)
    (hG : ∀ i j, ContDiff ℝ 2 fun x => G x i j) {γ : SL2C} (h : ∀ x, SameFrame (E (x + 1)) (γ * E x)) (h' : ∀ x, SameFrame (G (x + 1)) (G x)) :
    Function.Periodic (pathResidue ψ E G) 1 := fun x => by
  have hs : ∀ {F : ℝ → SL2C}, pathDeriv (fun x => F (x + 1)) x = pathDeriv F (x + 1) := fun {F} => by
    funext i j; exact deriv_comp_add_const (fun x => F x i j) 1 x
  have h1 : pathResidue ψ E G (x + 1) = pathResidue ψ (fun x => E (x + 1)) (fun x => G (x + 1)) x := by simp only [pathResidue, hs]
  have ha : Continuous fun x : ℝ => x + 1 := continuous_id.add continuous_const
  have hγ : ∀ i j, Continuous fun x => (γ * E x) i j := fun i j => by
    simp only [mul_entry]
    exact (continuous_const.mul (hE 0 j).continuous).add (continuous_const.mul (hE 1 j).continuous)
  rw [h1, pathResidue_congr hodd (fun i j => ((hE i j).continuous.comp ha).continuousAt) (fun i j => (hγ i j).continuousAt)
    (Eventually.of_forall h) (fun i j => ((hG i j).continuous.comp ha).continuousAt) (fun i j => (hG i j).continuous.continuousAt)
      (Eventually.of_forall h')]
  simp only [pathResidue, formH_mul_left γ hE]

/-- **The integral of the residue** is a multiple of `2π²`, minus `2πi ∫ h` for the form `h` of the frame along the curve. -/
theorem exists_integral_pathResidue {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (hodd : ∀ t, ψ (-t) = -ψ t) {t₁ : ℝ}
    (hP : ∀ t, |t| ≤ t₁ → radialFactor ψ t = 1) {E G : ℝ → SL2C} (hE : ∀ i j, ContDiff ℝ 2 fun x => E x i j)
    (hG : ∀ i j, ContDiff ℝ 2 fun x => G x i j) (hu : ∀ x, IsUnitary (G x)) (h0 : ∀ x, G x 0 1 ≠ 0) (h1 : ∀ x, ‖G x 0 0‖ ≤ t₁)
    (hper : SameFrame (G 1) (G 0)) : ∃ m : ℤ, ∫ x in (0 : ℝ)..1, pathResidue ψ E G x =
      m * (2 * Real.pi ^ 2 : ℝ) - 2 * Real.pi * Complex.I * ∫ x in (0 : ℝ)..1, formH (E x) (pathDeriv E x) := by
  have hn : ∀ g : SL2C, ∀ i j, (-g) i j = -(g i j) := fun g i j => by simp
  have hq : ∀ x, (G x 0 0).re ^ 2 + (G x 0 0).im ^ 2 + ((G x 0 1).re ^ 2 + (G x 0 1).im ^ 2) = 1 := fun x => by
    have := (hu x).dot_quat
    have e : dot (quat (G x)) (quat (G x)) = (G x 0 0).re * (G x 0 0).re + (G x 0 0).im * (G x 0 0).im + (G x 0 1).re * (G x 0 1).re +
      (G x 0 1).im * (G x 0 1).im := rfl
    rw [e] at this
    linear_combination this
  obtain ⟨m, hm⟩ := exists_torus_integral hψ hodd (t₁ := t₁) hP (hasDerivAt_path hG 0 0) (hasDerivAt_path hG 0 1) (continuous_pathDeriv hG 0 0)
    (continuous_pathDeriv hG 0 1) hq h0 h1 (by
      rcases hper with h | h
      · exact Or.inl (by rw [h]; exact ⟨rfl, rfl⟩)
      · exact Or.inr (by rw [h]; exact ⟨hn _ _ _, hn _ _ _⟩))
  refine ⟨m, ?_⟩
  -- the form of the unitary path is imaginary
  have hH : ∀ x, formH (G x) (pathDeriv G x) = Complex.I * (((G x 0 0).re * (pathDeriv G x 0 0).im - (G x 0 0).im * (pathDeriv G x 0 0).re -
      ((G x 0 1).re * (pathDeriv G x 0 1).im - (G x 0 1).im * (pathDeriv G x 0 1).re) : ℝ) : ℂ) := fun x => by
    have h2 : pathDeriv G x 1 0 = -star (pathDeriv G x 0 1) := by
      have h3 : HasDerivAt (fun x => G x 1 0) (-star (pathDeriv G x 0 1)) x := by
        have h4 := (Complex.conjCLE.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt x (hasDerivAt_path hG 0 1 x)).neg
        exact h4.congr_of_eventuallyEq (Eventually.of_forall fun y => (hu y).1)
      exact h3.deriv
    have h5 : (G x 0 0).re * (pathDeriv G x 0 0).re + (G x 0 0).im * (pathDeriv G x 0 0).im + ((G x 0 1).re * (pathDeriv G x 0 1).re +
        (G x 0 1).im * (pathDeriv G x 0 1).im) = 0 := by
      have r : ∀ j, HasDerivAt (fun x => (G x 0 j).re) (pathDeriv G x 0 j).re x ∧ HasDerivAt (fun x => (G x 0 j).im) (pathDeriv G x 0 j).im x := fun j =>
        ⟨Complex.reCLM.hasFDerivAt.comp_hasDerivAt x (hasDerivAt_path hG 0 j x), Complex.imCLM.hasFDerivAt.comp_hasDerivAt x (hasDerivAt_path hG 0 j x)⟩
      have h6 := ((((r 0).1.pow 2).add ((r 0).2.pow 2)).add (((r 1).1.pow 2).add ((r 1).2.pow 2)))
      have h7 := h6.unique ((hasDerivAt_const x (1 : ℝ)).congr_of_eventuallyEq (Eventually.of_forall fun y => hq y))
      simp only [Nat.cast_ofNat, Nat.add_one_sub_one, pow_one] at h7
      linear_combination h7 / 2
    rw [formH, (hu x).2, h2]
    apply Complex.ext
    · simp; linear_combination h5
    · simp; ring
  have e1 : ∀ x, pathResidue ψ E G x = -(2 * Real.pi * Complex.I) * formH (E x) (pathDeriv E x) +
      ((-(2 * Real.pi) * ((G x 0 0).re * (pathDeriv G x 0 0).im - (G x 0 0).im * (pathDeriv G x 0 0).re -
        ((G x 0 1).re * (pathDeriv G x 0 1).im - (G x 0 1).im * (pathDeriv G x 0 1).re)) -
          4 * ∫ θ in (-Real.pi)..Real.pi, torusForm ψ (G x 0 0) (G x 0 1) (pathDeriv G x 0 0) (pathDeriv G x 0 1) (halfTurn θ) : ℝ) : ℂ) := fun x => by
    rw [pathResidue, hH x]
    push_cast
    linear_combination (2 * Real.pi * ((G x 0 0).re * (pathDeriv G x 0 0).im - (G x 0 0).im * (pathDeriv G x 0 0).re -
        ((G x 0 1).re * (pathDeriv G x 0 1).im - (G x 0 1).im * (pathDeriv G x 0 1).re)) : ℂ) * Complex.I_sq
  have hc1 : Continuous fun x => -(2 * Real.pi * Complex.I) * formH (E x) (pathDeriv E x) := continuous_const.mul (continuous_formH_path hE)
  have hc2 := (continuous_pathResidue hψ.continuous hE hG).sub hc1
  have e2 : ∀ x, pathResidue ψ E G x = -(2 * Real.pi * Complex.I) * formH (E x) (pathDeriv E x) +
      (pathResidue ψ E G x - -(2 * Real.pi * Complex.I) * formH (E x) (pathDeriv E x)) := fun x => by ring
  rw [intervalIntegral.integral_congr fun x _ => e2 x, intervalIntegral.integral_add (hc1.intervalIntegrable _ _) (hc2.intervalIntegrable _ _),
    intervalIntegral.integral_const_mul]
  simp only [e1, add_sub_cancel_left]
  rw [intervalIntegral.integral_ofReal, hm]
  push_cast; ring

end QOU.HyperbolicVolume.Neumann
