import QOU.Transcendental.MathlibExt.GrossKoblitz.Coeff
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.RootsOfUnity.Lemmas

/-!
# Dwork's splitting series

Dwork's series `θ(X) = exp(π X - π X^p) = Σ π^n c_n X^n`, with `π^{p-1} = -p`, over a complete
ultrametric field. It converges on the unit ball, its value at a Teichmüller point (`x^p = x`) is a
`p`-th root of unity (`tsum_dworkSeries_pow`), and it is `1 + π x` up to `π²`. Two `p`-th roots of
unity that agree modulo `π²` are equal (`eq_of_pow_eq_one`).
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology

namespace DworkExp
open PowerSeries

/-- The coefficients of `exp(x + x^p / p)` as a series in `x`. -/
theorem coeff_expPow_mul_expPow {A : Type*} [CommRing A] [Algebra ℚ A] {p : ℕ} (hp : p ≠ 0) (x : A)
    (n : ℕ) :
    coeff n (expPow 1 x * expPow p (x ^ p * algebraMap ℚ A (1 / p)))
      = x ^ n * algebraMap ℚ A (dworkCoeff p n) := by
  rw [dworkCoeff, coeff_mul, coeff_mul, map_sum, mul_sum]
  refine sum_congr rfl fun y hy => ?_
  rw [mem_antidiagonal] at hy
  rw [coeff_exp, coeff_exp, one_pow, one_mul, Algebra.algebraMap_self_apply]
  by_cases h : p ∣ y.2
  · obtain ⟨m, hm⟩ := h
    rw [← hy, hm, coeff_expPow_mul hp, coeff_expPow_mul hp, Algebra.algebraMap_self_apply, map_mul,
      map_mul, map_pow, mul_pow, pow_add, pow_mul]
    ring
  · rw [coeff_expPow_of_not_dvd h, coeff_expPow_of_not_dvd h, mul_zero, mul_zero, map_zero, mul_zero]

end DworkExp

namespace MoritaGamma
open DworkExp
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E]

/-- The coefficients of Dwork's series `exp(π X - π X^p)`. -/
noncomputable def dworkSeries (p : ℕ) [Fact p.Prime] {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E]
    (ϖ : E) (n : ℕ) : E :=
  ϖ ^ n * algebraMap ℚ_[p] E ((dworkCoeff p n : ℚ) : ℚ_[p])

