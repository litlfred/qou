import HeckeTemperleyLieb.TLPositiveTrace
import HeckeTemperleyLieb.TLSemisimpleQuotient
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# A positive Markov trace makes the parameter real or a root of unity

Let `δ = q + q⁻¹` be the loop value of the Temperley–Lieb tower, and let the normalised Markov trace
be positive on every number of strands: `τ (rev x · x) ≥ 0`, where `rev` reverses products, conjugates
scalars and fixes the generators. Then `q` is real or a root of unity (`real_or_root_of_unity`). If
moreover `τ (rev x · x) = 0` only for `x = 0`, then `q` is real (`real_of_faithful`).

This is the necessity half of the theorem of Jones on the values of the index, read at the level of
`q`. The proof tests positivity on the Jones–Wenzl projectors only. The trace of the projector on
`k + 1` strands is `[k + 2] / δ ^ (k + 1)`.

* If one of these numbers vanishes, `q` is a root of unity.
* If none does, all are positive, and then `δ² ≥ 4` (`four_mul_le_one`): otherwise the ratios of
  neighbouring numbers would decrease by at least a fixed amount in every step.
* If `δ² ≥ 4`, the square of `q - q⁻¹` is not negative, so `q - q⁻¹` and `q` are real.

## The rings

`K` is a commutative ring with an involution and an order for which `star a * a ≥ 0`, without zero
divisors. Its real elements are the image of an Archimedean ordered ring `F` under `r : F →+* K`, and
positive elements of `F` are units. The example is `F = ℝ`, `K = ℂ`. Nothing is divided, and the
algebra is over commutative rings. The Archimedean property cannot be dropped: if `4 - δ²` is a
positive infinitesimal, all the traces above are positive.

-- Ref: [jones1983] V. F. R. Jones, Index for subfactors, Invent. Math. 72 (1983) 1–25
-/

namespace QOU.MathlibExt.TemperleyLiebMarkov

open QOU.MathlibExt.TemperleyLieb

/-! ## The numerical sequence -/

section Numbers

variable {F : Type*} [CommRing F]

/-- The normalised quantum integer `[k + 1] · c ^ k`; for `c = 1 / d` it is the trace of the
Jones–Wenzl projector on `k` strands. -/
def normInt (d c : F) (k : ℕ) : F := qint d (k + 1) * c ^ k

theorem normInt_zero (d c : F) : normInt d c 0 = 1 := by simp [normInt]

theorem normInt_one {d c : F} (h : d * c = 1) : normInt d c 1 = 1 := by
  simp [normInt, qint_two, h]

theorem normInt_add_two {d c : F} (h : d * c = 1) (k : ℕ) :
    normInt d c (k + 2) = normInt d c (k + 1) - c ^ 2 * normInt d c k := by
  unfold normInt
  rw [show k + 2 + 1 = (k + 1) + 2 by ring, qint_add_two]
  linear_combination (qint d (k + 2) * c ^ (k + 1)) * h

variable [LinearOrder F] [IsStrictOrderedRing F] [Archimedean F]

/-- **If all normalised quantum integers are positive, `4 c² ≤ 1`.** Otherwise the ratio of
neighbours drops by at least `c² - 1/4` in every step. -/
theorem four_mul_le_one {d c : F} (h : d * c = 1) (hpos : ∀ k, 0 < normInt d c k) :
    4 * c ^ 2 ≤ 1 := by
  by_contra hlt
  have hη : 0 < 4 * c ^ 2 - 1 := sub_pos.mpr (not_le.mp hlt)
  have key : ∀ k : ℕ, 4 * normInt d c (k + 1) ≤
      (4 - k * (4 * c ^ 2 - 1)) * normInt d c k := by
    intro k
    induction k with
    | zero => simp [normInt_zero, normInt_one h]
    | succ k ih =>
      have ha := hpos k
      have hb := hpos (k + 1)
      set a := normInt d c k
      set b := normInt d c (k + 1)
      set η := 4 * c ^ 2 - 1 with hηd
      set e : F := 4 - k * η with he
      have hk0 : (0 : F) ≤ k * η := mul_nonneg (Nat.cast_nonneg k) hη.le
      -- `e` is positive because `b` is
      have hepos : 0 < e := by
        by_contra hn
        have := mul_nonpos_of_nonpos_of_nonneg (not_lt.mp hn) ha.le
        linarith
      have h1 : 0 ≤ (4 - e) + η := by linarith
      have h2 := mul_le_mul_of_nonneg_left ih h1
      -- `(4 - e + η) e ≤ 4 + 4 η`
      have h3 : ((4 - e) + η) * e ≤ 4 + 4 * η := by
        nlinarith [sq_nonneg (e - 2), mul_nonneg hη.le hk0]
      have h4 := mul_le_mul_of_nonneg_right h3 ha.le
      rw [show k + 1 + 1 = k + 2 by ring, normInt_add_two h]
      push_cast
      have h5 : 4 * c ^ 2 = 1 + η := by rw [hηd]; ring
      have h6 : 4 * (c ^ 2 * a) = (1 + η) * a := by rw [← h5]; ring
      have h7 : (k : F) * η = 4 - e := by rw [he]; ring
      have goal' : 4 * (b - c ^ 2 * a) - (4 - (k + 1) * η) * b
          = ((4 - e) + η) * b - 4 * (c ^ 2 * a) := by rw [← h7]; ring
      have : ((4 - e) + η) * (4 * b) ≤ 4 * ((1 + η) * a) := by
        calc ((4 - e) + η) * (4 * b) ≤ ((4 - e) + η) * (e * a) := h2
          _ = ((4 - e) + η) * e * a := by ring
          _ ≤ (4 + 4 * η) * a := h4
          _ = 4 * ((1 + η) * a) := by ring
      nlinarith
  obtain ⟨n, hn⟩ := Archimedean.arch 4 hη
  rw [nsmul_eq_mul] at hn
  have h1 := key n
  have h2 := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hn) (hpos n).le
  linarith [hpos (n + 1)]

