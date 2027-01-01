import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Topology.Order.IntermediateValue
import QOU.Transcendental.SimplexGluing.PillowCompact

/-!
# SimplexGluing: a round disc on the pillowcase that contains two corners

The half `cos (π y) ≤ 0` of the pillowcase contains the corners `(0, 1)` and `(1, 1)`.

* `exists_cap_chart`: the map `(x, y) ↦ (cos (π x) (1 + cos (π y) / 2), sin (π x) sin (π y))` takes this half
  homeomorphically to the unit disc, and its boundary `cos (π y) = 0` to the unit circle. The corners go to `(±1/2, 0)`.
  The map `inv` is the inverse on the disc. The turn `x ↦ x + 1` of the pillowcase is the half turn of the disc.

Archimedean step: T3 `exists_cap_chart`
-/

set_option autoImplicit false

open Set Topology Real

namespace QOU.Core.SimplexGluing

/-- The height on the pillowcase: `1` on the edge `y = 0` and `-1` on the edge `y = 1`. -/
noncomputable def capLevel : Pillowcase ℝ → ℝ :=
  Quot.lift (fun x : ℝ × ℝ => cos (π * x.2)) (by
    rintro x y ⟨m, n, ⟨-, h⟩ | ⟨-, h⟩⟩ <;> (try dsimp only) <;> rw [h]
    · rw [show π * (x.2 + 2 * n) = π * x.2 + n * (2 * π) by ring, cos_add_int_mul_two_pi]
    · rw [show π * (-x.2 + 2 * n) = -(π * x.2) + n * (2 * π) by ring, cos_add_int_mul_two_pi, cos_neg])

