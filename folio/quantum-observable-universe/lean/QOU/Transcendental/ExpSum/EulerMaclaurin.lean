import Mathlib.NumberTheory.ZetaValues
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import Mathlib.MeasureTheory.Function.Floor

/-!
# Euler–Maclaurin to order 3 with real endpoints

With `P_k(x) = B_k({x})` the periodized Bernoulli functions, for a `C³` function `g` and reals
`a ≤ b`,
`∑_{a<n≤b} g(n) = ∫_a^b g + P₁(a)g(a) − P₁(b)g(b) + [P₂ g']_a^b/2 − [P₃ g'']_a^b/6 + (1/6)∫_a^b P₃ g'''`.

Order 1 is proved cell by cell (integration by parts against `x − n − 1/2` on each unit cell, by
induction on the number of integers crossed). Each higher order is one integration by parts against
`P_k`, which is continuous for `k ≥ 2` and has derivative `k P_{k−1}` off the integers, via the
fundamental theorem of calculus with a countable exceptional set.

Used for the `A^(-2/3)` coefficient `5M/3` of `prop:fcc-site-sum-ball-limit` (bean qou-5m3c).

Archimedean step: T3 em3
-/

open Real Finset MeasureTheory intervalIntegral

namespace QOU.EulerMaclaurin

noncomputable def P1 (x : ℝ) : ℝ := Int.fract x - 1 / 2

/-- Periodized Bernoulli function `P_k(x) = B_k({x})`. -/
noncomputable def Pk (k : ℕ) (x : ℝ) : ℝ := bernoulliFun k (Int.fract x)