end Numbers

/-! ## Positivity tested on the projectors -/

section Projectors

variable {K : Type*} [CommRing K] [StarRing K] {δ ε : K}

/-- The augmentation of the reversed element is the conjugate of the augmentation. -/
theorem aug_rev (hδ : star δ = δ) {n : ℕ} (x : TLFin K δ n) :
    augmentation K δ adjFin (rev hδ x) = star (augmentation K δ adjFin x) := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [rev_e, augmentation_e, star_zero]
  | algebraMap c => rw [rev_algebraMap, AlgHom.commutes, AlgHom.commutes]; rfl
  | add y z _ _ hy hz => rw [map_add, map_add, map_add, hy, hz, star_add]
  | mul y z _ _ hy hz => rw [rev_mul, map_mul, map_mul, hy, hz, star_mul]

/-- The trace form on a Jones–Wenzl projector is its trace. -/
theorem tau_rev_jw (T : MarkovTower δ ε) (hδ : star δ = δ) {n : ℕ} (hS : JWSpec δ n) :
    T.τ n (rev hδ (jw δ n) * jw δ n) = T.τ n (jw δ n) := by
  rw [T.tr_comm, mul_eq_aug_smul hS.1, aug_rev, QOU.HeckeTemperleyLieb.TLSemisimpleQuotient.aug_jw,
    star_one, one_smul]

omit [StarRing K] in
theorem map_qint {F : Type*} [CommRing F] (r : F →+* K) (d : F) :
    ∀ k, r (qint d k) = qint (r d) k ∧ r (qint d (k + 1)) = qint (r d) (k + 1)
  | 0 => by simp
  | k + 1 => ⟨(map_qint r d k).2, by
      rw [qint_add_two, qint_add_two, map_sub, map_mul, (map_qint r d k).1, (map_qint r d k).2]⟩

omit [StarRing K] in
/-- `(q - q⁻¹) [k] = q ^ k - q⁻ᵏ`. -/
theorem sub_mul_qint {q qi : K} (hq : q * qi = 1) :
    ∀ k, (q - qi) * qint (q + qi) k = q ^ k - qi ^ k ∧
      (q - qi) * qint (q + qi) (k + 1) = q ^ (k + 1) - qi ^ (k + 1)
  | 0 => by simp
  | k + 1 => ⟨(sub_mul_qint hq k).2, by
      rw [qint_add_two]
      linear_combination (q + qi) * (sub_mul_qint hq k).2 - (sub_mul_qint hq k).1
        + (q ^ k - qi ^ k) * hq⟩

omit [StarRing K] in
/-- If `[k] = 0` then `q ^ (2k) = 1`. -/
theorem pow_two_mul_eq_one {q qi : K} (hq : q * qi = 1) {k : ℕ} (h0 : qint (q + qi) k = 0) :
    q ^ (2 * k) = 1 := by
  have h1 := (sub_mul_qint hq k).1
  rw [h0, mul_zero] at h1
  have h2 : q ^ k * qi ^ k = 1 := by rw [← mul_pow, hq, one_pow]
  rw [two_mul, pow_add]
  linear_combination h2 - q ^ k * h1

end Projectors

/-! ## The theorem -/

section Reality

variable {K : Type*} [CommRing K] [StarRing K] [PartialOrder K] [StarOrderedRing K]
  [NoZeroDivisors K] [Nontrivial K]
variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] [Archimedean F]

