import QOU.Transcendental.MassTheory.LiTwoFiveTermLogForm
import QOU.Transcendental.MassTheory.SymQIntReciprocalBound
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Topology.Order.Compact

/-!
# The `q`-Rogers pentagon: the Rogers relation up to `O((q-1)²)`

Content sibling of `prop:q-rogers-pentagon-archimedean`. For real `q > 0` put

    Li₂^q(z) = Σ_{n ≥ 1} zⁿ / (n [n]_q),      log_q(x) = Σ_{n ≥ 1} (-1)^{n+1} (x-1)ⁿ / [n]_q,

with the symmetric `q`-integer `[n]_q` (`SymQIntReciprocalBound.symQInt`). For every
compact `K ⊆ (0,1)²` there is a constant `C` such that for all `q ≥ 1/2` and all
`(u, v) ∈ K`, with `α = u(1-v)/(1-uv)` and `β = v(1-u)/(1-uv)`,

    | Li₂^q u + Li₂^q v - Li₂^q (uv) - Li₂^q α - Li₂^q β
        - log_q ((1-u)/(1-uv)) · log_q ((1-v)/(1-uv)) |  ≤  C (q - 1)²

(`qRogers_pentagon_estimate`). How the pieces fit:

* At `q = 1` the expression vanishes: that is the Rogers–Abel relation in log-product
  form, `LiTwoFiveTermLogForm.liTwo_fiveTerm`.
* Every coefficient moves at second order: `|1/[n]_q - 1/n| ≤ n (log q)²`
  (`SymQIntReciprocalBound.inv_symQInt_bound`). So on `|z| ≤ r < 1`,
  `|Li₂^q z - Li₂ z| ≤ (log q)² Σ rⁿ` and `|log_q x - log x| ≤ (log q)² Σ (n+1) rⁿ`
  for `|x - 1| ≤ r`, while `|log_q x|, |log x| ≤ Σ rⁿ`.
* On `K` the five dilogarithm arguments and both `|x - 1|` (which are `α` and `β`)
  are at most one `r < 1`, the maximum on `K` of a continuous function.
* `(log q)² ≤ 4 (q-1)²` for `q ≥ 1/2`.

Archimedean step: T2 `qRogers_pentagon_estimate` (the two `q`-series summed at a real
point, with the uniform second-order rate).

Ref: [rogers1907] [abel1826] [lewin1981] §1.6; [leitner2026] prop:q-rogers-pentagon-archimedean
-/

namespace QOU.Transcendental.MassTheory.QRogersPentagonEstimate

open QPochhammer SymQIntReciprocalBound LiTwoFiveTermLogForm

/-- The `q`-dilogarithm `Li₂^q(z) = Σ_{n ≥ 1} zⁿ / (n [n]_q)` (index shifted by one). -/
noncomputable def Li2q (q z : ℝ) : ℝ :=
  ∑' n : ℕ, z ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1))

/-- The `q`-logarithm `log_q(x) = Σ_{n ≥ 1} (-1)^{n+1} (x-1)ⁿ / [n]_q` (index shifted by one). -/
noncomputable def logq (q x : ℝ) : ℝ :=
  ∑' n : ℕ, (-1) ^ n * (x - 1) ^ (n + 1) / symQInt q (n + 1)