/-- The chart of the cap. -/
noncomputable def capChart : Pillowcase ℝ → ℝ × ℝ :=
  Quot.lift (fun x : ℝ × ℝ => (cos (π * x.1) * (1 + cos (π * x.2) / 2), sin (π * x.1) * sin (π * x.2))) (by
    rintro x y ⟨m, n, ⟨h, h'⟩ | ⟨h, h'⟩⟩ <;> (try dsimp only) <;> rw [h, h']
    · rw [show π * (x.1 + 2 * m) = π * x.1 + m * (2 * π) by ring,
        show π * (x.2 + 2 * n) = π * x.2 + n * (2 * π) by ring, cos_add_int_mul_two_pi, cos_add_int_mul_two_pi,
        sin_add_int_mul_two_pi, sin_add_int_mul_two_pi]
    · rw [show π * (-x.1 + 2 * m) = -(π * x.1) + m * (2 * π) by ring,
        show π * (-x.2 + 2 * n) = -(π * x.2) + n * (2 * π) by ring, cos_add_int_mul_two_pi, cos_add_int_mul_two_pi,
        sin_add_int_mul_two_pi, sin_add_int_mul_two_pi, cos_neg, cos_neg, sin_neg, sin_neg, neg_mul_neg])

/-- **The chart of the cap.** -/
theorem exists_cap_chart : Continuous capLevel ∧ Continuous capChart ∧
    (∀ z, capLevel z ≤ 0 → (capChart z).1 ^ 2 + (capChart z).2 ^ 2 ≤ 1) ∧
    ∃ inv : ℝ × ℝ → Pillowcase ℝ, ContinuousOn inv {v | v.1 ^ 2 + v.2 ^ 2 ≤ 1} ∧
      (∀ v : ℝ × ℝ, v.1 ^ 2 + v.2 ^ 2 ≤ 1 → capLevel (inv v) ≤ 0 ∧ capChart (inv v) = v) ∧
      ∀ z, capLevel z ≤ 0 → inv (capChart z) = z := by
  have cl : Continuous capLevel :=
    continuous_quot_lift _ (continuous_cos.comp (continuous_const.mul continuous_snd))
  have cc : Continuous capChart := continuous_quot_lift _
    (((continuous_cos.comp (continuous_const.mul continuous_fst)).mul (continuous_const.add
      ((continuous_cos.comp (continuous_const.mul continuous_snd)).div_const 2))).prodMk
      ((continuous_sin.comp (continuous_const.mul continuous_fst)).mul
        (continuous_sin.comp (continuous_const.mul continuous_snd))))
  have hdisc : ∀ z, capLevel z ≤ 0 → (capChart z).1 ^ 2 + (capChart z).2 ^ 2 ≤ 1 := by
    rintro ⟨x⟩ (hz : cos (π * x.2) ≤ 0)
    change (cos (π * x.1) * (1 + cos (π * x.2) / 2)) ^ 2 + (sin (π * x.1) * sin (π * x.2)) ^ 2 ≤ 1
    have h1 := sin_sq_add_cos_sq (π * x.1)
    have h2 := sin_sq_add_cos_sq (π * x.2)
    have h3 := neg_one_le_cos (π * x.2)
    rw [mul_pow, mul_pow]
    have h4 : (1 + cos (π * x.2) / 2) ^ 2 ≤ 1 := by nlinarith
    have h5 : sin (π * x.2) ^ 2 ≤ 1 := by nlinarith [sq_nonneg (cos (π * x.2))]
    nlinarith [sq_nonneg (cos (π * x.1)), sq_nonneg (sin (π * x.1))]
  -- The chart is injective on the cap.
  have hinj : InjOn capChart {z | capLevel z ≤ 0} := by
    -- Two levels cannot have a common point.
    have key : ∀ {k k' c c' : ℝ}, -1 ≤ k → k < k' → k' ≤ 0 → c ^ 2 ≤ 1 → c' ^ 2 ≤ 1 →
        c * (1 + k / 2) = c' * (1 + k' / 2) → (1 - c ^ 2) * (1 - k ^ 2) = (1 - c' ^ 2) * (1 - k' ^ 2) → False := by
      intro k k' c c' h1 h2 h3 h0 h4 h5 h6
      have a1 : 0 < 1 + k / 2 := by linarith
      have a2 : 0 < 1 + k' / 2 := by linarith
      have a3 : (1 + k / 2) ^ 2 < (1 + k' / 2) ^ 2 := by nlinarith
      have a4 : c ^ 2 * (1 + k / 2) ^ 2 = c' ^ 2 * (1 + k' / 2) ^ 2 := by rw [← mul_pow, ← mul_pow, h5]
      have a5 : c' ^ 2 ≤ c ^ 2 := by
        by_contra h
        push_neg at h
        nlinarith [mul_pos a1 a1, sq_nonneg c, sq_nonneg c', mul_le_mul_of_nonneg_left a3.le (sq_nonneg c'),
          mul_lt_mul_of_pos_right h (pow_pos a1 2)]
      have a6 : k' ^ 2 < k ^ 2 := by nlinarith
      have a7 : 0 ≤ 1 - k ^ 2 := by nlinarith
      have a8 : (1 - c' ^ 2) * (k ^ 2 - k' ^ 2) ≤ 0 := by nlinarith [mul_nonneg (sub_nonneg.2 a5) a7]
      have a9 : c' ^ 2 = 1 := by nlinarith
      rw [a9, one_mul] at a4
      nlinarith [mul_nonneg (sub_nonneg.2 h0) (sq_nonneg (1 + k / 2))]
    -- Equal cosines, and equal products of the sines, give the same point.
    have hcos : ∀ {a b : ℝ}, cos (π * a) = cos (π * b) → ∃ m : ℤ, b = a + 2 * m ∨ b = -a + 2 * m := by
      intro a b h
      obtain ⟨m, h | h⟩ := cos_eq_cos_iff.1 h
      · exact ⟨m, .inl (mul_left_cancel₀ pi_ne_zero (by linear_combination h))⟩
      · exact ⟨m, .inr (mul_left_cancel₀ pi_ne_zero (by linear_combination h))⟩
    have hsin : ∀ {a : ℝ}, sin (π * a) = 0 → ∃ m : ℤ, a = m := fun {a} h => by
      obtain ⟨m, h⟩ := sin_eq_zero_iff.1 h
      exact ⟨m, mul_left_cancel₀ pi_ne_zero (by linear_combination -h)⟩
    have s1 : ∀ (a : ℝ) (m : ℤ), sin (π * (a + 2 * m)) = sin (π * a) := fun a m => by
      rw [show π * (a + 2 * m) = π * a + m * (2 * π) by ring, sin_add_int_mul_two_pi]
    have s2 : ∀ (a : ℝ) (m : ℤ), sin (π * (-a + 2 * m)) = -sin (π * a) := fun a m => by
      rw [show π * (-a + 2 * m) = -(π * a) + m * (2 * π) by ring, sin_add_int_mul_two_pi, sin_neg]
    rintro ⟨x⟩ (hx : cos (π * x.2) ≤ 0) ⟨y⟩ (hy : cos (π * y.2) ≤ 0) e
    have e1 : cos (π * x.1) * (1 + cos (π * x.2) / 2) = cos (π * y.1) * (1 + cos (π * y.2) / 2) := congrArg Prod.fst e
    have e2 : sin (π * x.1) * sin (π * x.2) = sin (π * y.1) * sin (π * y.2) := congrArg Prod.snd e
    have q : ∀ a : ℝ, 1 - cos (π * a) ^ 2 = sin (π * a) ^ 2 := fun a => by rw [← sin_sq_add_cos_sq (π * a)]; ring
    have e3 : (1 - cos (π * x.1) ^ 2) * (1 - cos (π * x.2) ^ 2) =
        (1 - cos (π * y.1) ^ 2) * (1 - cos (π * y.2) ^ 2) := by
      rw [q, q, q, q, ← mul_pow, ← mul_pow, e2]
    have b : ∀ a : ℝ, cos (π * a) ^ 2 ≤ 1 := fun a => by have := q a; nlinarith [sq_nonneg (sin (π * a))]
    have hk : cos (π * x.2) = cos (π * y.2) := by
      rcases lt_trichotomy (cos (π * x.2)) (cos (π * y.2)) with h | h | h
      · exact (key (neg_one_le_cos _) h hy (b _) (b _) e1 e3).elim
      · exact h
      · exact (key (neg_one_le_cos _) h hx (b _) (b _) e1.symm e3.symm).elim
    have hc : cos (π * x.1) = cos (π * y.1) := by
      rw [hk] at e1
      exact mul_right_cancel₀ (by have := neg_one_le_cos (π * y.2); intro h; linarith) e1
    obtain ⟨m, hm⟩ := hcos hc
    obtain ⟨n, hn⟩ := hcos hk
    refine Pillowcase.mk_eq_iff.2 ?_
    rcases hm with hm | hm <;> rcases hn with hn | hn
    · exact ⟨m, n, .inl ⟨hm, hn⟩⟩
    · rw [hm, hn, s1, s2] at e2
      have h0 : sin (π * x.1) * sin (π * x.2) = 0 := by linarith
      rcases mul_eq_zero.1 h0 with h | h <;> obtain ⟨i, hi⟩ := hsin h
      · exact ⟨m + i, n, .inr ⟨by rw [hm, hi]; push_cast; ring, hn⟩⟩
      · exact ⟨m, n - i, .inl ⟨hm, by rw [hn, hi]; push_cast; ring⟩⟩
    · rw [hm, hn, s2, s1] at e2
      have h0 : sin (π * x.1) * sin (π * x.2) = 0 := by linarith
      rcases mul_eq_zero.1 h0 with h | h <;> obtain ⟨i, hi⟩ := hsin h
      · exact ⟨m - i, n, .inl ⟨by rw [hm, hi]; push_cast; ring, hn⟩⟩
      · exact ⟨m, n + i, .inr ⟨hm, by rw [hn, hi]; push_cast; ring⟩⟩
    · exact ⟨m, n, .inr ⟨hm, hn⟩⟩
  -- The chart is onto the disc.
  have hsurj : ∀ v : ℝ × ℝ, v.1 ^ 2 + v.2 ^ 2 ≤ 1 → ∃ z, capLevel z ≤ 0 ∧ capChart z = v := by
    rintro ⟨X, S⟩ (hv : X ^ 2 + S ^ 2 ≤ 1)
    obtain ⟨k, c, h1, h2, h3, h4, h5⟩ : ∃ k c : ℝ, -1 ≤ k ∧ k ≤ 0 ∧ c ^ 2 ≤ 1 ∧ c * (1 + k / 2) = X ∧
        S ^ 2 = (1 - c ^ 2) * (1 - k ^ 2) := by
      by_cases hS : S = 0
      · subst hS
        rcases le_total |X| (1 / 2) with h | h
        · refine ⟨-1, 2 * X, le_rfl, by norm_num, ?_, by ring, by ring⟩
          have := sq_le_sq' (by linarith [neg_abs_le X] : -(1 / 2) ≤ X) (by linarith [le_abs_self X])
          nlinarith
        · have hX : X ^ 2 ≤ 1 := by nlinarith
          have hX1 : |X| ≤ 1 := abs_le_one_iff_mul_self_le_one.2 (by nlinarith)
          rcases le_total 0 X with h0 | h0
          · rw [abs_of_nonneg h0] at h hX1
            exact ⟨2 * (X - 1), 1, by linarith, by linarith, by norm_num, by ring, by ring⟩
          · rw [abs_of_nonpos h0] at h hX1
            exact ⟨2 * (-X - 1), -1, by linarith, by linarith, by norm_num, by ring, by ring⟩
      · let φ : ℝ → ℝ := fun k => (1 - (X / (1 + k / 2)) ^ 2) * (1 - k ^ 2) - S ^ 2
        have cφ : ContinuousOn φ (Icc (-1) 0) := by
          refine ContinuousOn.sub (ContinuousOn.mul (continuousOn_const.sub (ContinuousOn.pow
            (continuousOn_const.div (by fun_prop) fun k hk => ?_) 2)) (by fun_prop)) continuousOn_const
          have := hk.1; intro h; linarith
        obtain ⟨k, hk, e⟩ := intermediate_value_Icc (by norm_num : (-1 : ℝ) ≤ 0) cφ
          (show (0 : ℝ) ∈ Icc (φ (-1)) (φ 0) from ⟨by
            change (1 - (X / (1 + -1 / 2)) ^ 2) * (1 - (-1) ^ 2) - S ^ 2 ≤ 0
            nlinarith [sq_nonneg S], by
            change 0 ≤ (1 - (X / (1 + 0 / 2)) ^ 2) * (1 - 0 ^ 2) - S ^ 2
            norm_num; linarith⟩)
        have e' : S ^ 2 = (1 - (X / (1 + k / 2)) ^ 2) * (1 - k ^ 2) := by
          have : (1 - (X / (1 + k / 2)) ^ 2) * (1 - k ^ 2) - S ^ 2 = 0 := e
          linarith
        have a1 : 0 < 1 + k / 2 := by have := hk.1; linarith
        have hS' : 0 < S ^ 2 := by positivity
        have a2 : 0 ≤ 1 - k ^ 2 := by have := hk.1; have := hk.2; nlinarith
        refine ⟨k, X / (1 + k / 2), hk.1, hk.2, ?_, div_mul_cancel₀ _ a1.ne', e'⟩
        rw [e'] at hS'
        have := (pos_iff_pos_of_mul_pos hS').2 (lt_of_le_of_ne a2 fun h => by
          rw [← h, mul_zero] at hS'; exact lt_irrefl _ hS')
        linarith
    have c1 : -1 ≤ c ∧ c ≤ 1 := abs_le.1 (abs_le_one_iff_mul_self_le_one.2 (by linarith [sq c]))
    have hpi : ∀ a : ℝ, π * (a / π) = a := fun a => mul_div_cancel₀ a pi_ne_zero
    have hS : √(1 - c ^ 2) * √(1 - k ^ 2) = |S| := by
      rw [← sqrt_mul (by linarith), ← h5, sqrt_sq_eq_abs]
    rcases le_total 0 S with h | h
    · refine ⟨Pillowcase.mk (arccos c / π, arccos k / π), ?_, Prod.ext ?_ ?_⟩
      · change cos (π * (arccos k / π)) ≤ 0
        rwa [hpi, cos_arccos h1 (by linarith)]
      · change cos (π * (arccos c / π)) * (1 + cos (π * (arccos k / π)) / 2) = X
        rwa [hpi, hpi, cos_arccos h1 (by linarith), cos_arccos c1.1 c1.2]
      · change sin (π * (arccos c / π)) * sin (π * (arccos k / π)) = S
        rw [hpi, hpi, sin_arccos, sin_arccos, hS, abs_of_nonneg h]
    · refine ⟨Pillowcase.mk (arccos c / π, -(arccos k / π)), ?_, Prod.ext ?_ ?_⟩
      · change cos (π * -(arccos k / π)) ≤ 0
        rwa [mul_neg, cos_neg, hpi, cos_arccos h1 (by linarith)]
      · change cos (π * (arccos c / π)) * (1 + cos (π * -(arccos k / π)) / 2) = X
        rwa [mul_neg, cos_neg, hpi, hpi, cos_arccos h1 (by linarith), cos_arccos c1.1 c1.2]
      · change sin (π * (arccos c / π)) * sin (π * -(arccos k / π)) = S
        rw [mul_neg, sin_neg, hpi, hpi, sin_arccos, sin_arccos, mul_neg, hS, abs_of_nonpos h, neg_neg]
  obtain ⟨inv, hinv⟩ : ∃ inv : ℝ × ℝ → Pillowcase ℝ, ∀ v : ℝ × ℝ, v.1 ^ 2 + v.2 ^ 2 ≤ 1 →
      capLevel (inv v) ≤ 0 ∧ capChart (inv v) = v := by
    have h : ∀ v : ℝ × ℝ, ∃ z, v.1 ^ 2 + v.2 ^ 2 ≤ 1 → capLevel z ≤ 0 ∧ capChart z = v := fun v => by
      by_cases hv : v.1 ^ 2 + v.2 ^ 2 ≤ 1
      · obtain ⟨z, h⟩ := hsurj v hv; exact ⟨z, fun _ => h⟩
      · exact ⟨Pillowcase.mk 0, fun h => absurd h hv⟩
    exact ⟨fun v => (h v).choose, fun v => (h v).choose_spec⟩
  have hinv' : ∀ z, capLevel z ≤ 0 → inv (capChart z) = z := fun z hz =>
    hinj (hinv _ (hdisc z hz)).1 hz (hinv _ (hdisc z hz)).2
  refine ⟨cl, cc, hdisc, inv, ?_, hinv, hinv'⟩
  -- Preimages of closed sets are images of compact sets.
  rw [continuousOn_iff_isClosed]
  intro t ht
  have hcap : IsClosed {z | capLevel z ≤ 0} := isClosed_le cl continuous_const
  refine ⟨capChart '' (t ∩ {z | capLevel z ≤ 0}), ((ht.inter hcap).isCompact.image cc).isClosed, ?_⟩
  ext v
  constructor
  · rintro ⟨h, hv⟩
    exact ⟨⟨inv v, ⟨h, (hinv v hv).1⟩, (hinv v hv).2⟩, hv⟩
  · rintro ⟨⟨z, ⟨h, hz⟩, rfl⟩, hv⟩
    exact ⟨by rw [mem_preimage, hinv' z hz]; exact h, hv⟩

end QOU.Core.SimplexGluing
