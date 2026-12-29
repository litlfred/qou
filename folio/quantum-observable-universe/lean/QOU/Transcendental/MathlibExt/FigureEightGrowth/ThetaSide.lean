import QOU.Transcendental.MathlibExt.FigureEightGrowth.ThetaSide.XiOfNormSq

/-!
# The interpolation on the side where the product is not small

The bound of `ThetaBound` is used where `Re w ≥ u`, and `1 + e^{λ s}` is bounded below.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 interp_half_le
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwo_one continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- the bound for `u ≤ Re w`, where the theta transformation is used -/
theorem interp_half_le (hu : 0 < u) {ε : ℝ} (hε : 0 < ε) : ∀ᶠ N : ℕ in atTop, ∀ (w α : ℂ) (Q : ℝ),
    u ≤ w.re → exp α = exp (w - u) →
    (∀ n : ℤ, ((α + Real.pi * I * (1 - 2 * n)) ^ 2 * conj (xiOf u)).re ≤
      Q - 4 * Real.pi ^ 2 * u * ((n : ℝ) ^ 2 - |(n : ℝ)|)) →
    ‖interp u (xiOf u / N) (w - xiOf u / N / 2)‖ ≤ Real.exp (N / ‖xiOf u‖ ^ 2 *
      (Q / 2 + ((u * w + cLiTwo (exp (-w - u)) + cLiTwo (exp (u - w)) + Real.pi ^ 2 / 6) *
        conj (xiOf u)).re + ε)) := by
  have hξ : 0 < (xiOf u).re := by simpa using hu
  have hp := xiOf_norm_pos hu
  obtain ⟨C, hC, h⟩ := qPochInf_half_asymp hξ
  obtain ⟨D, hD, hT⟩ := norm_triple_le hξ
  have hq : 0 < 1 - Real.exp (-u) := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 hu))
  -- the dilogarithm near 1
  have hlim : Tendsto (fun N : ℕ => cLiTwo (exp (-(xiOf u / N / 2)))) atTop (𝓝 (cLiTwo 1)) := by
    have h1 : Tendsto (fun N : ℕ => exp (-(xiOf u / N / 2))) atTop (𝓝 1) := by
      have h2 : Tendsto (fun N : ℕ => -(xiOf u / N / 2)) atTop (𝓝 0) := by
        have h3 := (Complex.continuous_ofReal.tendsto _).comp
            (tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ))
        have h4 := ((h3.mul_const (xiOf u)).div_const 2).neg
        rw [Complex.ofReal_zero, zero_mul, zero_div, neg_zero] at h4
        refine h4.congr fun N => ?_
        simp only [Function.comp]; push_cast; ring
      simpa [Function.comp_def] using (Complex.continuous_exp.tendsto 0).comp h2
    refine ((continuousOn_cLiTwo_closedBall 1 (by simp)).tendsto).comp
      (tendsto_nhdsWithin_iff.2 ⟨h1, ?_⟩)
    filter_upwards [eventually_gt_atTop 0] with N hN
    have hN' : (0 : ℝ) < N := by exact_mod_cast hN
    rw [mem_closedBall_zero_iff, norm_exp, Real.exp_le_one_iff]
    have : (-(xiOf u / N / 2)).re = -(u / N / 2) := by
      have : -(xiOf u / N / 2) = ((-(1 / N / 2) : ℝ) : ℂ) * xiOf u := by push_cast; ring
      rw [this, Complex.re_ofReal_mul]; simp; ring
    rw [this]
    have : 0 < u / N / 2 := by positivity
    linarith
  have hlim2 : Tendsto (fun N : ℕ => (cLiTwo (exp (-(xiOf u / N / 2))) * conj (xiOf u)).re) atTop
      (𝓝 ((Real.pi ^ 2 / 6 * conj (xiOf u) : ℂ)).re) := by
    have := (Complex.continuous_re.tendsto _).comp (hlim.mul_const (conj (xiOf u)))
    rw [cLiTwo_one] at this
    push_cast at this; exact this
  have hev1 := hlim2.eventually (eventually_lt_nhds (lt_add_of_pos_right _ (half_pos hε)))
  have hev2 : ∀ᶠ N : ℕ in atTop, D * Real.exp (3 * C) / (1 - Real.exp (-u)) * N ≤
      Real.exp (N / ‖xiOf u‖ ^ 2 * (ε / 2)) := by
    have hb : 0 < ε / 2 / ‖xiOf u‖ ^ 2 := by positivity
    have h1 := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp
      ((tendsto_natCast_atTop_atTop (R := ℝ)).const_mul_atTop hb)
    have h2 := h1.const_mul (D * Real.exp (3 * C) / (1 - Real.exp (-u)) / (ε / 2 / ‖xiOf u‖ ^ 2))
    rw [mul_zero] at h2
    filter_upwards [h2.eventually (eventually_lt_nhds one_pos)] with N hN
    simp only [Function.comp, pow_one] at hN
    have e : N / ‖xiOf u‖ ^ 2 * (ε / 2) = ε / 2 / ‖xiOf u‖ ^ 2 * N := by ring
    rw [e]
    have h3 := mul_lt_mul_of_pos_right hN (Real.exp_pos (ε / 2 / ‖xiOf u‖ ^ 2 * N))
    rw [one_mul] at h3
    refine le_of_eq_of_le ?_ h3.le
    have h4 : Real.exp (-(ε / 2 / ‖xiOf u‖ ^ 2 * N)) * Real.exp (ε / 2 / ‖xiOf u‖ ^ 2 * N) = 1 := by
      rw [← Real.exp_add]; simp
    have h5 : ∀ A b n E F : ℝ, b ≠ 0 → E * F = 1 → A * n = A / b * (b * n * E) * F := by
      intro A b n E F h6 h7
      rw [show A / b * (b * n * E) * F = (A / b * b) * n * (E * F) by ring, h7,
        div_mul_cancel₀ _ h6, mul_one]
    exact h5 _ _ _ _ _ hb.ne' h4
  filter_upwards [hev1, hev2, eventually_gt_atTop 0] with N h1 h2 hN w α Q hw hα hQ
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hT := hT N hN α Q (by simpa using hQ)
  have hαi : exp (-α) = exp (u - w) := by
    rw [Complex.exp_neg, hα, ← Complex.exp_neg]; congr 1; ring
  rw [hα, hαi] at hT
  have hn2 : ‖exp (u - w)‖ ≤ 1 := by rw [norm_exp, Real.exp_le_one_iff]; simp; linarith
  have hn3 : ‖exp (-w - u)‖ ≤ 1 := by rw [norm_exp, Real.exp_le_one_iff]; simp; linarith
  have hn4 : ‖exp (-(xiOf u / N / 2))‖ ≤ 1 := by
    rw [norm_exp, Real.exp_le_one_iff]
    have : -(xiOf u / N / 2) = ((-(1 / N / 2) : ℝ) : ℂ) * xiOf u := by push_cast; ring
    rw [this, Complex.re_ofReal_mul, xiOf_re]
    have : 0 < 1 / (N : ℝ) / 2 * u := by positivity
    linarith
  obtain ⟨r2, e2, b2, -⟩ := h N hN _ hn2
  obtain ⟨r3, e3, b3, -⟩ := h N hN _ hn3
  obtain ⟨r4, e4, b4, -⟩ := h N hN _ hn4
  have e4' : exp (-(xiOf u / N / 2)) * exp (-(xiOf u / N / 2)) = exp (-(xiOf u / N)) := by
    rw [← Complex.exp_add]; congr 1; ring
  rw [e4'] at e4
  set hh := xiOf u / N with hhd
  have h0 : hh ≠ 0 := div_ne_zero (norm_pos_iff.1 hp) (by exact_mod_cast hN.ne')
  rw [e2, e4, norm_mul, norm_mul] at hT
  have a1 : exp (w - hh / 2 - u) = exp (w - u) * exp (-(hh / 2)) := by
    rw [← Complex.exp_add]; congr 1; ring
  have a2 : exp (-(w - hh / 2) - u - hh) = exp (-w - u) * exp (-(hh / 2)) := by
    rw [← Complex.exp_add]; congr 1; ring
  unfold interp
  rw [a1, a2, e3]
  set X := qPochInf (exp (w - u) * exp (-(hh / 2))) (exp (-hh)) with hX
  have R : ∀ z r : ℂ, ‖exp (-(z / hh) - r)‖ = Real.exp (-(N / ‖xiOf u‖ ^ 2 *
      (z * conj (xiOf u)).re) - r.re) := by
    intro z r
    rw [norm_exp, Complex.sub_re, Complex.neg_re, hhd, re_div_natCast_div]
  rw [R, R] at hT
  have hr : ∀ {r : ℂ}, ‖r‖ ≤ C → -C ≤ r.re ∧ r.re ≤ C := fun {r} hr =>
    abs_le.1 ((abs_re_le_norm r).trans hr)
  have hX2 : ‖X‖ ≤ D * N * Real.exp (N / ‖xiOf u‖ ^ 2 * (Q / 2)) *
      Real.exp (N / ‖xiOf u‖ ^ 2 * (cLiTwo (exp (u - w)) * conj (xiOf u)).re + r2.re) *
      Real.exp (N / ‖xiOf u‖ ^ 2 * (cLiTwo (exp (-(hh / 2))) * conj (xiOf u)).re + r4.re) := by
    refine le_of_mul_le_mul_right
        (a := Real.exp (-(N / ‖xiOf u‖ ^ 2 * (cLiTwo (exp (u - w)) * conj (xiOf u)).re) - r2.re) *
      Real.exp (-(N / ‖xiOf u‖ ^ 2 * (cLiTwo (exp (-(hh / 2))) * conj (xiOf u)).re) - r4.re)) ?_
          (by positivity)
    rw [← mul_assoc]
    refine hT.trans (le_of_eq ?_)
    have k : ∀ A B p q : ℝ, A = A * Real.exp (p + B) * Real.exp q * Real.exp (-p - B) * Real.exp
        (-q) := by
      intro A B p q
      rw [mul_assoc, mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
      ring_nf; simp
    have := k (D * N * Real.exp (N / ‖xiOf u‖ ^ 2 * (Q / 2))) r2.re
      (N / ‖xiOf u‖ ^ 2 * (cLiTwo (exp (u - w)) * conj (xiOf u)).re)
      (N / ‖xiOf u‖ ^ 2 * (cLiTwo (exp (-(hh / 2))) * conj (xiOf u)).re + r4.re)
    rw [neg_add'] at this
    rw [← mul_assoc]; exact this
  have hD1 : ‖(1 - exp (-u) : ℂ)‖ = 1 - Real.exp (-u) := by
    rw [← Complex.ofReal_neg, ← Complex.ofReal_exp, ← Complex.ofReal_one, ← Complex.ofReal_sub,
      Complex.norm_real, Real.norm_of_nonneg hq.le]
  have hE : ‖exp (u * (w - hh / 2) / hh)‖ ≤ Real.exp (N / ‖xiOf u‖ ^ 2 *
      ((u * w) * conj (xiOf u)).re) := by
    have : u * (w - hh / 2) / hh = (u * w) / hh - ((u / 2 : ℝ) : ℂ) := by push_cast; field_simp
    rw [this, norm_exp, Complex.sub_re, Complex.ofReal_re, hhd, re_div_natCast_div]
    exact Real.exp_le_exp.2 (by linarith)
  rw [norm_div, norm_mul, norm_mul, hD1, R, div_le_iff₀ (by positivity)]
  refine (mul_le_mul hE hX2 (norm_nonneg _) (by positivity)).trans ?_
  have hκ : 0 ≤ N / ‖xiOf u‖ ^ 2 := by positivity
  have h1' := mul_le_mul_of_nonneg_left h1.le hκ
  have h2' : D * N * Real.exp (3 * C) ≤ Real.exp (N / ‖xiOf u‖ ^ 2 * (ε / 2)) *
      (1 - Real.exp (-u)) := by
    rw [← div_le_iff₀ hq]; refine le_of_eq_of_le ?_ h2; ring
  have E1 : ∀ a b c d e : ℝ, Real.exp a * (D * N * Real.exp b * Real.exp c * Real.exp d) =
      D * N * Real.exp (3 * C) * Real.exp (a + b + c + d - 3 * C) := by
    intro a b c d _
    rw [show D * N * Real.exp (3 * C) * Real.exp (a + b + c + d - 3 * C) =
      D * N * (Real.exp (3 * C) * Real.exp (a + b + c + d - 3 * C)) by ring, ← Real.exp_add,
      show 3 * C + (a + b + c + d - 3 * C) = a + b + c + d by ring, Real.exp_add, Real.exp_add,
      Real.exp_add]
    ring
  rw [E1 _ _ _ _ 0]
  refine (mul_le_mul_of_nonneg_right h2' (Real.exp_pos _).le).trans ?_
  rw [mul_right_comm, ← Real.exp_add, mul_comm (Real.exp _), mul_comm (Real.exp _),
    mul_assoc (1 - Real.exp (-u)), ← Real.exp_add]
  refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) hq.le
  have g2 := (hr b2).2
  have g3 := (hr b3).2
  have g4 := (hr b4).2
  have s1 : ((u * w + cLiTwo (exp (-w - u)) + cLiTwo (exp (u - w)) + Real.pi ^ 2 / 6) *
      conj (xiOf u)).re =
    ((u * w) * conj (xiOf u)).re + (cLiTwo (exp (-w - u)) * conj (xiOf u)).re +
      (cLiTwo (exp (u - w)) * conj (xiOf u)).re + ((Real.pi ^ 2 / 6 : ℂ) * conj (xiOf u)).re := by
    simp only [add_mul, Complex.add_re]
  rw [s1]
  rw [mul_add] at h1'
  simp only [mul_add]
  linarith

end MathlibExt.FigureEightGrowth
