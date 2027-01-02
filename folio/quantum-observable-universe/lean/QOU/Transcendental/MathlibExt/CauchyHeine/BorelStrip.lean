import QOU.Transcendental.MathlibExt.CauchyHeine.PieceArcs
import QOU.Transcendental.MathlibExt.CauchyHeine.PieceUp
import QOU.Transcendental.MathlibExt.CauchyHeine.PieceRays
import QOU.Transcendental.MathlibExt.CauchyHeine.Pieces
import QOU.Transcendental.MathlibExt.CauchyHeine.HalfPlaneOfRate
import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableFar
import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableArc

/-!
# The two parts of the Borel transform that carry its singularities

One step of the chain in `FurtherSingularities.lean`.

The arcs give entire functions. The ray `−iℝ₊` gives a function on `Im ζ > −A`, and the far parts of `iℝ₊` and `ℝ₊`
are entire. What is left are the near parts of `iℝ₊` and `ℝ₊`.

Archimedean step: T3 borel_strip
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The sum of the six pieces is the sum of two Laplace integrals near `0`**, over `iℝ₊` and `ℝ₊`, up to a function
that is holomorphic for `Im ζ > −A`. The jump on `ℝ₊` may involve any function `G`, not only `L`. -/
theorem borel_strip {r A a : ℝ} {κ : ℂ} {L U D G : ℂ → ℂ} (S : Sectors r A a L U D) (haA : a ≤ A)
    (hκ : ∀ t ∈ Ioc 0 r, U t - D t = κ * exp (-(a / t)) * G (-(t : ℂ))) :
    ∃ H : ℂ → ℂ, DifferentiableOn ℂ H {ζ | -A < ζ.im} ∧ ∀ ζ ∈ Metric.ball (0 : ℂ) a,
      ∑ i, ∫ x in dom r i, wt r L U D i x * ((node r i x)⁻¹ ^ 2 * exp (ζ * (node r i x)⁻¹)) =
        -I * (∫ t in Ioc 0 (r / 2), (L (t * I) - U (t * I)) * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) +
          κ * (∫ t in Ioc 0 (r / 2), G (-(t : ℂ)) * (exp (-((a - ζ) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) + H ζ := by
  have hr := S.r_pos
  have ha := S.a_pos
  have hA := S.A_pos
  have pi := Real.pi_pos
  have P := pieces S
  have p0 : ∀ θ : ℝ, (r : ℂ) * exp (θ * I) ≠ 0 := fun θ =>
    mul_ne_zero (by exact_mod_cast hr.ne') (exp_ne_zero _)
  have pn : ∀ θ : ℝ, ‖(r : ℂ) * exp (θ * I)‖ = r := fun θ => by
    rw [norm_mul, norm_exp_ofReal_mul_I, norm_real, Real.norm_of_nonneg hr.le, mul_one]
  have pre : ∀ θ : ℝ, ((r : ℂ) * exp (θ * I)).re = r * Real.cos θ := fun θ => by
    rw [re_ofReal_mul, exp_ofReal_mul_I_re]
  have pim : ∀ θ : ℝ, ((r : ℂ) * exp (θ * I)).im = r * Real.sin θ := fun θ => by
    rw [im_ofReal_mul, exp_ofReal_mul_I_im]
  -- the arcs
  have d0 := differentiable_arc (α := Real.pi / 2) (β := 3 * Real.pi / 2) (L := L) hr (by linarith) fun θ hθ =>
    S.diffL _ (p0 θ) (pn θ).le (by
      rw [pre]; exact mul_nonpos_of_nonneg_of_nonpos hr.le (Real.cos_nonpos_of_pi_div_two_le_of_le hθ.1 (by linarith [hθ.2])))
  have d1 := differentiable_arc (α := 0) (β := Real.pi / 2) (L := U) hr (by linarith) fun θ hθ =>
    S.diffU _ (p0 θ) (pn θ).le
      (by rw [pre]; exact mul_nonneg hr.le (Real.cos_nonneg_of_mem_Icc ⟨by linarith [hθ.1], hθ.2⟩))
      (by rw [pim]; exact mul_nonneg hr.le (Real.sin_nonneg_of_nonneg_of_le_pi hθ.1 (by linarith [hθ.2])))
  have d2 := differentiable_arc (α := -(Real.pi / 2)) (β := 0) (L := D) hr (by linarith) fun θ hθ =>
    S.diffD _ (p0 θ) (pn θ).le
      (by rw [pre]; exact mul_nonneg hr.le (Real.cos_nonneg_of_mem_Icc ⟨hθ.1, by linarith [hθ.2]⟩))
      (by rw [pim]; exact mul_nonpos_of_nonneg_of_nonpos hr.le
              (Real.sin_nonpos_of_nonpos_of_neg_pi_le hθ.2 (by linarith [hθ.1])))
  -- the rays
  have rate : ∀ (g : ℝ → ℂ) (M C : ℝ), (∀ t ∈ Ioc 0 r, ‖g t‖ ≤ C * Real.exp (-(M / t))) → ∀ ε : ℝ, 0 < ε →
      ∃ C' : ℝ, ∀ t ∈ Ioc 0 r, ‖g t‖ ≤ C' * Real.exp ((ε - M) / t) := fun g M C h ε hε => by
    refine ⟨|C|, fun t ht => (h t ht).trans ?_⟩
    have t0 := ht.1
    calc _ ≤ |C| * Real.exp (-(M / t)) := mul_le_mul_of_nonneg_right (le_abs_self C) (Real.exp_pos _).le
      _ ≤ _ := by
          gcongr
          rw [← neg_div]; exact div_le_div_of_nonneg_right (by linarith) t0.le
  obtain ⟨C4, h4⟩ := S.jumpNegI
  obtain ⟨C5, h5⟩ := S.jumpPos
  have r4 := (halfPlane_of_rate (P 4).1 (rate _ A C4 fun t ht => by
    change ‖(D (-(t * I)) - L (-(t * I))) * -I‖ ≤ _
    rw [norm_mul, norm_neg, norm_I, mul_one]; exact h4 t ht)).1
  have r5 := (halfPlane_of_rate (P 5).1 (rate _ a C5 h5)).2
  have i5 : IntegrableOn (fun t : ℝ => U t - D t) (Ioc (r / 2) r) := by
    have i : IntegrableOn (fun t : ℝ => U t - D t) (Ioc 0 r) := by
      refine (P 5).2.2.1.mono' (P 5).1 (Eventually.of_forall fun t => ?_)
      change _ ≤ ‖U t - D t‖ * _
      exact le_mul_of_one_le_right (norm_nonneg _) (Real.one_le_exp (mul_nonneg ha.le (norm_nonneg _)))
    exact i.mono_set (Ioc_subset_Ioc_left (by linarith : (0 : ℝ) ≤ r / 2))
  have i3 : IntegrableOn (fun t : ℝ => (L (t * I) - U (t * I)) * I) (Ioc 0 r) := by
    refine (P 3).2.2.1.mono' (P 3).1 (Eventually.of_forall fun t => ?_)
    change _ ≤ ‖(L (t * I) - U (t * I)) * I‖ * _
    exact le_mul_of_one_le_right (norm_nonneg _) (Real.one_le_exp (mul_nonneg hA.le (norm_nonneg _)))
  have i3' : IntegrableOn (fun t : ℝ => L (t * I) - U (t * I)) (Ioc (r / 2) r) := by
    have := (i3.mono_set (Ioc_subset_Ioc_left (by linarith : (0 : ℝ) ≤ r / 2))).mul_const (-I)
    refine this.congr (Eventually.of_forall fun t => ?_)
    simp only
    rw [mul_assoc, mul_neg, I_mul_I, neg_neg, mul_one]
  have far := differentiable_far (by linarith : 0 < r / 2) i3'
  obtain ⟨F0, hF0, d0'⟩ : ∃ F : ℂ → ℂ, (∀ η : ℂ, F η = ∫ θ in (Real.pi / 2)..(3 * Real.pi / 2), L (r * exp (θ * I)) *
      ((r * exp (θ * I))⁻¹ ^ 2 * exp (η * (r * exp (θ * I))⁻¹)) * (r * exp (θ * I) * I)) ∧ Differentiable ℂ F :=
    ⟨_, fun _ => rfl, d0⟩
  obtain ⟨F1, hF1, d1'⟩ : ∃ F : ℂ → ℂ, (∀ η : ℂ, F η = ∫ θ in (0 : ℝ)..(Real.pi / 2), U (r * exp (θ * I)) *
      ((r * exp (θ * I))⁻¹ ^ 2 * exp (η * (r * exp (θ * I))⁻¹)) * (r * exp (θ * I) * I)) ∧ Differentiable ℂ F :=
    ⟨_, fun _ => rfl, d1⟩
  obtain ⟨F2, hF2, d2'⟩ : ∃ F : ℂ → ℂ, (∀ η : ℂ, F η = ∫ θ in (-(Real.pi / 2))..(0 : ℝ), D (r * exp (θ * I)) *
      ((r * exp (θ * I))⁻¹ ^ 2 * exp (η * (r * exp (θ * I))⁻¹)) * (r * exp (θ * I) * I)) ∧ Differentiable ℂ F :=
    ⟨_, fun _ => rfl, d2⟩
  obtain ⟨F3, hF3, far'⟩ : ∃ F : ℂ → ℂ, (∀ δ : ℂ, F δ = ∫ t in Ioc (r / 2) r, (L (t * I) - U (t * I)) *
      (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) ∧ Differentiable ℂ F := ⟨_, fun _ => rfl, far⟩
  obtain ⟨F4, hF4, r4'⟩ : ∃ F : ℂ → ℂ, (∀ δ : ℂ, F δ = ∫ t in Ioc 0 r, wt r L U D 4 t *
      (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) ∧ DifferentiableOn ℂ F {δ | -A < δ.re} := ⟨_, fun _ => rfl, r4⟩
  obtain ⟨F5, hF5, d5'⟩ : ∃ F : ℂ → ℂ, (∀ δ : ℂ, F δ = ∫ t in Ioc (r / 2) r, (U t - D t) *
      (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) ∧ Differentiable ℂ F :=
    ⟨_, fun _ => rfl, differentiable_far (by linarith : 0 < r / 2) i5⟩
  refine ⟨fun ζ => F0 ζ + F1 ζ + F2 ζ - I * F3 (I * ζ) + F5 (-ζ) - F4 (-I * ζ), ?_, fun ζ hζ => ?_⟩
  · have a1 := (((d0'.add d1').add d2').sub ((far'.comp (f := fun ζ : ℂ => I * ζ) (by fun_prop)).const_mul I)).add
      (d5'.comp (f := fun ζ : ℂ => -ζ) (by fun_prop))
    refine a1.differentiableOn.sub (r4'.comp (by fun_prop) fun ζ hζ => ?_)
    have : -A < ζ.im := hζ
    simpa using this
  · obtain ⟨e0, e1, e2⟩ := piece_arcs (r := r) L U D ζ
    obtain ⟨e4, e5⟩ := piece_rays (r := r) L U D ζ
    have zr : -a < (-ζ).re := by
      have := (abs_re_le_norm ζ).trans_lt (mem_ball_zero_iff.1 hζ)
      rw [neg_re]; linarith [le_abs_self ζ.re]
    have near : ∫ t in Ioc 0 (r / 2), wt r L U D 5 t * (exp (-(-ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        κ * ∫ t in Ioc 0 (r / 2), G (-(t : ℂ)) * (exp (-((a - ζ) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := by
      rw [← integral_const_mul]
      refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
      change (U t - D t) * _ = _
      rw [hκ t ⟨ht.1, by linarith [ht.2]⟩, show -((a - ζ) * (t : ℂ)⁻¹) = -(a / t) + -(-ζ * (t : ℂ)⁻¹) by
        rw [div_eq_mul_inv]; ring, Complex.exp_add]
      ring
    have split : ∫ t in Ioc 0 r, wt r L U D 5 t * (exp (-(-ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        κ * (∫ t in Ioc 0 (r / 2), G (-(t : ℂ)) * (exp (-((a - ζ) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) + F5 (-ζ) := by
      rw [← near, hF5, ← Ioc_union_Ioc_eq_Ioc (by linarith : (0 : ℝ) ≤ r / 2) (by linarith : r / 2 ≤ r)]
      have w := r5 (-ζ) zr
      exact setIntegral_union (Ioc_disjoint_Ioc_of_le le_rfl) measurableSet_Ioc
        (w.mono_set (Ioc_subset_Ioc_right (by linarith))) (w.mono_set (Ioc_subset_Ioc_left (by linarith)))
    rw [Fin.sum_univ_six, e0, e1, e2, piece_up S ((mem_ball_zero_iff.1 hζ).trans_le haA), e4, e5, split, ← hF0, ← hF1,
      ← hF2, ← hF3, ← hF4]
    ring

end Complex.CauchyHeine
