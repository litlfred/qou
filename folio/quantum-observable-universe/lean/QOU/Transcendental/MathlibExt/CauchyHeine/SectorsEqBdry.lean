import QOU.Transcendental.MathlibExt.CauchyHeine.Defs

/-!
# The three sector boundaries make up the six pieces

One step of the chain in `CauchyHeine.lean`.

The boundaries of the half disc and of the two quarter discs share the three rays `iℝ₊`, `−iℝ₊`, `ℝ₊`,
in opposite directions. So the sum of the three boundary integrals is the integral over the arcs, and
over the rays with the differences of the functions as weights.

Archimedean step: T3 sectors_eq_bdry
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The sum of the three boundary integrals** is the integral over the six pieces. -/
theorem sectors_eq_bdry {r C : ℝ} {gL gU gD φ : ℂ → ℂ} (hr : 0 < r)
    (dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ gL τ)
    (dU : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → 0 ≤ τ.re → 0 ≤ τ.im → DifferentiableAt ℂ gU τ)
    (dD : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → 0 ≤ τ.re → τ.im ≤ 0 → DifferentiableAt ℂ gD τ)
    (hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → (τ.re ≤ 0 → ‖gL τ‖ ≤ C) ∧
      (0 ≤ τ.re → 0 ≤ τ.im → ‖gU τ‖ ≤ C) ∧ (0 ≤ τ.re → τ.im ≤ 0 → ‖gD τ‖ ≤ C))
    (hφ : ∀ u : ℂ, ‖u‖ = 1 → 0 ≤ u.re → Continuous fun ρ : ℝ => φ (|ρ| * u)) :
    sectorBdry r (Real.pi / 2) (3 * Real.pi / 2) (fun τ => gL τ * φ τ) +
      sectorBdry r 0 (Real.pi / 2) (fun τ => gU τ * φ τ) +
      sectorBdry r (-(Real.pi / 2)) 0 (fun τ => gD τ * φ τ) = bdry r gL gU gD φ := by
  have hpi := Real.pi_pos
  have e1 : exp (((Real.pi / 2 : ℝ) : ℂ) * I) = I := by push_cast; exact exp_pi_div_two_mul_I
  have e2 : exp (((3 * Real.pi / 2 : ℝ) : ℂ) * I) = -I := by
    rw [show ((3 * Real.pi / 2 : ℝ) : ℂ) * I = Real.pi * I + ((Real.pi / 2 : ℝ) : ℂ) * I by push_cast; ring,
      exp_add, e1, exp_pi_mul_I]; ring
  have e3 : exp (((-(Real.pi / 2) : ℝ) : ℂ) * I) = -I := by
    rw [ofReal_neg, neg_mul, exp_neg, e1, inv_I]
  have e0 : exp (((0 : ℝ) : ℂ) * I) = 1 := by simp
  -- integrability on a ray
  have ray : ∀ (g : ℂ → ℂ) (u : ℂ), ‖u‖ = 1 → 0 ≤ u.re →
      (∀ ρ ∈ Ioc 0 r, DifferentiableAt ℂ g (ρ * u) ∧ ‖g (ρ * u)‖ ≤ C) →
      IntegrableOn (fun ρ : ℝ => g (ρ * u) * φ (ρ * u) * u) (Ioc 0 r) := by
    intro g u hu hu' hg
    have b : IntegrableOn (fun ρ : ℝ => φ (|ρ| * u)) (Ioc 0 r) :=
      (hφ u hu hu').integrableOn_Ioc
    have c1 : ContinuousOn (fun ρ : ℝ => g (ρ * u)) (Ioc 0 r) := fun ρ hρ =>
      ((hg ρ hρ).1.continuousAt.comp (f := fun ρ : ℝ => (ρ : ℂ) * u) (by fun_prop)).continuousWithinAt
    have c2 : ContinuousOn (fun ρ : ℝ => φ (ρ * u)) (Ioc 0 r) :=
      (hφ u hu hu').continuousOn.congr fun ρ hρ => by simp only [abs_of_pos hρ.1]
    refine (b.norm.const_mul C).mono' (((c1.mul c2).mul continuousOn_const).aestronglyMeasurable
      measurableSet_Ioc) ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun ρ hρ => ?_))
    rw [norm_mul, norm_mul, hu, mul_one, abs_of_pos hρ.1]
    exact mul_le_mul_of_nonneg_right (hg ρ hρ).2 (norm_nonneg _)
  have n0 : ∀ ρ ∈ Ioc 0 r, ∀ u : ℂ, ‖u‖ = 1 → (ρ : ℂ) * u ≠ 0 ∧ ‖(ρ : ℂ) * u‖ ≤ r := fun ρ hρ u hu => by
    have : ‖(ρ : ℂ) * u‖ = ρ := by rw [norm_mul, hu, mul_one, norm_real, Real.norm_of_nonneg hρ.1.le]
    exact ⟨norm_pos_iff.1 (by rw [this]; exact hρ.1), this.le.trans hρ.2⟩
  have nI : ‖(-I : ℂ)‖ = 1 := by simp
  have rL1 := ray gL I norm_I (by simp) fun ρ hρ =>
    ⟨dL _ (n0 ρ hρ I norm_I).1 (n0 ρ hρ I norm_I).2 (by simp),
      (hC _ (n0 ρ hρ I norm_I).1 (n0 ρ hρ I norm_I).2).1 (by simp)⟩
  have rL2 := ray gL (-I) nI (by simp) fun ρ hρ =>
    ⟨dL _ (n0 ρ hρ _ nI).1 (n0 ρ hρ _ nI).2 (by simp),
      (hC _ (n0 ρ hρ _ nI).1 (n0 ρ hρ _ nI).2).1 (by simp)⟩
  have rU1 := ray gU I norm_I (by simp) fun ρ hρ =>
    ⟨dU _ (n0 ρ hρ I norm_I).1 (n0 ρ hρ I norm_I).2 (by simp) (by simpa using hρ.1.le),
      (hC _ (n0 ρ hρ I norm_I).1 (n0 ρ hρ I norm_I).2).2.1 (by simp) (by simpa using hρ.1.le)⟩
  have rU2 := ray gU 1 norm_one (by simp) fun ρ hρ =>
    ⟨dU _ (n0 ρ hρ _ norm_one).1 (n0 ρ hρ _ norm_one).2 (by simpa using hρ.1.le) (by simp),
      (hC _ (n0 ρ hρ _ norm_one).1 (n0 ρ hρ _ norm_one).2).2.1 (by simpa using hρ.1.le) (by simp)⟩
  have rD1 := ray gD (-I) nI (by simp) fun ρ hρ =>
    ⟨dD _ (n0 ρ hρ _ nI).1 (n0 ρ hρ _ nI).2 (by simp) (by simpa using hρ.1.le),
      (hC _ (n0 ρ hρ _ nI).1 (n0 ρ hρ _ nI).2).2.2 (by simp) (by simpa using hρ.1.le)⟩
  have rD2 := ray gD 1 norm_one (by simp) fun ρ hρ =>
    ⟨dD _ (n0 ρ hρ _ norm_one).1 (n0 ρ hρ _ norm_one).2 (by simpa using hρ.1.le) (by simp),
      (hC _ (n0 ρ hρ _ norm_one).1 (n0 ρ hρ _ norm_one).2).2.2 (by simpa using hρ.1.le) (by simp)⟩
  have p3 : ∫ ρ in Ioc 0 r, (gL (ρ * I) - gU (ρ * I)) * I * φ (ρ * I) =
      (∫ ρ : ℝ in Ioc 0 r, gL (ρ * I) * φ (ρ * I) * I) -
        ∫ ρ : ℝ in Ioc 0 r, gU (ρ * I) * φ (ρ * I) * I := by
    rw [← integral_sub rL1 rU1]
    exact integral_congr_ae (Eventually.of_forall fun ρ => by ring)
  have p4 : ∫ ρ in Ioc 0 r, (gD (-(ρ * I)) - gL (-(ρ * I))) * -I * φ (-(ρ * I)) =
      (∫ ρ : ℝ in Ioc 0 r, gD (ρ * -I) * φ (ρ * -I) * -I) -
        ∫ ρ : ℝ in Ioc 0 r, gL (ρ * -I) * φ (ρ * -I) * -I := by
    rw [← integral_sub rD1 rL2]
    refine integral_congr_ae (Eventually.of_forall fun ρ => ?_)
    simp only [mul_neg]; ring
  have p5 : ∫ ρ in Ioc 0 r, (gU ρ - gD ρ) * φ ρ =
      (∫ ρ : ℝ in Ioc 0 r, gU (ρ * 1) * φ (ρ * 1) * 1) -
        ∫ ρ : ℝ in Ioc 0 r, gD (ρ * 1) * φ (ρ * 1) * 1 := by
    rw [← integral_sub rU2 rD2]
    refine integral_congr_ae (Eventually.of_forall fun ρ => ?_)
    simp only [mul_one]; ring
  have arc : ∀ (g : ℂ → ℂ) (α β : ℝ), α ≤ β →
      ∫ θ in α..β, g (r * exp (θ * I)) * φ (r * exp (θ * I)) * (r * exp (θ * I) * I) =
      ∫ θ in Ioc α β, g (r * exp (θ * I)) * (r * exp (θ * I) * I) * φ (r * exp (θ * I)) := by
    intro g α β h
    rw [intervalIntegral.integral_of_le h]
    exact integral_congr_ae (Eventually.of_forall fun θ => by ring)
  have six : bdry r gL gU gD φ =
      (∫ θ in Ioc (Real.pi / 2) (3 * Real.pi / 2),
        gL (r * exp (θ * I)) * (r * exp (θ * I) * I) * φ (r * exp (θ * I))) +
      (∫ θ in Ioc 0 (Real.pi / 2),
        gU (r * exp (θ * I)) * (r * exp (θ * I) * I) * φ (r * exp (θ * I))) +
      (∫ θ in Ioc (-(Real.pi / 2)) 0,
        gD (r * exp (θ * I)) * (r * exp (θ * I) * I) * φ (r * exp (θ * I))) +
      (∫ ρ in Ioc 0 r, (gL (ρ * I) - gU (ρ * I)) * I * φ (ρ * I)) +
      (∫ ρ in Ioc 0 r, (gD (-(ρ * I)) - gL (-(ρ * I))) * -I * φ (-(ρ * I))) +
      ∫ ρ in Ioc 0 r, (gU ρ - gD ρ) * φ ρ := by
    rw [bdry, Fin.sum_univ_six]; rfl
  rw [six, p3, p4, p5]
  simp only [sectorBdry, e0, e1, e2, e3]
  rw [arc gL _ _ (by linarith), arc gU _ _ (by linarith), arc gD _ _ (by linarith)]
  simp only [intervalIntegral.integral_of_le hr.le]
  ring

end Complex.CauchyHeine
