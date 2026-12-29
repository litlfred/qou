import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineEqArc

/-!
# State integrals with a triple pole, as sums of residues

-- Ref: [garoufalidis-gu-marino2023peacock].

For `A + D = 3` and `A, D ≥ 1` the integrand is `φ_b(w)³ e^{−Aπi(w² − Qw)} e^{2πiζw}`, with `Q = b + b⁻¹`. The knot
`5₂` is `(A, D) = (2, 1)`, and `(1, 2)` is its mirror image.

`powLine_eq` says that the integral over a line to the right of `0` is the sum of all residues to its left. All poles
have order three, so each residue is a second Taylor coefficient. The sum over the lattice of poles is one second
Taylor coefficient, of the product `resFun` of two `q`-series.

*Why.* The integral and the sum of residues satisfy the same two difference equations of order three in `ζ`, with
steps `b` and `b⁻¹` (`PowLineStep`, `ResFunStep`). For `|b| = 1` and `b` near `e^{πi/4}` the difference of the two
decays along `ζ + k(b⁻¹ − b)` faster than the recurrence allows, so it vanishes (`PowLineEqNear`). The identity theorem
in `ζ` gives the whole strip (`PowLineEqArc`), and the identity theorem in `b` along a curve in the strip gives the
quadrant `Re b, Im b > 0` (this file).

`Coef2ResFunEq` writes the second Taylor coefficient as a bilinear expression in the two times three series
`jetZero`, `serOne`, `serTwo`. The Gaussian contributes a constant, and it cancels against the anomaly of the
Eisenstein series of weight two (`EisensteinS`).

Archimedean step: T3 powLine_eq
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e)
open QOU.QCalculus.GaroufalidisWheelerFigureEight (NearI)

