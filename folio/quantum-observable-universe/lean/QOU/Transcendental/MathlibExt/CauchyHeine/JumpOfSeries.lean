import QOU.Transcendental.MathlibExt.CauchyHeine.Defs
import Mathlib.Analysis.Normed.Group.InfiniteSum

/-!
# A jump that is a convergent series in exp(−ω/t)

One step of the chain in `FurtherSingularities.lean`.

The remainder after `N` terms is bounded by `e^{−(N+1)ω/t}` times the size of the two Borel sums, and a power of `1/t`
is bounded by `e^{ε/t}`.

Archimedean step: T3 jump_of_series
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **From a convergent series to the expansion that `exists_further_singularities` needs.** -/
theorem jump_of_series {r A a ω ρ : ℝ} {L U D : ℂ → ℂ} {p s : ℕ → ℂ} (S : Sectors r A a L U D) (hω : 0 < ω)
    (hρ : 0 < ρ) (sp : Summable fun n => ‖p n‖ * ρ ^ n) (ss : Summable fun n => ‖s n‖ * ρ ^ n)
    (h : ∀ t ∈ Ioc 0 (r / 2), Real.exp (-(ω / t)) ≤ ρ → ∃ v w : ℂ,
      HasSum (fun n => p n * (Real.exp (-(ω / t)) : ℂ) ^ (n + 1)) v ∧
      HasSum (fun n => s n * (Real.exp (-(ω / t)) : ℂ) ^ (n + 1)) w ∧
      L (t * I) - U (t * I) = v * L (t * I) + w * exp (I * a * (t : ℂ)⁻¹) * L (t * -I))
    (N : ℕ) (ε : ℝ) (hε : 0 < ε) : ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
      ‖L (t * I) - U (t * I) - ∑ n ∈ Finset.range N, exp (-(((n + 1) * ω : ℝ) * (t : ℂ)⁻¹)) *
        (p n * L (t * I) + s n * exp (I * a * (t : ℂ)⁻¹) * L (t * -I))‖ ≤ C * Real.exp ((ε - (N + 1) * ω) / t) := by
  obtain ⟨K, C, tem⟩ := S.tempered
  have hr := S.r_pos
  obtain ⟨T, hT⟩ : ∃ T, T = |C| * K.factorial / ε ^ K := ⟨_, rfl⟩
  have T0 : 0 ≤ T := by rw [hT]; positivity
  obtain ⟨P, hP⟩ : ∃ P, P = ∑' n, ‖p n‖ * ρ ^ n := ⟨_, rfl⟩
  obtain ⟨Q, hQ⟩ : ∃ Q, Q = ∑' n, ‖s n‖ * ρ ^ n := ⟨_, rfl⟩
  obtain ⟨R, hR⟩ : ∃ R, R = ∑ n ∈ Finset.range N, (‖p n‖ + ‖s n‖) := ⟨_, rfl⟩
  have P0 : 0 ≤ P := by rw [hP]; exact tsum_nonneg fun n => by positivity
  have Q0 : 0 ≤ Q := by rw [hQ]; exact tsum_nonneg fun n => by positivity
  have R0 : 0 ≤ R := by rw [hR]; exact Finset.sum_nonneg fun n _ => by positivity
  -- the remainder of a series
  have tail : ∀ (u : ℕ → ℂ) (x : ℝ) (v : ℂ), 0 ≤ x → x ≤ ρ → (Summable fun n => ‖u n‖ * ρ ^ n) →
      HasSum (fun n => u n * (x : ℂ) ^ (n + 1)) v →
      ‖v - ∑ n ∈ Finset.range N, u n * (x : ℂ) ^ (n + 1)‖ ≤ x ^ (N + 1) * ((∑' n, ‖u n‖ * ρ ^ n) / ρ ^ N) := by
    intro u x v x0 x1 su hv
    have h1 := (hasSum_nat_add_iff' N).2 hv
    have s1 := ((summable_nat_add_iff N).2 su).hasSum.mul_left (x ^ (N + 1) / ρ ^ N)
    refine (h1.norm_le_of_bounded s1 fun n => ?_).trans ?_
    · rw [norm_mul, norm_pow, norm_real, Real.norm_of_nonneg x0]
      have e : x ^ (N + 1) / ρ ^ N * (‖u (n + N)‖ * ρ ^ (n + N)) = ‖u (n + N)‖ * (x ^ (N + 1) * ρ ^ n) := by
        rw [pow_add ρ]; field_simp
      rw [e, show n + N + 1 = N + 1 + n by ring, pow_add x (N + 1)]
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ x0 x1 n) (by positivity))
        (norm_nonneg _)
    · have := su.sum_add_tsum_nat_add N
      have g0 : 0 ≤ ∑ n ∈ Finset.range N, ‖u n‖ * ρ ^ n := Finset.sum_nonneg fun n _ => by positivity
      rw [div_mul_eq_mul_div, mul_div_assoc]
      refine mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right ?_ (by positivity)) (by positivity)
      linarith
  refine ⟨T * ((P + Q) / ρ ^ N) + T * (2 + R) / ρ ^ (N + 1), fun t ht => ?_⟩
  have t0 : 0 < t := ht.1
  have tc : (t : ℂ) ≠ 0 := by exact_mod_cast t0.ne'
  obtain ⟨x, hx⟩ : ∃ x, x = Real.exp (-(ω / t)) := ⟨_, rfl⟩
  have x0 : 0 < x := by rw [hx]; exact Real.exp_pos _
  have x1 : x ≤ 1 := by rw [hx]; exact Real.exp_le_one_iff.2 (by have := div_pos hω t0; linarith)
  obtain ⟨X, hX⟩ : ∃ X, X = Real.exp (ε / t) := ⟨_, rfl⟩
  have X0 : 0 < X := by rw [hX]; exact Real.exp_pos _
  have ex : Real.exp ((ε - (N + 1) * ω) / t) = X * x ^ (N + 1) := by
    rw [hX, hx, ← Real.exp_nat_mul, ← Real.exp_add]; congr 1; push_cast; ring
  have kx : ∀ n : ℕ, exp (-(((n + 1) * ω : ℝ) * (t : ℂ)⁻¹)) = (x : ℂ) ^ (n + 1) := fun n => by
    rw [hx, ofReal_exp, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
  -- the size of the Borel sums
  have big : ∀ z τ : ℂ, ‖τ‖ = t → ‖τ ^ K * z‖ ≤ C → ‖z‖ ≤ T * X := fun z τ e hz => by
    rw [norm_mul, norm_pow, e] at hz
    have f := Real.pow_div_factorial_le_exp (ε / t) (by positivity) K
    rw [← hX, div_pow, div_div, div_le_iff₀ (by positivity)] at f
    have g : ‖z‖ ≤ |C| / t ^ K := by
      rw [le_div_iff₀ (by positivity), mul_comm]; exact hz.trans (le_abs_self C)
    refine g.trans ?_
    rw [hT, div_le_iff₀ (by positivity), div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
    calc |C| * ε ^ K ≤ |C| * (X * (t ^ K * K.factorial)) := mul_le_mul_of_nonneg_left f (abs_nonneg _)
      _ = _ := by ring
  have n1 : ‖(t : ℂ) * I‖ = t := by rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg t0.le]
  have n2 : ‖(t : ℂ) * -I‖ = t := by rw [mul_neg, norm_neg, n1]
  have tr : t ≤ r := by linarith [ht.2]
  have z1 : (t : ℂ) * I ≠ 0 := mul_ne_zero tc I_ne_zero
  have z2 : (t : ℂ) * -I ≠ 0 := mul_ne_zero tc (neg_ne_zero.2 I_ne_zero)
  have b1 := big _ _ n1 ((tem _ z1 (n1.le.trans tr)).1 (by simp))
  have b2 := big _ _ n1 ((tem _ z1 (n1.le.trans tr)).2.1 (by simp) (by simpa using t0.le))
  have b3 := big _ _ n2 ((tem _ z2 (n2.le.trans tr)).1 (by simp))
  have ph : ‖exp (I * a * (t : ℂ)⁻¹)‖ = 1 := by
    rw [show I * a * (t : ℂ)⁻¹ = ((a * t⁻¹ : ℝ) : ℂ) * I by push_cast; ring]; exact norm_exp_ofReal_mul_I _
  have b4 : ‖exp (I * a * (t : ℂ)⁻¹) * L (t * -I)‖ ≤ T * X := by rw [norm_mul, ph, one_mul]; exact b3
  have TX : 0 ≤ T * X := by positivity
  simp only [kx, ex]
  obtain ⟨E, hE⟩ : ∃ E, E = exp (I * a * (t : ℂ)⁻¹) := ⟨_, rfl⟩
  simp only [← hE] at b4 ⊢
  have p1 : 0 ≤ T * ((P + Q) / ρ ^ N) * (X * x ^ (N + 1)) := by positivity
  have p2 : 0 ≤ T * (2 + R) / ρ ^ (N + 1) * (X * x ^ (N + 1)) := by positivity
  rw [add_mul]
  rcases le_total x ρ with hle | hle
  · obtain ⟨v, w, hv, hw, e⟩ := h t ht (hx ▸ hle)
    rw [← hx] at hv hw
    rw [← hE] at e
    have tv := tail p x v x0.le hle sp hv
    have tw := tail s x w x0.le hle ss hw
    rw [← hP] at tv
    rw [← hQ] at tw
    have e' : L (t * I) - U (t * I) - ∑ n ∈ Finset.range N, (x : ℂ) ^ (n + 1) * (p n * L (t * I) + s n * E * L (t * -I)) =
        (v - ∑ n ∈ Finset.range N, p n * (x : ℂ) ^ (n + 1)) * L (t * I) +
          (w - ∑ n ∈ Finset.range N, s n * (x : ℂ) ^ (n + 1)) * (E * L (t * -I)) := by
      rw [e, sub_mul, sub_mul, Finset.sum_mul, Finset.sum_mul,
        Finset.sum_congr rfl fun n _ => show (x : ℂ) ^ (n + 1) * (p n * L (t * I) + s n * E * L (t * -I)) =
          p n * (x : ℂ) ^ (n + 1) * L (t * I) + s n * (x : ℂ) ^ (n + 1) * (E * L (t * -I)) by ring,
        Finset.sum_add_distrib]
      ring
    rw [e']
    refine le_trans ((norm_add_le _ _).trans ?_) (le_add_of_nonneg_right p2)
    rw [norm_mul, norm_mul]
    refine (add_le_add (mul_le_mul tv b1 (norm_nonneg _) (by positivity))
      (mul_le_mul tw b4 (norm_nonneg _) (by positivity))).trans_eq ?_
    ring
  · refine le_trans ?_ (le_add_of_nonneg_left p1)
    have q1 : ‖∑ n ∈ Finset.range N, (x : ℂ) ^ (n + 1) * (p n * L (t * I) + s n * E * L (t * -I))‖ ≤ R * (T * X) := by
      rw [hR, Finset.sum_mul]
      refine norm_sum_le_of_le _ fun n _ => ?_
      rw [norm_mul, norm_pow, norm_real, Real.norm_of_nonneg x0.le, mul_assoc (s n)]
      refine (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ x0.le x1)).trans ((norm_add_le _ _).trans ?_)
      rw [norm_mul, norm_mul, add_mul]
      exact add_le_add (mul_le_mul_of_nonneg_left b1 (norm_nonneg _)) (mul_le_mul_of_nonneg_left b4 (norm_nonneg _))
    have q2 : 1 ≤ x ^ (N + 1) / ρ ^ (N + 1) := by
      rw [le_div_iff₀ (by positivity), one_mul]; exact pow_le_pow_left₀ hρ.le hle _
    calc _ ≤ T * X + T * X + R * (T * X) := (norm_sub_le _ _).trans (add_le_add ((norm_sub_le _ _).trans (add_le_add b1 b2)) q1)
      _ = T * (2 + R) * X * 1 := by ring
      _ ≤ T * (2 + R) * X * (x ^ (N + 1) / ρ ^ (N + 1)) := mul_le_mul_of_nonneg_left q2 (by positivity)
      _ = _ := by ring

end Complex.CauchyHeine