theorem norm_uniformizer_pow {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) : ‖ϖ‖ ^ (p - 1) = (p : ℝ)⁻¹ := by
  rw [← norm_pow, hϖ, norm_neg, ← map_natCast (algebraMap ℚ_[p] E), norm_algebraMap', Padic.norm_p]

theorem norm_uniformizer_lt_one {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) : ‖ϖ‖ < 1 := by
  by_contra h
  have h1 := one_le_pow₀ (n := p - 1) (not_lt.mp h)
  rw [norm_uniformizer_pow hϖ] at h1
  exact absurd h1 (not_le.mpr (inv_lt_one_of_one_lt₀ (by exact_mod_cast hp.out.one_lt)))

/-- `π^k / k!` is integral. -/
theorem norm_pow_le_factorial {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) (k : ℕ) :
    ‖ϖ‖ ^ k ≤ ‖(k.factorial : ℚ_[p])‖ := by
  have h0 : p - 1 ≠ 0 := by have := hp.out.one_lt; omega
  refine (pow_le_pow_iff_left₀ (by positivity) (norm_nonneg _) h0).mp ?_
  rw [← pow_mul, mul_comm, pow_mul, norm_uniformizer_pow hϖ, norm_factorial, Padic.norm_p, ← pow_mul]
  refine pow_le_pow_of_le_one (by positivity) (inv_le_one_of_one_le₀
    (by exact_mod_cast hp.out.one_lt.le)) ?_
  rw [mul_comm, sub_one_mul_padicValNat_factorial]; exact Nat.sub_le _ _

theorem norm_dworkSeries_le (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) (n : ℕ) :
    ‖dworkSeries p ϖ n‖ ≤ ‖ϖ‖ ^ (n % p) * coeffBound (p := p) hp2 n := by
  set k := n / p with hk
  set a := n % p with ha
  have hn : a + p * k = n := Nat.mod_add_div n p
  have h1 := gammaCoeff_eq hp2 (Nat.mod_lt n hp.out.pos) k
  rw [← ha, hn] at h1
  have hf : (k.factorial : ℚ_[p]) ≠ 0 := Nat.cast_ne_zero.mpr k.factorial_ne_zero
  have h2 : ϖ ^ p = ϖ * (-(p : E)) := by
    rw [← hϖ, ← pow_succ', Nat.sub_add_cancel hp.out.one_lt.le]
  have h3 : dworkSeries p ϖ n * algebraMap ℚ_[p] E k.factorial
      = ϖ ^ a * ϖ ^ k * algebraMap ℚ_[p] E (gammaCoeff hp2 a k) := by
    rw [h1, dworkSeries]
    conv_lhs => rw [← hn, pow_add, pow_mul, h2, mul_pow, hn]
    simp only [map_mul, map_pow, map_neg, map_natCast]; ring
  have h4 := congrArg norm h3
  rw [norm_mul, norm_mul, norm_mul, norm_algebraMap', norm_algebraMap', norm_pow, norm_pow,
    padic_norm_e_of_padicInt] at h4
  refine le_of_mul_le_mul_right ?_ (norm_pos_iff.mpr hf)
  rw [h4, coeffBound, mul_assoc, mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  rw [mul_comm]
  exact mul_le_mul_of_nonneg_left (norm_pow_le_factorial hϖ k) (norm_nonneg _)

theorem coeffBound_le_one (hp2 : p ≠ 2) (n : ℕ) : coeffBound (p := p) hp2 n ≤ 1 := norm_le_one _

theorem norm_dworkSeries_le_sq (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) {n : ℕ}
    (hn : 2 ≤ n) : ‖dworkSeries p ϖ n‖ ≤ ‖ϖ‖ ^ 2 := by
  have h1 := (norm_uniformizer_lt_one hϖ).le
  have h3 : 3 ≤ p := by have := hp.out.two_le; omega
  refine (norm_dworkSeries_le hp2 hϖ n).trans ?_
  rcases lt_or_ge n p with h | h
  · rw [Nat.mod_eq_of_lt h]
    exact (mul_le_of_le_one_right (by positivity) (coeffBound_le_one hp2 n)).trans
      (pow_le_pow_of_le_one (norm_nonneg _) h1 hn)
  · refine (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) h1)).trans ?_
    refine (norm_gammaCoeff_lt hp2 _ (Nat.div_pos h hp.out.pos).ne').trans ?_
    rw [← norm_uniformizer_pow hϖ]
    exact pow_le_pow_of_le_one (norm_nonneg _) h1 (by omega)

variable [CompleteSpace E] [IsUltrametricDist E]

theorem summable_of_norm_le {f : ℕ → E} {g : ℕ → ℝ} (h : ∀ n, ‖f n‖ ≤ g n)
    (hg : Tendsto g atTop (𝓝 0)) : Summable f := by
  refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
  rw [Nat.cofinite_eq_atTop, tendsto_zero_iff_norm_tendsto_zero]
  exact squeeze_zero (fun _ => norm_nonneg _) h hg

theorem summable_dworkSeries (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) (x : ℤ_[p]) :
    Summable fun n => dworkSeries p ϖ n * algebraMap ℚ_[p] E x ^ n := by
  refine summable_of_norm_le (fun n => ?_) (tendsto_coeffBound (p := p) hp2)
  rw [norm_mul, norm_pow, norm_algebraMap', padic_norm_e_of_padicInt]
  refine (mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) (norm_le_one x))).trans
    ((norm_dworkSeries_le hp2 hϖ n).trans (mul_le_of_le_one_left (norm_nonneg _)
      (pow_le_one₀ (norm_nonneg _) (norm_uniformizer_lt_one hϖ).le)))

/-- The value at `1` of a power series with summable coefficients is multiplicative. -/
theorem hasSum_coeff_mul {f g : PowerSeries E} {u v : E} (hf : HasSum (fun n => PowerSeries.coeff n f) u)
    (hg : HasSum (fun n => PowerSeries.coeff n g) v) :
    HasSum (fun n => PowerSeries.coeff n (f * g)) (u * v) := by
  haveI : NonarchimedeanRing E :=
    { is_nonarchimedean := NonarchimedeanAddGroup.is_nonarchimedean }
  have h := hf.mul_of_nonarchimedean hg
  have h1 := (Finset.sigmaAntidiagonalEquivProd (A := ℕ)).hasSum_iff.mpr h
  have h2 := h1.sigma fun n => hasSum_fintype _
  convert h2 using 1
  ext n
  rw [PowerSeries.coeff_mul, ← Finset.sum_coe_sort]
  rfl

theorem hasSum_coeff_pow {f : PowerSeries E} {u : E} (hf : HasSum (fun n => PowerSeries.coeff n f) u)
    (m : ℕ) : HasSum (fun n => PowerSeries.coeff n (f ^ m)) (u ^ m) := by
  induction m with
  | zero =>
    rw [pow_zero, pow_zero]
    convert hasSum_ite_eq 0 (1 : E) using 2 with n
    rw [PowerSeries.coeff_one]
  | succ m ih => rw [pow_succ, pow_succ]; exact hasSum_coeff_mul ih hf

/-- **Dwork's series takes `p`-th roots of unity as values** at the Teichmüller points `x^p = x`. -/
theorem tsum_dworkSeries_pow (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) {x : ℤ_[p]}
    (hx : x ^ p = x) : (∑' n, dworkSeries p ϖ n * algebraMap ℚ_[p] E x ^ n) ^ p = 1 := by
  letI : Algebra ℚ E := ((algebraMap ℚ_[p] E).comp (algebraMap ℚ ℚ_[p])).toAlgebra
  have halg : ∀ q : ℚ, algebraMap ℚ E q = algebraMap ℚ_[p] E (q : ℚ_[p]) := fun q => rfl
  set τ := algebraMap ℚ_[p] E x
  have hp0 : (p : ℚ_[p]) ≠ 0 := Nat.cast_ne_zero.mpr hp.out.ne_zero
  have hτ : τ ^ p = τ := by rw [← map_pow, ← PadicInt.coe_pow, hx]
  have hpE : (p : E) * algebraMap ℚ E (1 / p) = 1 := by
    rw [halg, ← map_natCast (algebraMap ℚ_[p] E), ← map_mul]
    rw [← Rat.cast_natCast, ← Rat.cast_mul, mul_one_div_cancel (Nat.cast_ne_zero.mpr hp.out.ne_zero),
      Rat.cast_one, map_one]
  have hϖp : ϖ ^ p = ϖ * (-(p : E)) := by
    rw [← hϖ, ← pow_succ', Nat.sub_add_cancel hp.out.one_lt.le]
  have hy : (ϖ * τ) ^ p * algebraMap ℚ E (1 / p) = -(ϖ * τ) := by
    rw [mul_pow, hτ, hϖp]; linear_combination (-(ϖ * τ)) * hpE
  -- the exponential `exp(p π τ)`
  have hsum : ∀ z : E, ‖z‖ ≤ ‖ϖ‖ → Summable fun n => PowerSeries.coeff n (expPow 1 ((p : E) * z)) := by
    intro z hz
    have hlt : (p : ℝ)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (by exact_mod_cast hp.out.one_lt)
    refine summable_of_norm_le (g := fun n => ((p : ℝ)⁻¹) ^ n) (fun n => ?_)
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) hlt)
    have hpn : ‖(p : E)‖ = (p : ℝ)⁻¹ := by
      rw [← map_natCast (algebraMap ℚ_[p] E), norm_algebraMap', Padic.norm_p]
    have hf : 0 < ‖(n.factorial : ℚ_[p])‖ := norm_pos_iff.mpr (Nat.cast_ne_zero.mpr n.factorial_ne_zero)
    rw [coeff_exp, halg, norm_mul, norm_algebraMap', mul_pow, norm_mul, norm_pow, hpn, mul_assoc]
    refine mul_le_of_le_one_right (by positivity) ?_
    push_cast
    rw [norm_div, norm_one, mul_one_div, div_le_one hf, norm_pow]
    exact (pow_le_pow_left₀ (norm_nonneg _) hz n).trans (norm_pow_le_factorial hϖ n)
  have hz : ‖ϖ * τ‖ ≤ ‖ϖ‖ := by
    rw [norm_mul, norm_algebraMap', padic_norm_e_of_padicInt]
    exact mul_le_of_le_one_right (norm_nonneg _) (norm_le_one x)
  obtain ⟨M, hM⟩ := hsum _ hz
  obtain ⟨M', hM'⟩ := hsum (-(ϖ * τ)) (by rwa [norm_neg])
  have hMM : M * M' = 1 := by
    have h1 := hasSum_coeff_mul hM hM'
    rw [expPow_mul one_ne_zero, mul_neg, add_neg_cancel, expPow_zero 1 one_ne_zero] at h1
    refine h1.unique ?_
    convert hasSum_ite_eq 0 (1 : E) using 2 with n
    rw [PowerSeries.coeff_one]
  have hMp : HasSum (fun n => PowerSeries.coeff n (expPow p ((p : E) * (ϖ * τ)))) M := by
    refine ((mul_right_injective₀ hp.out.ne_zero).hasSum_iff fun n hn => ?_).mp ?_
    · exact coeff_expPow_of_not_dvd (fun ⟨m, hm⟩ => hn ⟨m, hm.symm⟩) _
    · convert hM using 2 with n
      simp only [Function.comp_apply]
      rw [coeff_expPow_mul hp.out.ne_zero, coeff_exp]
  -- Dwork's series
  have hf : HasSum (fun n => PowerSeries.coeff n (expPow 1 (ϖ * τ) * expPow p (-(ϖ * τ))))
      (∑' n, dworkSeries p ϖ n * τ ^ n) := by
    convert (summable_dworkSeries hp2 hϖ x).hasSum using 2 with n
    rw [← hy, coeff_expPow_mul_expPow hp.out.ne_zero, halg, dworkSeries]; ring
  have h2 := hasSum_coeff_mul (hasSum_coeff_pow hf p) hMp
  rw [mul_pow, expPow_pow one_ne_zero, expPow_pow hp.out.ne_zero, mul_assoc,
    expPow_mul hp.out.ne_zero, mul_neg, neg_add_cancel, expPow_zero p hp.out.ne_zero, mul_one] at h2
  exact mul_right_cancel₀ (left_ne_zero_of_mul_eq_one hMM) ((h2.unique hM).trans (one_mul M).symm)

/-- Dwork's series is `1 + π x` up to `π²`. -/
theorem norm_tsum_dworkSeries_sub_le (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) (x : ℤ_[p]) :
    ‖(∑' n, dworkSeries p ϖ n * algebraMap ℚ_[p] E x ^ n) - (1 + ϖ * algebraMap ℚ_[p] E x)‖
      ≤ ‖ϖ‖ ^ 2 := by
  have h0 : dworkCoeff p 0 = 1 := by
    have := sum_choose_dworkCoeff hp.out.pos 0
    simpa using this
  have h1 : dworkCoeff p 1 = 1 := by
    have := sum_choose_dworkCoeff hp.out.one_lt 0
    simpa using this
  have h2 := (summable_dworkSeries hp2 hϖ x).sum_add_tsum_nat_add 2
  rw [← h2, sum_range_succ, sum_range_one, dworkSeries, dworkSeries, h0, h1]
  simp only [pow_zero, pow_one, Rat.cast_one, map_one, mul_one, add_sub_cancel_left]
  refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg (by positivity) fun n => ?_
  rw [norm_mul, norm_pow, norm_algebraMap', padic_norm_e_of_padicInt]
  exact (mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) (norm_le_one x))).trans
    (norm_dworkSeries_le_sq hp2 hϖ (Nat.le_add_left 2 n))

omit [CompleteSpace E] in
/-- Two `p`-th roots of unity that agree modulo `π²` are equal. -/
theorem eq_of_pow_eq_one {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) {u v : E} (hu : u ^ p = 1)
    (hv : v ^ p = 1) (h : ‖u - v‖ ≤ ‖ϖ‖ ^ 2) : u = v := by
  have hp1 := hp.out.one_lt
  have hv0 : v ≠ 0 := by rintro rfl; rw [zero_pow hp.out.ne_zero] at hv; exact zero_ne_one hv
  have hnv : ‖v‖ = 1 := by
    have := congrArg norm hv
    rw [norm_pow, norm_one] at this
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hp.out.ne_zero).mp this
  by_contra hne
  set w := u / v
  have hw1 : w ≠ 1 := fun h1 => hne ((div_eq_one_iff_eq hv0).mp h1)
  have hwp : w ^ p = 1 := by rw [div_pow, hu, hv, div_one]
  have hprim : IsPrimitiveRoot w p := by
    have := orderOf_eq_prime hwp hw1
    exact this ▸ IsPrimitiveRoot.orderOf w
  have hnw : ‖w‖ = 1 := by
    have := congrArg norm hwp
    rw [norm_pow, norm_one] at this
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hp.out.ne_zero).mp this
  have h1w : ‖1 - w‖ ≤ ‖ϖ‖ ^ 2 := by
    rw [← norm_neg, neg_sub, show w - 1 = (u - v) / v by rw [sub_div, div_self hv0], norm_div, hnv,
      div_one]; exact h
  obtain ⟨n, hn⟩ : ∃ n, p = n + 1 := ⟨p - 1, (Nat.sub_add_cancel hp1.le).symm⟩
  have hprod := (hn ▸ hprim : IsPrimitiveRoot w (n + 1)).prod_one_sub_pow_eq_order
  have h2 : ‖(p : E)‖ ≤ (‖ϖ‖ ^ 2) ^ n := by
    rw [hn, Nat.cast_succ, ← hprod, norm_prod]
    refine (prod_le_prod (fun _ _ => norm_nonneg _) fun k _ => ?_).trans_eq
      ((prod_const _).trans (by rw [card_range]))
    rw [← mul_neg_geom_sum, norm_mul]
    refine (mul_le_of_le_one_right (norm_nonneg _) ?_).trans h1w
    refine IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg zero_le_one fun i _ => ?_
    rw [norm_pow, hnw, one_pow]
  have h3 : p - 1 = n := by omega
  have h4 := norm_uniformizer_pow hϖ
  rw [h3] at h4
  rw [← pow_mul, mul_comm, pow_mul, h4, ← map_natCast (algebraMap ℚ_[p] E), norm_algebraMap',
    Padic.norm_p, sq] at h2
  have h5 : (0 : ℝ) < (p : ℝ)⁻¹ := inv_pos.mpr (Nat.cast_pos.mpr hp.out.pos)
  have h6 : (p : ℝ)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (by exact_mod_cast hp1)
  exact absurd h2 (not_le.mpr (mul_lt_of_lt_one_left h5 h6))
end MoritaGamma