set_option maxHeartbeats 4000000 in
/-- **Euler–Maclaurin, order 3, real endpoints.** -/
theorem em3 (g g' g'' g''' : ℝ → ℝ) (hg : ∀ x, HasDerivAt g (g' x) x)
    (hg' : ∀ x, HasDerivAt g' (g'' x) x) (hg'' : ∀ x, HasDerivAt g'' (g''' x) x)
    (hc : Continuous g''') (a b : ℝ) (hab : a ≤ b) :
    ∑ n ∈ Finset.Ioc ⌊a⌋ ⌊b⌋, g n = (∫ x in a..b, g x) + P1 a * g a - P1 b * g b +
      (Pk 2 b * g' b - Pk 2 a * g' a) / 2 - (Pk 3 b * g'' b - Pk 3 a * g'' a) / 6 +
      (1 / 6) * ∫ x in a..b, Pk 3 x * g''' x := by
  have measurable_P1 : Measurable P1 := by
    exact (measurable_fract (R := ℝ)).sub measurable_const
  have abs_P1_le : ∀ (x : ℝ), |P1 x| ≤ 1 / 2 := by
    intro x
    have h0 := Int.fract_nonneg x; have h1 := Int.fract_lt_one x
    rw [P1, abs_le]; constructor <;> linarith
  have ii_P1_mul : ∀ (g' : ℝ → ℝ) (hc : Continuous g') (a b : ℝ), IntervalIntegrable (fun x => P1 x * g' x) volume a b := by
    intro g' hc a b
    have hb : ∀ x, ‖P1 x‖ ≤ 1 / 2 := fun x => by rw [Real.norm_eq_abs]; exact abs_P1_le x
    have h := hc.intervalIntegrable (μ := volume) a b
    exact ⟨h.1.bdd_mul measurable_P1.aestronglyMeasurable (Filter.Eventually.of_forall hb),
      h.2.bdd_mul measurable_P1.aestronglyMeasurable (Filter.Eventually.of_forall hb)⟩
  have affine_ibp : ∀ (g g' : ℝ → ℝ) (hg : ∀ x, HasDerivAt g (g' x) x) (hc : Continuous g') (a b c : ℝ), ∫ x in a..b, (g x + (x - c) * g' x) = (b - c) * g b - (a - c) * g a := by
    intro g g' hg hc a b c
    have hd : ∀ x ∈ Set.uIcc a b, HasDerivAt (fun x => (x - c) * g x)
        (g x + (x - c) * g' x) x := by
      intro x _
      have := ((hasDerivAt_id' x).sub_const c).mul (hg x)
      convert this using 1; ring
    rw [integral_eq_sub_of_hasDerivAt hd]
    refine ((Continuous.intervalIntegrable ?_ a b))
    exact (continuous_iff_continuousAt.2 fun x => (hg x).continuousAt).add
      ((continuous_id.sub continuous_const).mul hc)
  have piece : ∀ (g g' : ℝ → ℝ) (hg : ∀ x, HasDerivAt g (g' x) x) (hc : Continuous g') (n : ℤ) (a b : ℝ) (hab : a ≤ b) (hn : (n : ℝ) ≤ a) (hb : b ≤ n + 1), ∫ x in a..b, (g x + P1 x * g' x) = (b - n - 1 / 2) * g b - (a - n - 1 / 2) * g a := by
    intro g g' hg hc n a b hab hn hb
    have hae : ∀ᵐ x ∂volume, x ∈ Set.uIoc a b → g x + P1 x * g' x = g x + (x - (n + 1 / 2)) * g' x := by
      filter_upwards [(Set.countable_singleton ((n : ℝ) + 1)).ae_notMem volume] with x hx hxI
      rw [Set.uIoc_of_le hab] at hxI
      have hx' : x ≠ (n : ℝ) + 1 := hx
      have hfl : ⌊x⌋ = n := by
        rw [Int.floor_eq_iff]
        exact ⟨by linarith [hxI.1], lt_of_le_of_ne (by linarith [hxI.2]) hx'⟩
      rw [P1, Int.fract, hfl]; ring
    rw [integral_congr_ae hae, affine_ibp g g' hg hc]; ring
  have em1 : ∀ (g g' : ℝ → ℝ) (hg : ∀ x, HasDerivAt g (g' x) x) (hc : Continuous g'), ∀ (k : ℕ) (a b : ℝ), a ≤ b → ⌊b⌋ - ⌊a⌋ = (k : ℤ) → ∫ x in a..b, (g x + P1 x * g' x) = P1 b * g b - P1 a * g a + ∑ n ∈ Finset.Ioc ⌊a⌋ ⌊b⌋, g n := by
    intro g g' hg hc
    have gc : Continuous g := continuous_iff_continuousAt.2 fun x => (hg x).continuousAt
    have hii : ∀ a b : ℝ, IntervalIntegrable (fun x => g x + P1 x * g' x) volume a b :=
      fun a b => (gc.intervalIntegrable a b).add (ii_P1_mul g' hc a b)
    intro k
    induction k with
    | zero =>
      intro a b hab hk
      have h : ⌊b⌋ = ⌊a⌋ := by omega
      rw [h, Finset.Ioc_self, Finset.sum_empty, add_zero,
        piece g g' hg hc ⌊a⌋ a b hab (Int.floor_le a)
          (by rw [← h]; exact (Int.lt_floor_add_one b).le)]
      have ea : P1 a = a - ⌊a⌋ - 1 / 2 := by rw [P1, Int.fract]
      have eb : P1 b = b - ⌊a⌋ - 1 / 2 := by rw [P1, Int.fract, h]
      rw [ea, eb]
    | succ k ih =>
      intro a b hab hk
      set n : ℤ := ⌊a⌋ with hn
      have hnb : (n : ℝ) + 1 ≤ b := by
        have : n + 1 ≤ ⌊b⌋ := by push_cast at hk; omega
        have := Int.le_floor.1 this; push_cast at this; exact this
      have han : a ≤ (n : ℝ) + 1 := (Int.lt_floor_add_one a).le
      rw [← integral_add_adjacent_intervals (hii a ((n : ℝ) + 1)) (hii ((n : ℝ) + 1) b)]
      have h1 := piece g g' hg hc n a ((n : ℝ) + 1) han (Int.floor_le a) le_rfl
      have h2 := ih ((n : ℝ) + 1) b hnb (by
        rw [show ((n : ℝ) + 1) = ((n + 1 : ℤ) : ℝ) by push_cast; ring, Int.floor_intCast]
        push_cast at hk; omega)
      rw [h1, h2, show ((n : ℝ) + 1) = ((n + 1 : ℤ) : ℝ) by push_cast; ring, Int.floor_intCast]
      have hP1 : P1 ((n + 1 : ℤ) : ℝ) = -1 / 2 := by rw [P1, Int.fract_intCast]; ring
      have hset : Finset.Ioc n ⌊b⌋ = insert (n + 1) (Finset.Ioc (n + 1) ⌊b⌋) := by
        ext x; simp only [Finset.mem_Ioc, Finset.mem_insert]
        constructor
        · intro h; omega
        · intro h; push_cast at hk; omega
      rw [hset, Finset.sum_insert (by simp), hP1]
      have ea : P1 a = a - n - 1 / 2 := by rw [P1, Int.fract]
      rw [ea]; push_cast; ring
  have Pk_eq_periodized : ∀ (k : ℕ) (x : ℝ), Pk k x = periodizedBernoulli k (x : UnitAddCircle) := by
    intro k x
    rw [Pk, periodizedBernoulli, ← AddCircle.coe_fract, AddCircle.liftIco_coe_apply]
    rw [zero_add]; exact ⟨Int.fract_nonneg x, Int.fract_lt_one x⟩
  have continuous_Pk : ∀ (k : ℕ) (hk : k ≠ 1), Continuous (Pk k) := by
    intro k hk
    have : Pk k = periodizedBernoulli k ∘ (fun x : ℝ => (x : UnitAddCircle)) := by
      ext x; exact Pk_eq_periodized k x
    rw [this]; exact (periodizedBernoulli.continuous hk).comp (AddCircle.continuous_mk' 1)
  have hasDerivAt_Pk : ∀ (k : ℕ) (x : ℝ) (hx : x ∉ Set.range (Int.cast : ℤ → ℝ)), HasDerivAt (Pk k) (k * Pk (k - 1) x) x := by
    intro k x hx
    set n := ⌊x⌋
    have hn : (n : ℝ) < x := lt_of_le_of_ne (Int.floor_le x) (fun h => hx ⟨n, h⟩)
    have hn1 : x < n + 1 := Int.lt_floor_add_one x
    have hev : (fun y => bernoulliFun k (y - n)) =ᶠ[nhds x] Pk k := by
      filter_upwards [Ioo_mem_nhds hn hn1] with y hy
      have : ⌊y⌋ = n := by rw [Int.floor_eq_iff]; exact ⟨hy.1.le, hy.2⟩
      rw [Pk, Int.fract, this]
    have hd := (hasDerivAt_bernoulliFun k (x - n)).comp x ((hasDerivAt_id x).sub_const (n : ℝ))
    simp only [id, mul_one] at hd
    have : Pk (k - 1) x = bernoulliFun (k - 1) (x - n) := by rw [Pk, Int.fract]
    rw [this]
    exact hd.congr_of_eventuallyEq hev.symm
  have abs_Pk_le : ∀ (k : ℕ), ∃ C, ∀ x, |Pk k x| ≤ C := by
    intro k
    obtain ⟨C, hC⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn
      ((Polynomial.continuous _).continuousOn : ContinuousOn (bernoulliFun k) (Set.Icc 0 1))
    refine ⟨C, fun x => ?_⟩
    have := hC (Int.fract x) ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩
    rwa [Real.norm_eq_abs] at this
  have measurable_Pk : ∀ (k : ℕ), Measurable (Pk k) := by
    intro k
    exact (Polynomial.continuous _).measurable.comp (measurable_fract (R := ℝ))
  have ii_Pk_mul : ∀ (k : ℕ) (G : ℝ → ℝ) (hc : Continuous G) (a b : ℝ), IntervalIntegrable (fun x => Pk k x * G x) volume a b := by
    intro k G hc a b
    obtain ⟨C, hC⟩ := abs_Pk_le k
    have hb : ∀ x, ‖Pk k x‖ ≤ C := fun x => by rw [Real.norm_eq_abs]; exact hC x
    have h := hc.intervalIntegrable (μ := volume) a b
    exact ⟨h.1.bdd_mul (measurable_Pk k).aestronglyMeasurable (Filter.Eventually.of_forall hb),
      h.2.bdd_mul (measurable_Pk k).aestronglyMeasurable (Filter.Eventually.of_forall hb)⟩
  have em_step : ∀ (k : ℕ) (hk : 2 ≤ k) (G G' : ℝ → ℝ) (hG : ∀ x, HasDerivAt G (G' x) x) (hc : Continuous G') (a b : ℝ) (hab : a ≤ b), ∫ x in a..b, Pk (k - 1) x * G x = (Pk k b * G b - Pk k a * G a) / k - (1 / k) * ∫ x in a..b, Pk k x * G' x := by
    intro k hk G G' hG hc a b hab
    have Gc : Continuous G := continuous_iff_continuousAt.2 fun x => (hG x).continuousAt
    have hk0 : (k : ℝ) ≠ 0 := by have : (2 : ℝ) ≤ k := by exact_mod_cast hk
                                 linarith
    have hF := integral_eq_of_hasDerivAt_off_countable_of_le (fun x => Pk k x * G x)
      (fun x => k * Pk (k - 1) x * G x + Pk k x * G' x) hab (Set.countable_range _)
      (((continuous_Pk k (by omega)).mul Gc).continuousOn)
      (fun x hx => by
        have := (hasDerivAt_Pk k x hx.2).mul (hG x)
        convert this using 1)
      (by
        have := ((ii_Pk_mul (k - 1) G Gc a b).const_mul (k : ℝ)).add (ii_Pk_mul k G' hc a b)
        simpa only [mul_assoc] using this)
    have hsplit : ∫ x in a..b, (k * Pk (k - 1) x * G x + Pk k x * G' x) =
        k * (∫ x in a..b, Pk (k - 1) x * G x) + ∫ x in a..b, Pk k x * G' x := by
      rw [integral_add (by
          have := (ii_Pk_mul (k - 1) G Gc a b).const_mul (k : ℝ)
          simpa only [mul_assoc] using this) (ii_Pk_mul k G' hc a b)]
      rw [← intervalIntegral.integral_const_mul]; simp only [mul_assoc]
    rw [hsplit] at hF
    try simp only at hF
    field_simp
    linarith
  have Pk_one : ∀ (x : ℝ), Pk 1 x = P1 x := by
    intro x
    simp [Pk, P1, bernoulliFun, Polynomial.bernoulli, Finset.sum_range_succ, bernoulli]
    ring
  have em2 : ∀ (g g' g'' : ℝ → ℝ) (hg : ∀ x, HasDerivAt g (g' x) x) (hg' : ∀ x, HasDerivAt g' (g'' x) x) (hc : Continuous g'') (a b : ℝ) (hab : a ≤ b), ∑ n ∈ Finset.Ioc ⌊a⌋ ⌊b⌋, g n = (∫ x in a..b, g x) + P1 a * g a - P1 b * g b + (Pk 2 b * g' b - Pk 2 a * g' a) / 2 - (1 / 2) * ∫ x in a..b, Pk 2 x * g'' x := by
    intro g g' g'' hg hg' hc a b hab
    have g'c : Continuous g' := continuous_iff_continuousAt.2 fun x => (hg' x).continuousAt
    have gc : Continuous g := continuous_iff_continuousAt.2 fun x => (hg x).continuousAt
    have h1 := em1 g g' hg g'c (⌊b⌋ - ⌊a⌋).toNat a b hab
      (by rw [Int.toNat_of_nonneg (by have := Int.floor_mono hab; omega)])
    rw [integral_add (gc.intervalIntegrable a b) (ii_P1_mul g' g'c a b)] at h1
    have h2 := em_step 2 le_rfl g' g'' hg' hc a b hab
    simp only [show (2 : ℕ) - 1 = 1 from rfl, Pk_one] at h2
    push_cast at h2
    linarith
  have g''c : Continuous g'' := continuous_iff_continuousAt.2 fun x => (hg'' x).continuousAt
  have h2 := em2 g g' g'' hg hg' g''c a b hab
  have h3 := em_step 3 (by norm_num) g'' g''' hg'' hc a b hab
  simp only [show (3 : ℕ) - 1 = 2 from rfl] at h3
  push_cast at h3
  rw [h2, h3]; ring

end QOU.EulerMaclaurin