omit [StarOrderedRing K] [NoZeroDivisors K] in
/-- **Positivity on every number of strands leaves two cases**: a quantum integer `[k]`, `k ≥ 3`,
vanishes, and then the trace form has the null vector `p ≠ 0` with `τ (rev p · p) = 0`; or
`δ² ≥ 4`. -/
theorem exists_null_or_four_le (r : F →+* K) (hr : ∀ x, 0 ≤ r x ↔ 0 ≤ x)
    (hU : ∀ x : F, 0 < x → IsUnit x) {d c : F} (hdc : d * c = 1)
    (T : MarkovTower (r d) (r c)) (hδ : star (r d) = r d) (hT : ∀ n, Positive T hδ n) :
    (∃ n, qint (r d) (n + 3) = 0 ∧
      ∃ p : TLFin K (r d) (n + 1), p ≠ 0 ∧ T.τ (n + 1) (rev hδ p * p) = 0) ∨ 4 ≤ d ^ 2 := by
  have hdc' : r d * r c = 1 := by rw [← map_mul, hdc, map_one]
  -- the trace of the projector, as long as the earlier numbers are positive
  have step : ∀ n, (∀ k ≤ n, 0 < normInt d c k) →
      T.τ n (rev hδ (jw (r d) n) * jw (r d) n) = r (normInt d c (n + 1)) := fun n hn => by
    have hg : ∀ k ≤ n, IsUnit (qint (r d) (k + 1)) := fun k hk => by
      rw [← (map_qint r d k).2]
      exact (isUnit_of_mul_isUnit_left (hU _ (hn k hk))).map r
    have hS : ∀ m ≤ n, JWSpec (r d) m := fun m hm =>
      jw_spec_of_isUnit _ m fun k hk => hg k (hk.trans hm)
    rw [tau_rev_jw T hδ (hS n le_rfl), tau_jw_of_isUnit T hdc' n hg hS, normInt, map_mul, map_pow,
      (map_qint r d (n + 1)).2]
  by_cases hall : ∀ k, 0 < normInt d c k
  · right
    have h4 := four_mul_le_one hdc hall
    have h1 : d ^ 2 * c ^ 2 = 1 := by rw [← mul_pow, hdc, one_pow]
    nlinarith [mul_le_mul_of_nonneg_left h4 (sq_nonneg d)]
  · left
    -- the first index at which positivity fails
    have hex : ∃ m, (∀ k ≤ m, 0 < normInt d c k) ∧ ¬ 0 < normInt d c (m + 1) := by
      by_contra hne
      refine hall fun k => ?_
      have : ∀ m, ∀ k ≤ m, 0 < normInt d c k := by
        intro m
        induction m with
        | zero =>
          intro k hk
          rw [Nat.le_zero.mp hk, normInt_zero]; exact one_pos
        | succ m ih =>
          intro k hk
          rcases Nat.le_succ_iff.mp hk with h | h
          · exact ih k h
          · rw [h]
            by_contra hn
            exact hne ⟨m, ih, hn⟩
      exact this k k le_rfl
    obtain ⟨m, hm, hm1⟩ := hex
    have h0 : normInt d c (m + 1) = 0 := by
      refine le_antisymm (not_lt.mp hm1) ((hr _).mp ?_)
      rw [← step m hm]; exact hT m _
    obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := by
      rcases m with - | n
      · rw [zero_add, normInt_one hdc] at h0; exact absurd h0 one_ne_zero
      · exact ⟨n, rfl⟩
    refine ⟨n, ?_, jw (r d) (n + 1), QOU.HeckeTemperleyLieb.TLSemisimpleQuotient.jw_ne_zero _ _, ?_⟩
    · have hc : IsUnit (c ^ (n + 2)) := (IsUnit.of_mul_eq_one (a := c) d (by rw [mul_comm, hdc])).pow _
      have : qint d (n + 3) = 0 := (hc.mul_left_eq_zero).mp h0
      rw [← (map_qint r d (n + 3)).1, this, map_zero]
    · rw [step _ hm, h0, map_zero]

