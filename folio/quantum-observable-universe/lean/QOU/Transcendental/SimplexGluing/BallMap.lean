import QOU.Core.SlopeRelation
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.SimplexGluing.PillowTopology
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# SimplexGluing: the pillowcase times an interval, with one end collapsed, is a star-shaped body

Write `ℝ³` as `ℝ × ℂ`. The map `(x, y, r) ↦ (r cos π y, cos π (x + i r sin π y))` closes up the curves `x = const` of
the pillowcase at `r = 0`, because `cos` identifies `x + i v` exactly with `± (x + i v) + 2 k`. The part `r ≤ 1` is a
body that is star-shaped about the origin: the sum of the distances of `cos π (x + i v)` from the two points `± 1` is
`2 cosh π v`, and this sum is a convex function.

* `exists_ball_map`: this map, its fibres, and the comparison with the cone over the part `r = 1`.

Archimedean step: T3 `exists_ball_map`
-/

set_option autoImplicit false

open Real

namespace QOU.Core.SimplexGluing

/-- **The pillowcase times an interval as a star-shaped body.** -/
theorem exists_ball_map : ∃ Ψ : Pillowcase ℝ → ℝ → ℝ × ℂ, (Continuous fun p : Pillowcase ℝ × ℝ => Ψ p.1 p.2) ∧
    (∀ z z' r r', 0 ≤ r → 0 ≤ r' → (Ψ z r = Ψ z' r' ↔
      r = r' ∧ (z = z' ∨ (r = 0 ∧ Pillowcase.slopeSetoid ℝ 1 0 z z')))) ∧
    (∀ z r, 0 ≤ r → r ≤ 1 → ∃ z', ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ Ψ z r = t • Ψ z' 1) ∧
    (∀ z (t : ℝ), 0 ≤ t → t ≤ 1 → ∃ z' r, 0 ≤ r ∧ r ≤ 1 ∧ Ψ z' r = t • Ψ z 1) ∧
    (∀ z z' (t t' : ℝ), 0 ≤ t → 0 ≤ t' → t • Ψ z 1 = t' • Ψ z' 1 → t = t' ∧ (t = 0 ∨ z = z')) ∧
    ∀ q : ℝ × ℂ, q ≠ 0 → ∃ z, ∃ t : ℝ, 0 < t ∧ q = t • Ψ z 1 := by
  let ψ : ℝ × ℝ → ℝ → ℝ × ℂ := fun x r =>
    (r * cos (π * x.2), Complex.cos (π * (x.1 : ℂ) + ((π * (r * sin (π * x.2)) : ℝ) : ℂ) * Complex.I))
  have sinp : ∀ (y : ℝ) (k : ℤ), sin (π * (y + 2 * k)) = sin (π * y) ∧ cos (π * (y + 2 * k)) = cos (π * y) ∧
      sin (π * (-y + 2 * k)) = -sin (π * y) ∧ cos (π * (-y + 2 * k)) = cos (π * y) := by
    intro y k
    rw [show π * (y + 2 * k) = π * y + k * (2 * π) by ring, show π * (-y + 2 * k) = -(π * y) + k * (2 * π) by ring,
      sin_add_int_mul_two_pi, cos_add_int_mul_two_pi, sin_add_int_mul_two_pi, cos_add_int_mul_two_pi, sin_neg, cos_neg]
    exact ⟨rfl, rfl, rfl, rfl⟩
  have resp : ∀ r x x', PillowRel x x' → ψ x r = ψ x' r := by
    rintro r x x' ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
    · refine Prod.ext ?_ (Complex.cos_eq_cos_iff.2 ⟨m, .inl ?_⟩)
      · change r * _ = r * _
        rw [h2, (sinp _ _).2.1]
      · rw [h2, (sinp _ _).1, h1]; push_cast; ring
    · refine Prod.ext ?_ (Complex.cos_eq_cos_iff.2 ⟨m, .inr ?_⟩)
      · change r * _ = r * _
        rw [h2, (sinp _ _).2.2.2]
      · rw [h2, (sinp _ _).2.2.1, h1]; push_cast; ring
  let Ψ : Pillowcase ℝ → ℝ → ℝ × ℂ := fun z r => Quot.lift (fun x => ψ x r) (resp r) z
  have ang : ∀ y y' : ℝ, cos (π * y) = cos (π * y') → sin (π * y) = sin (π * y') → ∃ j : ℤ, y' = y + 2 * j := by
    intro y y' hc hs
    obtain ⟨j, h | h⟩ := cos_eq_cos_iff.1 hc
    · exact ⟨j, mul_left_cancel₀ pi_ne_zero (by linear_combination h)⟩
    · have e : y' = -y + 2 * j := mul_left_cancel₀ pi_ne_zero (by linear_combination h)
      rw [e, (sinp y j).2.2.1] at hs
      obtain ⟨n, hn⟩ := sin_eq_zero_iff.1 (show sin (π * y) = 0 by linarith)
      have : y = n := mul_left_cancel₀ pi_ne_zero (by linear_combination -hn)
      exact ⟨j - n, by rw [e]; push_cast; linear_combination -2 * this⟩
  -- The fibres.
  have fib : ∀ z z' r r', 0 ≤ r → 0 ≤ r' → (Ψ z r = Ψ z' r' ↔
      r = r' ∧ (z = z' ∨ (r = 0 ∧ Pillowcase.slopeSetoid ℝ 1 0 z z'))) := by
    rintro ⟨x⟩ ⟨x'⟩ r r' h0 h0'
    constructor
    · intro h
      have h1 : r * cos (π * x.2) = r' * cos (π * x'.2) := congrArg Prod.fst h
      obtain ⟨k, hk⟩ := Complex.cos_eq_cos_iff.1 (congrArg Prod.snd h)
      -- In both cases a representative `y` of the first point has the same first coordinate.
      have : ∃ y, PillowRel x y ∧ x'.1 = y.1 ∧ r * cos (π * y.2) = r' * cos (π * x'.2) ∧
          r * sin (π * y.2) = r' * sin (π * x'.2) := by
        rcases hk with hk | hk <;> have hr := congrArg Complex.re hk <;> have hi := congrArg Complex.im hk <;>
          simp only [Complex.add_re, Complex.sub_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
            Complex.I_re, Complex.I_im, Complex.add_im, Complex.sub_im, Complex.mul_im, Complex.intCast_re,
            Complex.intCast_im, Complex.re_ofNat, Complex.im_ofNat] at hr hi
        · refine ⟨(x.1 + 2 * k, x.2), ⟨k, 0, .inl ⟨rfl, by push_cast; ring⟩⟩,
            mul_left_cancel₀ pi_ne_zero (by linear_combination hr), h1,
            mul_left_cancel₀ pi_ne_zero (by linear_combination -hi)⟩
        · have := sinp x.2 0
          rw [Int.cast_zero, mul_zero, add_zero] at this
          refine ⟨(-x.1 + 2 * k, -x.2 + 0), ⟨k, 0, .inr ⟨rfl, by push_cast; ring⟩⟩,
            mul_left_cancel₀ pi_ne_zero (by linear_combination hr), ?_,
            mul_left_cancel₀ pi_ne_zero ?_⟩
          · dsimp only; rw [this.2.2.2]; exact h1
          · dsimp only; rw [this.2.2.1]; linear_combination -hi
      obtain ⟨y, hy, e, c, s⟩ := this
      have er : r = r' := (sq_eq_sq₀ h0 h0').1 (by
        linear_combination (r * cos (π * y.2) + r' * cos (π * x'.2)) * c +
          (r * sin (π * y.2) + r' * sin (π * x'.2)) * s - r ^ 2 * sin_sq_add_cos_sq (π * y.2) +
            r' ^ 2 * sin_sq_add_cos_sq (π * x'.2))
      subst er
      refine ⟨rfl, ?_⟩
      rcases eq_or_ne r 0 with r0 | r0
      · exact .inr ⟨r0, y, x', Pillowcase.mk_eq_iff.2 hy, rfl, by rw [e]; push_cast; ring⟩
      · obtain ⟨j, hj⟩ := ang _ _ (mul_left_cancel₀ r0 c) (mul_left_cancel₀ r0 s)
        exact .inl (Pillowcase.mk_eq_iff.2 (hy.trans ⟨0, j, .inl ⟨by rw [e]; push_cast; ring, hj⟩⟩))
    · rintro ⟨rfl, h | ⟨rfl, a, b, h, h', e⟩⟩
      · rw [h]
      · rw [h, h']
        have : a.1 = b.1 := by push_cast at e; linarith
        refine Prod.ext ?_ ?_
        · change 0 * _ = 0 * _; ring
        · change Complex.cos _ = Complex.cos _
          rw [this, zero_mul, zero_mul]
  -- The sum of the two distances.
  let f : ℂ → ℝ := fun ζ => ‖ζ - 1‖ + ‖ζ + 1‖
  have ff : ∀ a b : ℝ, f (Complex.cos (a + b * Complex.I)) = 2 * cosh b := by
    intro a b
    have key : ∀ e : ℝ, e = 1 ∨ e = -1 → ‖Complex.cos (a + b * Complex.I) + (e : ℂ)‖ = cosh b + e * cos a := by
      intro e he
      have h1 := one_le_cosh b
      have h2 := neg_one_le_cos a
      have h3 := cos_le_one a
      have nn : 0 ≤ cosh b + e * cos a := by rcases he with rfl | rfl <;> linarith
      rw [Complex.norm_def, ← sqrt_sq nn]
      congr 1
      rw [Complex.cos_add_mul_I, Complex.normSq_apply, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
        ← Complex.ofReal_cosh, ← Complex.ofReal_sinh]
      have e2 : e * e = 1 := by rcases he with rfl | rfl <;> norm_num
      simp only [Complex.add_re, Complex.sub_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re,
        Complex.I_im, Complex.add_im, Complex.sub_im, Complex.mul_im]
      have s1 := sin_sq_add_cos_sq a
      have s2 := cosh_sq b
      linear_combination (sinh b ^ 2) * s1 + (cos a ^ 2 - 1 + 0 * e) * s2 + (1 - cos a ^ 2) * e2
    have k1 := key 1 (.inl rfl)
    have k2 := key (-1) (.inr rfl)
    change ‖_ - 1‖ + ‖_ + 1‖ = _
    push_cast at k1 k2
    rw [sub_eq_add_neg, k1, k2]; ring
  have cf : Continuous f := (continuous_id.sub continuous_const).norm.add (continuous_id.add continuous_const).norm
  have f2 : ∀ ζ, 2 ≤ f ζ := fun ζ => by
    have := norm_sub_le (ζ + 1) (ζ - 1)
    rw [show ζ + 1 - (ζ - 1) = ((2 : ℝ) : ℂ) by push_cast; ring, Complex.norm_real, norm_eq_abs, abs_two] at this
    change 2 ≤ ‖ζ - 1‖ + ‖ζ + 1‖; linarith
  have fl : ∀ ζ, 2 * ‖ζ‖ ≤ f ζ := fun ζ => by
    have := norm_add_le (ζ - 1) (ζ + 1)
    rw [show ζ - 1 + (ζ + 1) = ((2 : ℝ) : ℂ) * ζ by push_cast; ring, norm_mul, Complex.norm_real, norm_eq_abs,
      abs_two] at this
    exact this
  have fc : ∀ (s : ℝ) ζ, 0 ≤ s → s ≤ 1 → f (s • ζ) ≤ s * f ζ + (1 - s) * 2 := fun s ζ h0 h1 => by
    have k : ∀ e : ℂ, ‖e‖ = 1 → ‖s • ζ + e‖ ≤ s * ‖ζ + e‖ + (1 - s) := fun e he => by
      rw [show s • ζ + e = s • (ζ + e) + (1 - s) • e by simp only [Complex.real_smul]; push_cast; ring]
      refine (norm_add_le _ _).trans (le_of_eq ?_)
      rw [norm_smul, norm_smul, he, norm_eq_abs, norm_eq_abs, abs_of_nonneg h0,
        abs_of_nonneg (sub_nonneg.2 h1), mul_one]
    have k1 := k 1 norm_one
    have k2 := k (-1) (by rw [norm_neg, norm_one])
    rw [← sub_eq_add_neg, ← sub_eq_add_neg] at k2
    change ‖_ - 1‖ + ‖_ + 1‖ ≤ s * (‖_ - 1‖ + ‖_ + 1‖) + _
    linarith
  -- The points of the space, by the two distances.
  have inv : ∀ z r, ∃ v, f (Ψ z r).2 = 2 * cosh (π * v) ∧ (Ψ z r).1 ^ 2 + v ^ 2 = r ^ 2 := by
    rintro ⟨x⟩ r
    refine ⟨r * sin (π * x.2), ?_, ?_⟩
    · have := ff (π * x.1) (π * (r * sin (π * x.2)))
      push_cast at this
      rw [← this]
      change f (Complex.cos _) = _
      push_cast; rfl
    · change (r * cos (π * x.2)) ^ 2 + _ = _
      linear_combination r ^ 2 * sin_sq_add_cos_sq (π * x.2)
  have surj : ∀ q : ℝ × ℂ, ∃ z r, 0 ≤ r ∧ Ψ z r = q := by
    rintro ⟨u, ζ⟩
    obtain ⟨w, rfl⟩ := Complex.cos_surjective ζ
    let p : ℂ := ⟨u, w.im / π⟩
    refine ⟨Pillowcase.mk (w.re / π, p.arg / π), ‖p‖, norm_nonneg _, Prod.ext ?_ ?_⟩
    · change ‖p‖ * cos (π * (p.arg / π)) = u
      rw [mul_div_cancel₀ _ pi_ne_zero, Complex.norm_mul_cos_arg]
    · change Complex.cos _ = Complex.cos w
      dsimp only
      rw [mul_div_cancel₀ _ pi_ne_zero, Complex.norm_mul_sin_arg, ← Complex.ofReal_mul, mul_div_cancel₀ _ pi_ne_zero]
      change Complex.cos (_ + ((π * (w.im / π) : ℝ) : ℂ) * _) = _
      rw [mul_div_cancel₀ _ pi_ne_zero, Complex.re_add_im]
  -- Scaling down moves a point of the body inside.
  have mono : ∀ z r z' r' (s : ℝ), 0 ≤ r → r ≤ 1 → 0 ≤ s → s < 1 → s • Ψ z r = Ψ z' r' → 0 ≤ r' → r' < 1 := by
    intro z r z' r' s h0 h1 s0 s1 h h0'
    obtain ⟨v, hv, hr⟩ := inv z r
    obtain ⟨v', hv', hr'⟩ := inv z' r'
    have c := fc s (Ψ z r).2 s0 s1.le
    rw [← h] at hv' hr'
    change f (s • (Ψ z r).2) = _ at hv'
    change (s * (Ψ z r).1) ^ 2 + _ = _ at hr'
    rw [hv, hv'] at c
    have c1 := one_le_cosh (π * v)
    have l : (π * v') ^ 2 ≤ (π * v) ^ 2 := sq_le_sq.2 (cosh_le_cosh.1 (by nlinarith))
    have l' : v' ^ 2 ≤ v ^ 2 := by
      rw [mul_pow, mul_pow] at l
      exact le_of_mul_le_mul_left l (pow_pos pi_pos 2)
    by_contra hc
    have g1 : 1 ≤ r' ^ 2 := one_le_pow₀ (not_lt.1 hc)
    have g2 : r ^ 2 ≤ 1 := pow_le_one₀ h0 h1
    have g3 : 0 < 1 - s ^ 2 := by nlinarith
    have u0 : (Ψ z r).1 ^ 2 = 0 := le_antisymm (by
      by_contra hu
      have := mul_pos g3 (not_le.1 hu)
      nlinarith) (sq_nonneg _)
    have v1 : v ^ 2 = 1 := le_antisymm (by linarith) (by
      have : (s * (Ψ z r).1) ^ 2 = 0 := by rw [mul_pow, u0, mul_zero]
      linarith)
    have v2 : cosh (π * v) ≤ cosh (π * v') := cosh_le_cosh.2 (sq_le_sq.1 (by
      have : (s * (Ψ z r).1) ^ 2 = 0 := by rw [mul_pow, u0, mul_zero]
      rw [mul_pow, mul_pow]
      exact mul_le_mul_of_nonneg_left (by linarith) (sq_nonneg _)))
    have v0 : π * v ≠ 0 := mul_ne_zero pi_ne_zero fun e => by rw [e] at v1; norm_num at v1
    have := one_lt_cosh.2 v0
    nlinarith
  -- Every ray from the origin meets the boundary.
  have ray : ∀ q : ℝ × ℂ, q ≠ 0 → ∃ z, ∃ t : ℝ, 0 < t ∧ q = t • Ψ z 1 := by
    rintro ⟨u, ζ⟩ hq
    let H : ℝ → ℝ := fun t => f (t • ζ) - 2 * cosh (π * √(1 - (t * u) ^ 2))
    have cH : Continuous H := (cf.comp (continuous_id.smul continuous_const)).sub (continuous_const.mul
      (continuous_cosh.comp (continuous_const.mul (continuous_sqrt.comp
        (continuous_const.sub ((continuous_id.mul continuous_const).pow 2))))))
    have H0 : H 0 < 0 := by
      change f ((0 : ℝ) • ζ) - 2 * cosh (π * √(1 - (0 * u) ^ 2)) < 0
      have := one_lt_cosh.2 pi_ne_zero
      have e : f 0 = 2 := by
        change ‖(0 : ℂ) - 1‖ + ‖(0 : ℂ) + 1‖ = 2
        rw [zero_sub, zero_add, norm_neg, norm_one]; norm_num
      rw [zero_smul, e, zero_mul, zero_pow two_ne_zero, sub_zero, sqrt_one, mul_one]
      linarith
    have H1 : ∃ t, 0 ≤ t ∧ (t * u) ^ 2 ≤ 1 ∧ 0 ≤ H t := by
      rcases eq_or_ne u 0 with rfl | hu
      · have hz : 0 < ‖ζ‖ := norm_pos_iff.2 fun h => hq (by rw [h]; rfl)
        refine ⟨cosh π / ‖ζ‖, div_nonneg (cosh_pos _).le hz.le, by rw [mul_zero]; norm_num, ?_⟩
        have := fl ((cosh π / ‖ζ‖) • ζ)
        rw [norm_smul, norm_eq_abs, abs_of_nonneg (div_nonneg (cosh_pos _).le hz.le), div_mul_cancel₀ _ hz.ne'] at this
        change 0 ≤ f _ - 2 * cosh (π * √(1 - (_ * 0) ^ 2))
        rw [mul_zero, zero_pow two_ne_zero, sub_zero, sqrt_one, mul_one]
        linarith
      · have e : (|u|⁻¹ * u) ^ 2 = 1 := by
          rw [mul_pow, inv_pow, sq_abs, inv_mul_cancel₀ (pow_ne_zero 2 hu)]
        refine ⟨|u|⁻¹, inv_nonneg.2 (abs_nonneg _), e.le, ?_⟩
        change 0 ≤ f _ - 2 * cosh (π * √(1 - (|u|⁻¹ * u) ^ 2))
        rw [e, sub_self, sqrt_zero, mul_zero, cosh_zero]
        linarith [f2 (|u|⁻¹ • ζ)]
    obtain ⟨t₁, h0, hu, h1⟩ := H1
    obtain ⟨t, ⟨a, b⟩, ht⟩ := intermediate_value_Icc h0 cH.continuousOn ⟨H0.le, h1⟩
    have tp : 0 < t := lt_of_le_of_ne a fun e => H0.ne (by subst e; exact ht)
    have hu' : (t * u) ^ 2 ≤ 1 := by
      refine le_trans ?_ hu
      rw [mul_pow, mul_pow]
      exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ a b 2) (sq_nonneg _)
    obtain ⟨z, r, r0, hz⟩ := surj (t • (u, ζ))
    obtain ⟨v, hv, hr⟩ := inv z r
    rw [hz] at hv hr
    change f (t • ζ) = _ at hv
    change (t * u) ^ 2 + _ = _ at hr
    have e : cosh (π * v) = cosh (π * √(1 - (t * u) ^ 2)) := by
      change f (t • ζ) - _ = 0 at ht
      linarith
    have e2 : (π * v) ^ 2 = (π * √(1 - (t * u) ^ 2)) ^ 2 :=
      le_antisymm (sq_le_sq.2 (cosh_le_cosh.1 e.le)) (sq_le_sq.2 (cosh_le_cosh.1 e.ge))
    rw [mul_pow, mul_pow, sq_sqrt (sub_nonneg.2 hu')] at e2
    have e3 := mul_left_cancel₀ (pow_ne_zero 2 pi_ne_zero) e2
    have r1 : r = 1 := (sq_eq_sq₀ r0 zero_le_one).1 (by rw [← hr, e3]; ring)
    exact ⟨z, t⁻¹, inv_pos.2 tp, by rw [← r1, hz, inv_smul_smul₀ tp.ne']⟩
  have lt : ∀ z z' (t t' : ℝ), 0 ≤ t → t < t' → t • Ψ z 1 ≠ t' • Ψ z' 1 := fun z z' t t' h0 h1 h => by
    have p := h0.trans_lt h1
    refine lt_irrefl _ (mono z 1 z' 1 (t'⁻¹ * t) zero_le_one le_rfl (mul_nonneg (inv_nonneg.2 p.le) h0)
      ?_ ?_ zero_le_one)
    · rw [inv_mul_lt_iff₀ p, mul_one]; exact h1
    · rw [mul_smul, h, inv_smul_smul₀ p.ne']
  refine ⟨Ψ, ?_, fib, ?_, ?_, ?_, ray⟩
  · have q : Topology.IsQuotientMap (Prod.map (Pillowcase.mk (R := ℝ)) (id : ℝ → ℝ)) :=
      (pillow_topology.2.1.prodMap IsOpenMap.id).isQuotientMap (pillow_topology.1.prodMap continuous_id)
        (Quot.mk_surjective.prodMap Function.surjective_id)
    refine q.continuous_iff.2 ?_
    have a1 : Continuous fun p : (ℝ × ℝ) × ℝ => p.1.1 := continuous_fst.comp continuous_fst
    have a2 : Continuous fun p : (ℝ × ℝ) × ℝ => π * p.1.2 := continuous_const.mul (continuous_snd.comp continuous_fst)
    exact (continuous_snd.mul (continuous_cos.comp a2)).prodMk (Complex.continuous_cos.comp
      ((continuous_const.mul (Complex.continuous_ofReal.comp a1)).add ((Complex.continuous_ofReal.comp
        (continuous_const.mul (continuous_snd.mul (continuous_sin.comp a2)))).mul continuous_const)))
  · intro z r h0 h1
    by_cases hq : Ψ z r = 0
    · exact ⟨z, 0, le_rfl, zero_le_one, by rw [hq, zero_smul]⟩
    · obtain ⟨z', t, tp, h⟩ := ray _ hq
      refine ⟨z', t, tp.le, ?_, h⟩
      by_contra ht
      exact lt_irrefl _ (mono z r z' 1 t⁻¹ h0 h1 (inv_nonneg.2 tp.le) (inv_lt_one_of_one_lt₀ (not_le.1 ht))
        (by rw [h, inv_smul_smul₀ tp.ne']) zero_le_one)
  · intro z t h0 h1
    rcases h1.eq_or_lt with rfl | h1
    · exact ⟨z, 1, zero_le_one, le_rfl, (one_smul _ _).symm⟩
    · obtain ⟨z', r, r0, h⟩ := surj (t • Ψ z 1)
      exact ⟨z', r, r0, (mono z 1 z' r t zero_le_one le_rfl h0 h1 h.symm r0).le, h⟩
  · intro z z' t t' h0 h0' h
    rcases lt_trichotomy t t' with l | rfl | l
    · exact absurd h (lt _ _ _ _ h0 l)
    · refine ⟨rfl, or_iff_not_imp_left.2 fun ht => ?_⟩
      have := ((fib z z' 1 1 zero_le_one zero_le_one).1 (smul_right_injective _ ht h)).2
      exact this.resolve_right fun e => one_ne_zero e.1
    · exact absurd h.symm (lt _ _ _ _ h0' l)

end QOU.Core.SimplexGluing