/-- **The state integral as a series.** For `Re b, Im b > 0` the integral over a line in `0 < Re w < Re b, Re b⁻¹` is
the sum of the residues on the left. -/
theorem powLine_eq {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {b ζ : ℂ} (hr : 0 < b.re) (hi : 0 < b.im)
    {h : ℝ} (h0 : 0 < h) (h1 : h < b.re) (h2 : h < b⁻¹.re) (hζ : InStrip A D h b ζ) :
    powLine A D h b ζ = 2 * Real.pi * coef2 (resFun A D b ζ) := by
  have A1 : (0 : ℝ) < A := by exact_mod_cast Nat.pos_of_ne_zero hA
  have D1 : (0 : ℝ) < D := by exact_mod_cast Nat.pos_of_ne_zero hD
  have pos : ∀ {t : ℂ}, 0 < t.re → 0 < t⁻¹.re := fun {t} ht => by
    have t0 : t ≠ 0 := by rintro rfl; simp at ht
    rw [inv_re]; have := normSq_pos.2 t0; positivity
  -- independence of the line
  have ind : ∀ {t z : ℂ} {h h' : ℝ}, 0 < t.re → 0 < h → h < t.re → h < t⁻¹.re → InStrip A D h t z →
      0 < h' → h' < t.re → h' < t⁻¹.re → InStrip A D h' t z → powLine A D h t z = powLine A D h' t z := by
    intro t z h h' ht a1 a2 a3 a4 b1 b2 b3 b4
    have m : 0 < min t.re t⁻¹.re := lt_min ht (pos ht)
    have m1 := min_le_left t.re t⁻¹.re
    have m2 := min_le_right t.re t⁻¹.re
    have e1 := powLine_sub hAD ht (h₀ := -(min t.re t⁻¹.re / 2)) (by linarith) a1 (by linarith) (by linarith) a2 a3 a4
    have e2 := powLine_sub hAD ht (h₀ := -(min t.re t⁻¹.re / 2)) (by linarith) b1 (by linarith) (by linarith) b2 b3 b4
    linear_combination e1 - e2
  have hQ : 0 < (b + b⁻¹).re := by rw [add_re]; exact add_pos hr (pos hr)
  obtain ⟨c, hc⟩ : ∃ c : ℝ, c = ζ.re / (b + b⁻¹).re := ⟨_, rfl⟩
  obtain ⟨y, hy⟩ : ∃ y : ℝ, y = ζ.im - c * (b + b⁻¹).im := ⟨_, rfl⟩
  have cQ : c * (b + b⁻¹).re = ζ.re := by rw [hc]; exact div_mul_cancel₀ _ hQ.ne'
  obtain ⟨Z, hZ⟩ : ∃ Z : ℂ → ℂ, Z = fun t => c * (t + t⁻¹) + y * I := ⟨_, rfl⟩
  have Zr : ∀ t, (Z t).re = c * (t + t⁻¹).re := fun t => by
    rw [hZ]; simp only [add_re, mul_re, ofReal_re, ofReal_im, I_re, I_im]; ring
  have Zb : Z b = ζ := by
    apply Complex.ext
    · rw [Zr, cQ]
    · rw [hZ]; simp only [add_im, mul_im, ofReal_re, ofReal_im, I_re, I_im]
      rw [hy, add_im]; ring
  have cA : 0 < 1 / 2 + c / A := by
    have := hζ.1
    have : 0 < (1 / 2 + c / A) * (A * (b + b⁻¹).re) := by
      have e : (1 / 2 + c / A) * (A * (b + b⁻¹).re) = A * ((b + b⁻¹).re / 2) + c * (b + b⁻¹).re := by field_simp
      rw [e, cQ]; nlinarith [mul_pos A1 h0]
    exact pos_of_mul_pos_left this (by positivity)
  have cD : 0 < 1 / 2 - c / D := by
    have := hζ.2
    have : 0 < (1 / 2 - c / D) * (D * (b + b⁻¹).re) := by
      have e : (1 / 2 - c / D) * (D * (b + b⁻¹).re) = D * ((b + b⁻¹).re / 2) - c * (b + b⁻¹).re := by field_simp
      rw [e, cQ]; nlinarith [mul_pos D1 h0]
    exact pos_of_mul_pos_left this (by positivity)
  obtain ⟨l, hl⟩ : ∃ l, l = min (1 / 2) (min (1 / 2 + c / A) (1 / 2 - c / D)) := ⟨_, rfl⟩
  have l0 : 0 < l := by rw [hl]; exact lt_min (by norm_num) (lt_min cA cD)
  have l1 : l ≤ 1 / 2 := hl ▸ min_le_left _ _
  have l2 : l ≤ 1 / 2 + c / A := hl ▸ (min_le_right _ _).trans (min_le_left _ _)
  have l3 : l ≤ 1 / 2 - c / D := hl ▸ (min_le_right _ _).trans (min_le_right _ _)
  obtain ⟨H, hH⟩ : ∃ H : ℂ → ℝ, H = fun t => l * min t.re t⁻¹.re := ⟨_, rfl⟩
  have good : ∀ t : ℂ, 0 < t.re → 0 < H t ∧ H t < t.re ∧ H t < t⁻¹.re ∧ InStrip A D (H t) t (Z t) := by
    intro t ht
    have m : 0 < min t.re t⁻¹.re := lt_min ht (pos ht)
    have m1 := min_le_left t.re t⁻¹.re
    have m2 := min_le_right t.re t⁻¹.re
    have lm : l * min t.re t⁻¹.re ≤ 1 / 2 * min t.re t⁻¹.re := mul_le_mul_of_nonneg_right l1 m.le
    have Q : (t + t⁻¹).re = t.re + t⁻¹.re := add_re _ _
    have hs : l * min t.re t⁻¹.re < l * (t + t⁻¹).re := mul_lt_mul_of_pos_left (by linarith [pos ht]) l0
    have Q0 : 0 < (t + t⁻¹).re := by linarith [pos ht]
    rw [hH]
    refine ⟨mul_pos l0 m, by dsimp only; linarith, by dsimp only; linarith, ?_, ?_⟩ <;> rw [Zr] <;> dsimp only
    · have : l * min t.re t⁻¹.re < (1 / 2 + c / A) * (t + t⁻¹).re := hs.trans_le (mul_le_mul_of_nonneg_right l2 Q0.le)
      have k := mul_lt_mul_of_pos_left this A1
      have e : A * ((1 / 2 + c / A) * (t + t⁻¹).re) = A * ((t + t⁻¹).re / 2) + c * (t + t⁻¹).re := by field_simp
      rw [e] at k; linarith
    · have : l * min t.re t⁻¹.re < (1 / 2 - c / D) * (t + t⁻¹).re := hs.trans_le (mul_le_mul_of_nonneg_right l3 Q0.le)
      have k := mul_lt_mul_of_pos_left this D1
      have e : D * ((1 / 2 - c / D) * (t + t⁻¹).re) = D * ((t + t⁻¹).re / 2) - c * (t + t⁻¹).re := by field_simp
      rw [e] at k; linarith
  let S : Set ℂ := {t | 0 < t.re ∧ 0 < t.im}
  have hS : IsPreconnected S := by
    have : S = re ⁻¹' Ioi 0 ∩ im ⁻¹' Ioi 0 := rfl
    rw [this]
    exact (((convex_Ioi _).linear_preimage reLm).inter ((convex_Ioi _).linear_preimage imLm)).isPreconnected
  have aZ : ∀ t : ℂ, t ≠ 0 → AnalyticAt ℂ Z t := fun t ht => by
    rw [hZ]; exact (analyticAt_const.fun_mul (analyticAt_id.fun_add (analyticAt_id.fun_inv ht))).fun_add analyticAt_const
  have an : AnalyticOnNhd ℂ (fun t => powLine A D (H t) t (Z t)) S := by
    intro t ht
    have t0 : t ≠ 0 := by rintro rfl; simp [S] at ht
    obtain ⟨g1, g2, g3, g4⟩ := good t ht.1
    have base : AnalyticAt ℂ (fun s => powLine A D (H t) s (Z s)) t :=
      AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => powLine A D (H t) p.2 p.1) (f := fun s => (Z s, s))
        (powLine_analyticAt ht.1 (goodLine_right ht.1 g1) g4) ((aZ t t0).prod analyticAt_id)
    refine base.congr ?_
    have c1 : ContinuousAt (fun s : ℂ => s⁻¹) t := continuousAt_inv₀ t0
    have c2 : ContinuousAt (fun s : ℂ => s⁻¹.re) t := continuous_re.continuousAt.comp c1
    have c3 : ContinuousAt (fun s : ℂ => (s + s⁻¹).re) t := continuous_re.continuousAt.comp (continuousAt_id.add c1)
    have c4 : ContinuousAt (fun s : ℂ => (Z s).re) t := continuous_re.continuousAt.comp (aZ t t0).continuousAt
    filter_upwards [continuous_re.continuousAt.eventually (lt_mem_nhds ht.1),
      continuous_re.continuousAt.eventually (lt_mem_nhds g2), c2.eventually (lt_mem_nhds g3),
      ((continuousAt_const.mul ((c3.div_const 2).sub continuousAt_const)).add c4).eventually (lt_mem_nhds g4.1),
      ((continuousAt_const.mul ((c3.div_const 2).sub continuousAt_const)).sub c4).eventually (lt_mem_nhds g4.2)]
      with s s0 s1 s2 s3 s4
    obtain ⟨k1, k2, k3, k4⟩ := good s s0
    exact ind s0 g1 s1 s2 ⟨s3, s4⟩ k1 k2 k3 k4
  have an' : AnalyticOnNhd ℂ (fun t => 2 * Real.pi * coef2 (resFun A D t (Z t))) S := fun t ht =>
    analyticAt_const.fun_mul (coef2_resFun_analyticAt hA hD analyticAt_id
      (aZ t (by rintro rfl; simp [S] at ht)) ht.1 ht.2)
  -- the arc
  let f : ℝ → ℂ := fun x => exp (x * I)
  have fr : ∀ x, (f x).re = Real.cos x := fun x => exp_ofReal_mul_I_re x
  have fi : ∀ x, (f x).im = Real.sin x := fun x => exp_ofReal_mul_I_im x
  have s2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
  have near : ∀ᶠ x in 𝓝 (Real.pi / 4), NearI (f x) := by
    have p : 0 < Real.sqrt 2 / 2 := by positivity
    filter_upwards [Real.continuous_cos.continuousAt.eventually (lt_mem_nhds (Real.cos_pi_div_four ▸ p : (0 : ℝ) < Real.cos (Real.pi / 4))),
      Real.continuous_sin.continuousAt.eventually (lt_mem_nhds (Real.sin_pi_div_four ▸ p : (0 : ℝ) < Real.sin (Real.pi / 4))),
      (Real.continuous_cos.mul Real.continuous_sin).continuousAt.eventually (lt_mem_nhds (by
        rw [Pi.mul_apply, Real.cos_pi_div_four, Real.sin_pi_div_four]; nlinarith : (2 / 5 : ℝ) < _))] with x a b c
    exact ⟨by rwa [fr], by rwa [fi], by rw [fr, fi, add_comm]; exact Real.sin_sq_add_cos_sq x, by rwa [fr, fi]⟩
  have hf : Tendsto f (𝓝[>] (Real.pi / 4)) (𝓝[≠] (f (Real.pi / 4))) := by
    refine tendsto_nhdsWithin_iff.2 ⟨((by fun_prop : Continuous f).tendsto _).mono_left nhdsWithin_le_nhds, ?_⟩
    have : ∀ᶠ x in 𝓝 (Real.pi / 4), x < Real.pi := gt_mem_nhds (by linarith [Real.pi_pos])
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds this] with x hx hx2 h
    have := congrArg re h
    rw [fr, fr] at this
    have := Real.injOn_cos ⟨by linarith [Real.pi_pos, mem_Ioi.1 hx], hx2.le⟩ ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩ this
    exact absurd this (ne_of_gt hx)
  have m : f (Real.pi / 4) ∈ S := by have := near.self_of_nhds; exact ⟨this.1, this.2.1⟩
  have freq := hf.frequently (p := fun t => powLine A D (H t) t (Z t) = 2 * Real.pi * coef2 (resFun A D t (Z t)))
    ((near.filter_mono nhdsWithin_le_nhds).mono fun x hx => by
      obtain ⟨k1, k2, -, k4⟩ := good _ hx.1
      exact powLine_eq_arc hAD hA hD hx k1 k2 k4).frequently
  have key := an.eqOn_of_preconnected_of_frequently_eq an' hS m freq (show b ∈ S from ⟨hr, hi⟩)
  obtain ⟨k1, k2, k3, k4⟩ := good b hr
  beta_reduce at key
  rw [Zb] at key k4
  rw [← key]
  exact ind hr h0 h1 h2 hζ k1 k2 k3 k4

end Complex.Faddeev