include F in
omit [Archimedean F] [Nontrivial K] in
/-- **If `δ = q + q⁻¹` is real with `δ² ≥ 4`, then `q` is real.** -/
theorem star_eq_of_four_le (r : F →+* K) (hr : ∀ x, 0 ≤ r x ↔ 0 ≤ x) {q qi : K} (hq : q * qi = 1)
    {d : F} (hd : r d = q + qi) (hδ : star (r d) = r d) (h4 : 4 ≤ d ^ 2) : star q = q := by
  have h2 : (2 : K) ≠ 0 := fun h => by
    have : (0 : K) ≤ r (-2) := by rw [map_neg, map_ofNat, h, neg_zero]
    have := (hr _).mp this
    norm_num at this
  have hsum : star q + star qi = q + qi := by rw [← star_add, ← hd, hδ]
  have hsq : (q - qi) ^ 2 = r (d ^ 2 - 4) := by
    rw [map_sub, map_pow, hd, map_ofNat]; linear_combination (-4) * hq
  have hnn : 0 ≤ (q - qi) ^ 2 := by rw [hsq, hr]; linarith
  have hstar : star ((q - qi) ^ 2) = (q - qi) ^ 2 := by
    rw [hsq, map_sub, map_pow, map_ofNat, star_sub, star_pow, hδ, star_ofNat]
  have hprod : (star (q - qi) - (q - qi)) * (star (q - qi) + (q - qi)) = 0 := by
    rw [star_pow] at hstar; linear_combination hstar
  have hreal : star (q - qi) = q - qi := by
    rcases mul_eq_zero.mp hprod with h | h
    · exact sub_eq_zero.mp h
    · have hneg : star (q - qi) = -(q - qi) := eq_neg_of_add_eq_zero_left h
      have h1 := star_mul_self_nonneg (q - qi)
      rw [hneg, neg_mul, ← sq] at h1
      have h0 : (q - qi) ^ 2 = 0 := le_antisymm (neg_nonneg.mp h1) hnn
      rw [pow_eq_zero_iff two_ne_zero] at h0
      rw [h0, star_zero]
  rw [star_sub] at hreal
  exact mul_left_cancel₀ h2 (by linear_combination hsum + hreal)

variable (r : F →+* K) (hr : ∀ x, 0 ≤ r x ↔ 0 ≤ x) (hsa : ∀ a : K, star a = a → ∃ x, r x = a)
  (hU : ∀ x : F, 0 < x → IsUnit x) {q qi ε : K} (hq : q * qi = 1) (hε : (q + qi) * ε = 1)
  (T : MarkovTower (q + qi) ε) (hδ : star (q + qi) = q + qi)

include hr hsa hU hq hε in
/-- The common part of the two theorems. -/
theorem null_or_real (hT : ∀ n, Positive T hδ n) :
    (∃ n, qint (q + qi) (n + 3) = 0 ∧
      ∃ p : TLFin K (q + qi) (n + 1), p ≠ 0 ∧ T.τ (n + 1) (rev hδ p * p) = 0) ∨ star q = q := by
  obtain ⟨d, hd⟩ := hsa _ hδ
  have hεs : star ε = ε := by
    have h1 : (q + qi) * star ε = 1 := by
      have := congrArg star hε
      rwa [star_mul, hδ, star_one, mul_comm] at this
    calc star ε = star ε * ((q + qi) * ε) := by rw [hε, mul_one]
      _ = ((q + qi) * star ε) * ε := by ring
      _ = ε := by rw [h1, one_mul]
  obtain ⟨c, rfl⟩ := hsa _ hεs
  have hinj : Function.Injective r := (injective_iff_map_eq_zero r).mpr fun x hx =>
    le_antisymm (neg_nonneg.mp ((hr _).mp (by rw [map_neg, hx, neg_zero])))
      ((hr _).mp (by rw [hx]))
  have hdc : d * c = 1 := hinj (by rw [map_mul, hd, hε, map_one])
  generalize hx : q + qi = x at *
  subst hd
  rcases exists_null_or_four_le r hr hU hdc T hδ hT with h | h
  · exact Or.inl h
  · exact Or.inr (star_eq_of_four_le r hr hq hx.symm hδ h)

include hr hsa hU hq hε in
/-- **A trace that is positive on every number of strands makes `q` real or a root of unity.** -/
theorem real_or_root_of_unity (hT : ∀ n, Positive T hδ n) :
    star q = q ∨ ∃ k, 3 ≤ k ∧ q ^ (2 * k) = 1 := by
  rcases null_or_real r hr hsa hU hq hε T hδ hT with ⟨n, h0, -⟩ | h
  · exact Or.inr ⟨n + 3, by omega, pow_two_mul_eq_one hq h0⟩
  · exact Or.inl h

include hr hsa hU hq hε in
/-- **A trace that is strictly positive on every number of strands makes `q` real.** -/
theorem real_of_faithful (hT : ∀ n, Positive T hδ n)
    (hF : ∀ n (x : TLFin K (q + qi) n), T.τ n (rev hδ x * x) = 0 → x = 0) : star q = q := by
  rcases null_or_real r hr hsa hU hq hε T hδ hT with ⟨n, -, p, hp, h0⟩ | h
  · exact absurd (hF _ _ h0) hp
  · exact h

end Reality

end QOU.MathlibExt.TemperleyLiebMarkov
