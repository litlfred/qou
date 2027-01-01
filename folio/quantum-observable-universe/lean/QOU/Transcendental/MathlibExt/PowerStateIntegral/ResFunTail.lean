import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResFunStep
import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerSubOne
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2Le

/-!
# The decay of the residues other than the first

One step of `PowerStateIntegral.lean`.

Along the antidiagonal the two arguments `X` tend to `0` geometrically. The exponential in `s` grows by a factor as near to `1` as we like on a small circle, and Cauchy's estimate gives the coefficient.

Archimedean step: T3 resFun_tail
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add)

/-- The coefficient of `resFun − powNumer` is `o(20⁻ᵏ)` along `ζ + k(b⁻¹ − b)`. -/
theorem resFun_tail {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im)
    (r1 : 20 * ‖e (b ^ 2)‖ < 1) (r2 : 20 * ‖e (-1 / b ^ 2)‖ < 1) (ζ : ℂ) :
    Tendsto (fun k : ℕ => (20 : ℝ) ^ k * ‖coef2 (powNumer A D b (ζ + k * (b⁻¹ - b))) -
      coef2 (resFun A D b (ζ + k * (b⁻¹ - b)))‖) atTop (𝓝 0) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  obtain ⟨hq, hq'⟩ := QOU.QCalculus.GaroufalidisWheelerFigureEight.norm_q_lt hb hi
  have ec : Continuous e := by unfold e; fun_prop
  have ed : Differentiable ℂ e := by unfold e; fun_prop
  have e0 : e 0 = 1 := by simp [e]
  have pow : ∀ (k : ℕ) x, e x ^ k = e (k * x) := fun k x => by unfold e; rw [← exp_nat_mul]; congr 1; ring
  have nat : ∀ k : ℕ, e k = 1 := fun k => by
    unfold e; exact exp_eq_one_iff.2 ⟨k, by push_cast; ring⟩
  have natn : ∀ k : ℕ, e (-k) = 1 := fun k => by
    have : e (-k) * e k = 1 := by rw [← e_add, neg_add_cancel, e0]
    rwa [nat, mul_one] at this
  obtain ⟨R, hR⟩ : ∃ R, R = 1 + ‖e (-(ζ * b))‖ + ‖e (-(ζ * b⁻¹))‖ := ⟨_, rfl⟩
  have R0 : 0 < R := by rw [hR]; positivity
  obtain ⟨ρ1, ρ10, C1, C10, D1, B1⟩ := resSer_sub_one hD hq R0
  obtain ⟨ρ2, ρ20, C2, C20, D2, B2⟩ := resSer_sub_one hA hq' R0
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = max ‖e (b ^ 2)‖ ‖e (-1 / b ^ 2)‖ := ⟨_, rfl⟩
  have ρ0 : 0 < ρ := hρ ▸ lt_max_of_lt_left (norm_pos_iff.2 (exp_ne_zero _))
  have ρ1' : 20 * ρ < 1 := by rw [hρ]; rcases max_choice ‖e (b ^ 2)‖ ‖e (-1 / b ^ 2)‖ with h | h <;> rw [h] <;> assumption
  -- a small circle
  have h1 : AnalyticAt ℂ (regExtension b) 0 :=
    AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => regExtension p.1 p.2) (f := fun w => (b, w))
      (regExtension_analyticAt hb (by simpa using hb) (by simpa using hbi))
      (analyticAt_const.prod analyticAt_id)
  have aN : AnalyticAt ℂ (powNumer A D b ζ) 0 :=
    ((h1.pow _).mul (Differentiable.analyticAt (by fun_prop) 0)).mul (Differentiable.analyticAt (by fun_prop) 0)
  have aNk : ∀ ξ, AnalyticAt ℂ (powNumer A D b ξ) 0 := fun ξ =>
    ((h1.pow _).mul (Differentiable.analyticAt (by fun_prop) 0)).mul (Differentiable.analyticAt (by fun_prop) 0)
  have ev : ∀ᶠ s in 𝓝 (0 : ℂ), (e (-(s * b)) ∈ Metric.ball (1 : ℂ) ρ1 ∧ e (s * b⁻¹) ∈ Metric.ball (1 : ℂ) ρ2) ∧
      (20 * ρ * ‖e (s * (b⁻¹ - b))‖ < (20 * ρ + 1) / 2 ∧ ‖powNumer A D b ζ s‖ < ‖powNumer A D b ζ 0‖ + 1) ∧
        AnalyticAt ℂ (powNumer A D b ζ) s := by
    have c1 : ContinuousAt (fun s : ℂ => e (-(s * b))) 0 := (ec.comp (by fun_prop)).continuousAt
    have c2 : ContinuousAt (fun s : ℂ => e (s * b⁻¹)) 0 := (ec.comp (by fun_prop)).continuousAt
    have c3 : ContinuousAt (fun s : ℂ => 20 * ρ * ‖e (s * (b⁻¹ - b))‖) 0 :=
      (continuous_const.mul (ec.comp (by fun_prop)).norm).continuousAt
    have c4 : ContinuousAt (fun s : ℂ => ‖powNumer A D b ζ s‖) 0 := aN.continuousAt.norm
    refine ((c1.eventually_mem ?_).and (c2.eventually_mem ?_)).and
      (((c3.eventually_lt continuousAt_const ?_).and (c4.eventually_lt continuousAt_const (lt_add_one _))).and
        aN.eventually_analyticAt)
    · simpa [e0] using Metric.ball_mem_nhds (1 : ℂ) ρ10
    · simpa [e0] using Metric.ball_mem_nhds (1 : ℂ) ρ20
    · simp only [zero_mul, e0, norm_one, mul_one]; linarith
  obtain ⟨δ, δ0, hδ⟩ := Metric.eventually_nhds_iff_ball.1 ev
  have an : ∀ ξ, AnalyticAt ℂ (resFun A D b ξ) 0 :=
    (coef2_resFun_step hAD hA hD hb hi (Or.inl rfl : b = b ∨ b = b⁻¹) ζ).1
  -- the arguments and the numerator along the antidiagonal
  have X1 : ∀ k : ℕ, e (-((ζ + k * (b⁻¹ - b)) * b)) = e (-(ζ * b)) * e (b ^ 2) ^ k := fun k => by
    rw [pow, ← e_add, show -((ζ + k * (b⁻¹ - b)) * b) = -(ζ * b) + k * b ^ 2 + -(k : ℂ) by field_simp; ring, e_add _ (-(k : ℂ)),
      natn, mul_one]
  have X2 : ∀ k : ℕ, e (-((ζ + k * (b⁻¹ - b)) * b⁻¹)) = e (-(ζ * b⁻¹)) * e (-1 / b ^ 2) ^ k := fun k => by
    rw [pow, ← e_add, show -((ζ + k * (b⁻¹ - b)) * b⁻¹) = -(ζ * b⁻¹) + k * (-1 / b ^ 2) + (k : ℂ) by field_simp; ring,
      e_add _ (k : ℂ), nat, mul_one]
  have Nk : ∀ (k : ℕ) s, powNumer A D b (ζ + k * (b⁻¹ - b)) s = powNumer A D b ζ s * e (s * (b⁻¹ - b)) ^ k := fun k s => by
    have : exp (2 * Real.pi * I * (ζ + k * (b⁻¹ - b)) * s) = exp (2 * Real.pi * I * ζ * s) * e (s * (b⁻¹ - b)) ^ k := by
      unfold e; rw [← exp_nat_mul, ← exp_add]; congr 1; ring
    unfold powNumer; rw [this]; ring
  have ρk : ∀ k : ℕ, ρ ^ k ≤ 1 := fun k => pow_le_one₀ ρ0.le (by linarith)
  have Y1 : ∀ k : ℕ, ‖e (-(ζ * b)) * e (b ^ 2) ^ k‖ ≤ R * ρ ^ k := fun k => by
    rw [norm_mul, norm_pow]
    exact mul_le_mul (by rw [hR]; linarith [norm_nonneg (e (-(ζ * b⁻¹)))])
      (pow_le_pow_left₀ (norm_nonneg _) (hρ ▸ le_max_left _ _) k) (by positivity) R0.le
  have Y2 : ∀ k : ℕ, ‖e (-(ζ * b⁻¹)) * e (-1 / b ^ 2) ^ k‖ ≤ R * ρ ^ k := fun k => by
    rw [norm_mul, norm_pow]
    exact mul_le_mul (by rw [hR]; linarith [norm_nonneg (e (-(ζ * b)))])
      (pow_le_pow_left₀ (norm_nonneg _) (hρ ▸ le_max_right _ _) k) (by positivity) R0.le
  obtain ⟨K, hK⟩ : ∃ K, K = (‖powNumer A D b ζ 0‖ + 1) * (C1 * R + C2 * R + C1 * R * (C2 * R)) := ⟨_, rfl⟩
  have K0 : 0 ≤ K := by rw [hK]; positivity
  have bd : ∀ (k : ℕ), ∀ s ∈ Metric.ball (0 : ℂ) δ, ‖powNumer A D b (ζ + k * (b⁻¹ - b)) s +
      -1 * resFun A D b (ζ + k * (b⁻¹ - b)) s‖ ≤ K * (((20 * ρ + 1) / 2) ^ k / 20 ^ k) := by
    intro k s hs
    obtain ⟨⟨m1, m2⟩, ⟨m3, m4⟩, -⟩ := hδ s hs
    have t1 := B1 _ _ ((Y1 k).trans (mul_le_of_le_one_right R0.le (ρk k))) m1
    have t2 := B2 _ _ ((Y2 k).trans (mul_le_of_le_one_right R0.le (ρk k))) m2
    rw [resFun, X1, X2, Nk]
    generalize resSer D (e (b ^ 2)) (e (-(ζ * b)) * e (b ^ 2) ^ k) (e (-(s * b))) = T1 at *
    generalize resSer A (e (-1 / b ^ 2)) (e (-(ζ * b⁻¹)) * e (-1 / b ^ 2) ^ k) (e (s * b⁻¹)) = T2 at *
    have t1' : ‖T1 - 1‖ ≤ C1 * R * ρ ^ k := t1.trans (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (Y1 k) C10)
    have t2' : ‖T2 - 1‖ ≤ C2 * R * ρ ^ k := t2.trans (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (Y2 k) C20)
    have fac : powNumer A D b ζ s * e (s * (b⁻¹ - b)) ^ k + -1 * (powNumer A D b ζ s * e (s * (b⁻¹ - b)) ^ k * T1 * T2) =
        -(powNumer A D b ζ s * e (s * (b⁻¹ - b)) ^ k * ((T1 - 1) + (T2 - 1) + (T1 - 1) * (T2 - 1))) := by ring
    have p0 : 0 ≤ ρ ^ k := by positivity
    have q1 : 0 ≤ C1 * R := by positivity
    have q2 : 0 ≤ C2 * R := by positivity
    have nT : ‖(T1 - 1) + (T2 - 1) + (T1 - 1) * (T2 - 1)‖ ≤ (C1 * R + C2 * R + C1 * R * (C2 * R)) * ρ ^ k := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul]
      have a1 := norm_add_le (T1 - 1) (T2 - 1)
      have a2 : ‖T1 - 1‖ * ‖T2 - 1‖ ≤ C1 * R * ρ ^ k * (C2 * R) :=
        mul_le_mul t1' (t2'.trans (mul_le_of_le_one_right q2 (ρk k))) (norm_nonneg _) (by positivity)
      linarith
    rw [fac, norm_neg, norm_mul, norm_mul, norm_pow]
    have ek : ‖e (s * (b⁻¹ - b))‖ ^ k * ρ ^ k ≤ ((20 * ρ + 1) / 2) ^ k / 20 ^ k := by
      rw [← mul_pow, ← div_pow]
      refine pow_le_pow_left₀ (by positivity) ?_ k
      rw [le_div_iff₀ (by norm_num)]
      linarith
    calc _ ≤ (‖powNumer A D b ζ 0‖ + 1) * ‖e (s * (b⁻¹ - b))‖ ^ k *
          ((C1 * R + C2 * R + C1 * R * (C2 * R)) * ρ ^ k) := by gcongr
      _ = K * (‖e (s * (b⁻¹ - b))‖ ^ k * ρ ^ k) := by rw [hK]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left ek K0
  have cau : ∀ k : ℕ, (20 : ℝ) ^ k * ‖coef2 (powNumer A D b (ζ + k * (b⁻¹ - b))) -
      coef2 (resFun A D b (ζ + k * (b⁻¹ - b)))‖ ≤ 8 * K / δ ^ 2 * ((20 * ρ + 1) / 2) ^ k := by
    intro k
    have lin := coef2_add_mul (-1) (aNk (ζ + k * (b⁻¹ - b))) (an (ζ + k * (b⁻¹ - b)))
    rw [show coef2 (powNumer A D b (ζ + k * (b⁻¹ - b))) - coef2 (resFun A D b (ζ + k * (b⁻¹ - b))) =
      coef2 (powNumer A D b (ζ + k * (b⁻¹ - b))) + -1 * coef2 (resFun A D b (ζ + k * (b⁻¹ - b))) by ring, ← lin]
    have dN : DifferentiableOn ℂ (powNumer A D b (ζ + k * (b⁻¹ - b))) (Metric.ball 0 δ) := fun s hs =>
      (((hδ s hs).2.2.differentiableAt.fun_mul ((ed.comp (by fun_prop :
        Differentiable ℂ fun s : ℂ => s * (b⁻¹ - b)) s).fun_pow k)).congr_of_eventuallyEq
          (Eventually.of_forall (Nk k))).differentiableWithinAt
    have dT1 := (D1 (e (-((ζ + k * (b⁻¹ - b)) * b)))).comp (f := fun s => e (-(s * b)))
      (ed.comp (by fun_prop : Differentiable ℂ fun s : ℂ => -(s * b))).differentiableOn fun s hs => (hδ s hs).1.1
    have dT2 := (D2 (e (-((ζ + k * (b⁻¹ - b)) * b⁻¹)))).comp (f := fun s => e (s * b⁻¹))
      (ed.comp (by fun_prop : Differentiable ℂ fun s : ℂ => s * b⁻¹)).differentiableOn fun s hs => (hδ s hs).1.2
    have dall := dN.fun_add (((dN.fun_mul dT1).fun_mul dT2).const_mul (-1))
    refine (mul_le_mul_of_nonneg_left (coef2_le δ0 dall (bd k)) (by positivity)).trans_eq ?_
    field_simp
  have t : Tendsto (fun k : ℕ => 8 * K / δ ^ 2 * ((20 * ρ + 1) / 2) ^ k) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) (by linarith : (20 * ρ + 1) / 2 < 1)).const_mul (8 * K / δ ^ 2)
  exact squeeze_zero (fun k => by positivity) cau t

end Complex.Faddeev