/-- **`q`-Rogers pentagon, uniform `O((q-1)²)` form.** On every compact `K ⊆ (0,1)²`,
the `q`-deformed five-term expression differs from the `log_q`-product correction by at
most `C (q-1)²`, for all `q ≥ 1/2`. -/
theorem qRogers_pentagon_estimate (K : Set (ℝ × ℝ)) (hK : IsCompact K)
    (hK01 : ∀ p ∈ K, 0 < p.1 ∧ p.1 < 1 ∧ 0 < p.2 ∧ p.2 < 1) :
    ∃ C : ℝ, ∀ q : ℝ, 1 / 2 ≤ q → ∀ p ∈ K,
      |Li2q q p.1 + Li2q q p.2 - Li2q q (p.1 * p.2)
          - Li2q q (p.1 * (1 - p.2) / (1 - p.1 * p.2))
          - Li2q q (p.2 * (1 - p.1) / (1 - p.1 * p.2))
        - logq q ((1 - p.1) / (1 - p.1 * p.2)) * logq q ((1 - p.2) / (1 - p.1 * p.2))|
        ≤ C * (q - 1) ^ 2 := by
  rcases K.eq_empty_or_nonempty with hE | hne
  · exact ⟨0, fun q _ p hp => by simp [hE] at hp⟩
  -- the radius `r < 1` bounding every argument on `K`
  have hden : ∀ p ∈ K, 0 < 1 - p.1 * p.2 := fun p hp => by
    obtain ⟨h1, h2, h3, h4⟩ := hK01 p hp
    nlinarith [mul_lt_mul_of_pos_left h4 h1]
  let f : ℝ × ℝ → ℝ := fun p => max (max p.1 p.2)
    (max (p.1 * (1 - p.2) / (1 - p.1 * p.2)) (p.2 * (1 - p.1) / (1 - p.1 * p.2)))
  have hfc : ContinuousOn f K := by
    have hd : ∀ p ∈ K, 1 - p.1 * p.2 ≠ 0 := fun p hp => ne_of_gt (hden p hp)
    have hmx : ∀ {g₁ g₂ : ℝ × ℝ → ℝ}, ContinuousOn g₁ K → ContinuousOn g₂ K →
        ContinuousOn (fun p => max (g₁ p) (g₂ p)) K := fun h₁ h₂ =>
      continuous_max.comp_continuousOn (h₁.prodMk h₂)
    exact hmx (hmx (by fun_prop) (by fun_prop))
      (hmx (ContinuousOn.div (by fun_prop) (by fun_prop) hd)
        (ContinuousOn.div (by fun_prop) (by fun_prop) hd))
  obtain ⟨p₀, hp₀, hmax⟩ := hK.exists_isMaxOn hne hfc
  set r := f p₀ with hr_def
  have hargs : ∀ p ∈ K, p.1 ≤ r ∧ p.2 ≤ r ∧ p.1 * (1 - p.2) / (1 - p.1 * p.2) ≤ r ∧
      p.2 * (1 - p.1) / (1 - p.1 * p.2) ≤ r := by
    intro p hp
    have := hmax hp
    simp only [Set.mem_setOf_eq, f] at this
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      exact le_trans (by simp) this
  have hlt1 : ∀ p ∈ K, p.1 * (1 - p.2) / (1 - p.1 * p.2) < 1 ∧
      p.2 * (1 - p.1) / (1 - p.1 * p.2) < 1 := by
    intro p hp
    obtain ⟨h1, h2, h3, h4⟩ := hK01 p hp
    have hd := hden p hp
    constructor
    · rw [div_lt_one hd]; nlinarith
    · rw [div_lt_one hd]; nlinarith
  have hr1 : r < 1 := by
    obtain ⟨h1, h2, h3, h4⟩ := hK01 p₀ hp₀
    obtain ⟨h5, h6⟩ := hlt1 p₀ hp₀
    simp only [hr_def, f, max_lt_iff]
    exact ⟨⟨h2, h4⟩, h5, h6⟩
  have hr0 : 0 ≤ r := le_trans (hK01 p₀ hp₀).1.le (hargs p₀ hp₀).1
  -- series constants
  have hG : Summable (fun n : ℕ => r ^ n) := summable_geometric_of_lt_one hr0 hr1
  have hrn : ‖r‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg hr0]; exact hr1
  have hG2 : Summable (fun n : ℕ => ((n : ℝ) + 1) * r ^ n) := by
    have h1 := summable_pow_mul_geometric_of_norm_lt_one 1 hrn
    simp only [pow_one] at h1
    simpa [add_mul] using h1.add hG
  set G := ∑' n : ℕ, r ^ n
  set G2 := ∑' n : ℕ, ((n : ℝ) + 1) * r ^ n
  have hG0 : 0 ≤ G := tsum_nonneg fun n => pow_nonneg hr0 n
  have hG20 : 0 ≤ G2 := tsum_nonneg fun n => mul_nonneg (by positivity) (pow_nonneg hr0 n)
  -- generic comparison of a series against a summable majorant
  have habs : ∀ a w : ℕ → ℝ, Summable w → (∀ n, |a n| ≤ w n) →
      Summable a ∧ |∑' n, a n| ≤ ∑' n, w n := by
    intro a w hw ha
    have hsa : Summable (fun n => ‖a n‖) :=
      Summable.of_nonneg_of_le (fun n => norm_nonneg _) (fun n => by simpa using ha n) hw
    refine ⟨hsa.of_norm, ?_⟩
    calc |∑' n, a n| = ‖∑' n, a n‖ := (Real.norm_eq_abs _).symm
      _ ≤ ∑' n, ‖a n‖ := norm_tsum_le_tsum_norm hsa
      _ ≤ ∑' n, w n := hsa.tsum_le_tsum (fun n => by simpa using ha n) hw
  -- coefficient bounds
  have hcoef : ∀ q : ℝ, 0 < q → ∀ n : ℕ,
      0 < (symQInt q (n + 1))⁻¹ ∧ (symQInt q (n + 1))⁻¹ ≤ ((n : ℝ) + 1)⁻¹ ∧
        |(symQInt q (n + 1))⁻¹ - ((n : ℝ) + 1)⁻¹| ≤ ((n : ℝ) + 1) * Real.log q ^ 2 := by
    intro q hq n
    obtain ⟨h1, h2, h3⟩ := inv_symQInt_bound hq (n := n + 1) (by omega)
    push_cast at h1 h2 h3
    refine ⟨h1, h2, ?_⟩
    rw [abs_sub_comm, abs_of_nonneg (by linarith)]
    exact h3
  have hpow : ∀ z : ℝ, |z| ≤ r → ∀ n : ℕ, |z| ^ (n + 1) ≤ r ^ n := fun z hz n =>
    le_trans (pow_le_pow_left₀ (abs_nonneg z) hz _)
      (by rw [pow_succ]; exact mul_le_of_le_one_right (pow_nonneg hr0 n) hr1.le)
  -- dilogarithm comparison
  have hLi : ∀ q : ℝ, 0 < q → ∀ z : ℝ, |z| ≤ r →
      |Li2q q z - LiTwo z| ≤ Real.log q ^ 2 * G := by
    intro q hq z hz
    have hinv1 : ∀ n : ℕ, ((n : ℝ) + 1)⁻¹ ≤ 1 := fun n =>
      inv_le_one_of_one_le₀ (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
    have hA := habs (fun n => z ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1)))
      (fun n => r ^ n) hG (fun n => by
        beta_reduce
        obtain ⟨c0, c1, -⟩ := hcoef q hq n
        rw [div_eq_mul_inv, mul_inv, abs_mul, abs_mul, abs_pow, abs_of_pos c0,
          abs_of_pos (by positivity : (0 : ℝ) < ((n : ℝ) + 1)⁻¹)]
        calc |z| ^ (n + 1) * (((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹)
            ≤ |z| ^ (n + 1) * (1 * 1) := by
              gcongr
              · exact hinv1 n
              · exact c1.trans (hinv1 n)
          _ ≤ r ^ n := by rw [mul_one, mul_one]; exact hpow z hz n)
    have hB := habs (fun n => z ^ (n + 1) / ((n : ℝ) + 1) ^ 2) (fun n => r ^ n) hG (fun n => by
        beta_reduce
        rw [abs_div, abs_pow, abs_of_pos (by positivity : (0 : ℝ) < ((n : ℝ) + 1) ^ 2)]
        calc |z| ^ (n + 1) / ((n : ℝ) + 1) ^ 2 ≤ |z| ^ (n + 1) :=
              div_le_self (by positivity) (by nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
          _ ≤ r ^ n := hpow z hz n)
    have hD := habs (fun n => z ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1))
        - z ^ (n + 1) / ((n : ℝ) + 1) ^ 2) (fun n => Real.log q ^ 2 * r ^ n)
      (hG.mul_left _) (fun n => by
        beta_reduce
        obtain ⟨-, -, c2⟩ := hcoef q hq n
        have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [show z ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1))
              - z ^ (n + 1) / ((n : ℝ) + 1) ^ 2
            = z ^ (n + 1) * ((n : ℝ) + 1)⁻¹ * ((symQInt q (n + 1))⁻¹ - ((n : ℝ) + 1)⁻¹) by
              rw [div_eq_mul_inv, div_eq_mul_inv, mul_inv, ← inv_pow]; ring,
          abs_mul, abs_mul, abs_pow, abs_of_pos (inv_pos.mpr hn1)]
        calc |z| ^ (n + 1) * ((n : ℝ) + 1)⁻¹ * |(symQInt q (n + 1))⁻¹ - ((n : ℝ) + 1)⁻¹|
            ≤ |z| ^ (n + 1) * ((n : ℝ) + 1)⁻¹ * (((n : ℝ) + 1) * Real.log q ^ 2) := by
              gcongr
          _ = |z| ^ (n + 1) * Real.log q ^ 2 := by
              rw [mul_assoc, ← mul_assoc ((n : ℝ) + 1)⁻¹, inv_mul_cancel₀ (ne_of_gt hn1),
                one_mul]
          _ ≤ Real.log q ^ 2 * r ^ n := by
              rw [mul_comm]; exact mul_le_mul_of_nonneg_left (hpow z hz n) (sq_nonneg _))
    unfold Li2q LiTwo
    rw [← hA.1.tsum_sub hB.1]
    calc _ ≤ _ := hD.2
      _ = Real.log q ^ 2 * G := tsum_mul_left
  -- logarithm comparison
  have hLog : ∀ q : ℝ, 0 < q → ∀ x : ℝ, |x - 1| ≤ r →
      |logq q x - Real.log x| ≤ Real.log q ^ 2 * G2 ∧ |logq q x| ≤ G ∧ |Real.log x| ≤ G := by
    intro q hq x hx
    set y := x - 1 with hy
    have hy1 : |-y| < 1 := by rw [abs_neg]; exact lt_of_le_of_lt hx hr1
    have hcl := (Real.hasSum_pow_div_log_of_abs_lt_one hy1).neg
    have hx1 : x = 1 - -y := by rw [hy]; ring
    rw [neg_neg, ← hx1] at hcl
    have hcl' : HasSum (fun n : ℕ => (-1) ^ n * y ^ (n + 1) / ((n : ℝ) + 1)) (Real.log x) := by
      convert hcl using 1
      funext n
      rw [neg_pow y (n + 1), pow_succ (-1 : ℝ) n]
      ring
    have hA := habs (fun n => (-1) ^ n * y ^ (n + 1) / symQInt q (n + 1)) (fun n => r ^ n) hG
      (fun n => by
        beta_reduce
        obtain ⟨c0, c1, -⟩ := hcoef q hq n
        have hinv1 : ((n : ℝ) + 1)⁻¹ ≤ 1 :=
          inv_le_one_of_one_le₀ (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
        rw [div_eq_mul_inv, abs_mul, abs_mul, abs_pow, abs_pow, abs_neg, abs_one, one_pow,
          one_mul, abs_of_pos c0]
        calc |y| ^ (n + 1) * (symQInt q (n + 1))⁻¹ ≤ |y| ^ (n + 1) * 1 := by
              gcongr; exact c1.trans hinv1
          _ ≤ r ^ n := by rw [mul_one]; exact hpow y hx n)
    have hB := habs (fun n => (-1) ^ n * y ^ (n + 1) / ((n : ℝ) + 1)) (fun n => r ^ n) hG
      (fun n => by
        beta_reduce
        rw [abs_div, abs_mul, abs_pow, abs_pow, abs_neg, abs_one, one_pow, one_mul,
          abs_of_pos (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
        calc |y| ^ (n + 1) / ((n : ℝ) + 1) ≤ |y| ^ (n + 1) :=
              div_le_self (by positivity) (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
          _ ≤ r ^ n := hpow y hx n)
    have hD := habs (fun n => (-1) ^ n * y ^ (n + 1) / symQInt q (n + 1)
        - (-1) ^ n * y ^ (n + 1) / ((n : ℝ) + 1)) (fun n => Real.log q ^ 2 * (((n : ℝ) + 1) * r ^ n))
      (hG2.mul_left _) (fun n => by
        beta_reduce
        obtain ⟨-, -, c2⟩ := hcoef q hq n
        rw [show (-1) ^ n * y ^ (n + 1) / symQInt q (n + 1) - (-1) ^ n * y ^ (n + 1) / ((n : ℝ) + 1)
            = (-1) ^ n * y ^ (n + 1) * ((symQInt q (n + 1))⁻¹ - ((n : ℝ) + 1)⁻¹) by
              rw [div_eq_mul_inv, div_eq_mul_inv]; ring,
          abs_mul, abs_mul, abs_pow, abs_pow, abs_neg, abs_one, one_pow, one_mul]
        calc |y| ^ (n + 1) * |(symQInt q (n + 1))⁻¹ - ((n : ℝ) + 1)⁻¹|
            ≤ r ^ n * (((n : ℝ) + 1) * Real.log q ^ 2) :=
              mul_le_mul (hpow y hx n) c2 (abs_nonneg _) (pow_nonneg hr0 n)
          _ = Real.log q ^ 2 * (((n : ℝ) + 1) * r ^ n) := by ring)
    have hlogx : Real.log x = ∑' n : ℕ, (-1) ^ n * y ^ (n + 1) / ((n : ℝ) + 1) := hcl'.tsum_eq.symm
    refine ⟨?_, ?_, ?_⟩
    · unfold logq
      rw [hlogx, ← hA.1.tsum_sub hB.1]
      calc _ ≤ _ := hD.2
        _ = Real.log q ^ 2 * G2 := tsum_mul_left
    · exact hA.2
    · rw [hlogx]; exact hB.2
  -- `(log q)² ≤ 4 (q - 1)²` for `q ≥ 1/2`
  have hlogq : ∀ q : ℝ, 1 / 2 ≤ q → Real.log q ^ 2 ≤ 4 * (q - 1) ^ 2 := by
    intro q hq
    have hq0 : 0 < q := by linarith
    have h1 := Real.log_le_sub_one_of_pos hq0
    have h2 := Real.one_sub_inv_le_log_of_pos hq0
    rcases le_or_gt 1 q with hq1 | hq1
    · have h3 : 0 ≤ Real.log q := Real.log_nonneg hq1
      nlinarith
    · have h3 : Real.log q < 0 := Real.log_neg hq0 hq1
      have h4 : 2 * (q - 1) ≤ 1 - q⁻¹ := by
        rw [show 1 - q⁻¹ = (q - 1) * q⁻¹ by
          rw [sub_mul, mul_inv_cancel₀ (ne_of_gt hq0), one_mul]]
        have : q⁻¹ ≤ 2 := by
          rw [inv_le_comm₀ hq0 (by norm_num)]; linarith
        nlinarith
      nlinarith
  -- assemble
  refine ⟨4 * (5 * G + 2 * (G * G2)), fun q hq p hp => ?_⟩
  have hq0 : 0 < q := by linarith
  obtain ⟨hu0, hu1, hv0, hv1⟩ := hK01 p hp
  obtain ⟨hur, hvr, har, hbr⟩ := hargs p hp
  have hd := hden p hp
  set u := p.1
  set v := p.2
  have hα0 : 0 < u * (1 - v) / (1 - u * v) := div_pos (mul_pos hu0 (by linarith)) hd
  have hβ0 : 0 < v * (1 - u) / (1 - u * v) := div_pos (mul_pos hv0 (by linarith)) hd
  have hab : ∀ z : ℝ, 0 < z → z ≤ r → |z| ≤ r := fun z hz hzr => by rw [abs_of_pos hz]; exact hzr
  have e1 := hLi q hq0 u (hab u hu0 hur)
  have e2 := hLi q hq0 v (hab v hv0 hvr)
  have e3 := hLi q hq0 (u * v) (hab _ (mul_pos hu0 hv0)
    (le_trans (mul_le_of_le_one_right hu0.le hv1.le) hur))
  have e4 := hLi q hq0 _ (hab _ hα0 har)
  have e5 := hLi q hq0 _ (hab _ hβ0 hbr)
  have hxa : (1 - u) / (1 - u * v) - 1 = -(u * (1 - v) / (1 - u * v)) := by
    rw [sub_eq_iff_eq_add, neg_add_eq_sub, eq_sub_iff_add_eq, ← add_div,
      div_eq_one_iff_eq (ne_of_gt hd)]; ring
  have hxb : (1 - v) / (1 - u * v) - 1 = -(v * (1 - u) / (1 - u * v)) := by
    rw [sub_eq_iff_eq_add, neg_add_eq_sub, eq_sub_iff_add_eq, ← add_div,
      div_eq_one_iff_eq (ne_of_gt hd)]; ring
  obtain ⟨la1, la2, la3⟩ := hLog q hq0 _ (by rw [hxa, abs_neg]; exact hab _ hα0 har)
  obtain ⟨lb1, lb2, lb3⟩ := hLog q hq0 _ (by rw [hxb, abs_neg]; exact hab _ hβ0 hbr)
  have hcl := liTwo_fiveTerm hu0 hu1 hv0 hv1
  set A := logq q ((1 - u) / (1 - u * v))
  set B := logq q ((1 - v) / (1 - u * v))
  set A0 := Real.log ((1 - u) / (1 - u * v))
  set B0 := Real.log ((1 - v) / (1 - u * v))
  have hprod : |A * B - A0 * B0| ≤ Real.log q ^ 2 * (2 * (G * G2)) := by
    have : A * B - A0 * B0 = A * (B - B0) + B0 * (A - A0) := by ring
    rw [this]
    calc |A * (B - B0) + B0 * (A - A0)| ≤ |A| * |B - B0| + |B0| * |A - A0| := by
          rw [← abs_mul, ← abs_mul]; exact abs_add_le _ _
      _ ≤ G * (Real.log q ^ 2 * G2) + G * (Real.log q ^ 2 * G2) := by
          gcongr
      _ = Real.log q ^ 2 * (2 * (G * G2)) := by ring
  have hsplit : Li2q q u + Li2q q v - Li2q q (u * v) - Li2q q (u * (1 - v) / (1 - u * v))
        - Li2q q (v * (1 - u) / (1 - u * v)) - A * B
      = (Li2q q u - LiTwo u) + (Li2q q v - LiTwo v) - (Li2q q (u * v) - LiTwo (u * v))
        - (Li2q q (u * (1 - v) / (1 - u * v)) - LiTwo (u * (1 - v) / (1 - u * v)))
        - (Li2q q (v * (1 - u) / (1 - u * v)) - LiTwo (v * (1 - u) / (1 - u * v)))
        - (A * B - A0 * B0) := by
    linear_combination hcl
  rw [hsplit]
  have hL := hlogq q hq
  have hM : 0 ≤ 5 * G + 2 * (G * G2) := by positivity
  calc _ ≤ |Li2q q u - LiTwo u| + |Li2q q v - LiTwo v| + |Li2q q (u * v) - LiTwo (u * v)|
        + |Li2q q (u * (1 - v) / (1 - u * v)) - LiTwo (u * (1 - v) / (1 - u * v))|
        + |Li2q q (v * (1 - u) / (1 - u * v)) - LiTwo (v * (1 - u) / (1 - u * v))|
        + |A * B - A0 * B0| := by
        refine abs_le.mpr ⟨?_, ?_⟩ <;>
        linarith [neg_abs_le (Li2q q u - LiTwo u), le_abs_self (Li2q q u - LiTwo u),
          neg_abs_le (Li2q q v - LiTwo v), le_abs_self (Li2q q v - LiTwo v),
          neg_abs_le (Li2q q (u * v) - LiTwo (u * v)), le_abs_self (Li2q q (u * v) - LiTwo (u * v)),
          neg_abs_le (Li2q q (u * (1 - v) / (1 - u * v)) - LiTwo (u * (1 - v) / (1 - u * v))),
          le_abs_self (Li2q q (u * (1 - v) / (1 - u * v)) - LiTwo (u * (1 - v) / (1 - u * v))),
          neg_abs_le (Li2q q (v * (1 - u) / (1 - u * v)) - LiTwo (v * (1 - u) / (1 - u * v))),
          le_abs_self (Li2q q (v * (1 - u) / (1 - u * v)) - LiTwo (v * (1 - u) / (1 - u * v))),
          neg_abs_le (A * B - A0 * B0), le_abs_self (A * B - A0 * B0)]
    _ ≤ Real.log q ^ 2 * (5 * G + 2 * (G * G2)) := by linarith
    _ ≤ 4 * (q - 1) ^ 2 * (5 * G + 2 * (G * G2)) := mul_le_mul_of_nonneg_right hL hM
    _ = 4 * (5 * G + 2 * (G * G2)) * (q - 1) ^ 2 := by ring

end QOU.Transcendental.MassTheory.QRogersPentagonEstimate
