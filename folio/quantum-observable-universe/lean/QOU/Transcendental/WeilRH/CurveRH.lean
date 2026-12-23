import QOU.Transcendental.WeilRH.PowerSumsRe
import QOU.MathlibExt.CurveZeta.Main
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The Riemann hypothesis for a function field, from a lower bound on its point counts

`k` is a finite field with `q` elements, `F` a finite separable extension of `k(x)`, `e` the
degree over `k` of its field of constants, `L` the numerator of its zeta function.

* `CurveRH k F`: every complex zero of `L` has modulus `1 / √q`.
* `curveRH_of_lower_bound`: it follows from `N_{m r} ≥ e q ^ (m r) - E_r` for one `m > 0` and all
  large `r`, where the error `E_r` is `O(ρ ^ r √q ^ (m r))` for every `ρ > 1`. No upper bound on
  `N` is needed.
* `abs_placeCount_sub_le`: conversely it gives `|N_r - q ^ r - 1| ≤ 2 g √q ^ r` for all `r > 0`.
* `curveRH_tfae`: the equivalence.
* `re_eq_half_of_zero`: the zeros of `s ↦ L(q ^ (-s))` lie on `Re s = 1 / 2`.

The lower bound is a hypothesis here.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial Filter

namespace RiemannRoch

variable (k : Type*) [Field k] [Finite k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **The Riemann hypothesis for `F`**: the complex zeros of `L` have modulus `1 / √q`. -/
def CurveRH : Prop :=
  ∀ z : ℂ, aeval z (lPoly k F) = 0 → ‖z‖ = (√(Nat.card k : ℝ))⁻¹

theorem card_pos_real : (0 : ℝ) < Nat.card k := by exact_mod_cast Nat.card_pos

theorem card_ne_zero_complex : (Nat.card k : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'

variable {k F}

/-- A zero of `L` is the inverse of a reciprocal root, and conversely. -/
theorem aeval_lPoly_eq_zero_iff {ι : Type*} [Fintype ι] {α : ι → ℂ}
    (hα : (lPoly k F).map (Int.castRingHom ℂ) = ∏ i, (1 - C (α i) * X)) (z : ℂ) :
    aeval z (lPoly k F) = 0 ↔ ∃ i, α i * z = 1 := by
  have h1 : aeval z (lPoly k F) = ∏ i, (1 - α i * z) := by
    rw [aeval_def, ← eval_map, show algebraMap ℤ ℂ = Int.castRingHom ℂ from rfl, hα, eval_prod]
    simp
  rw [h1, Finset.prod_eq_zero_iff]
  simp only [Finset.mem_univ, true_and, sub_eq_zero]
  exact exists_congr fun i => eq_comm

/-- The Riemann hypothesis in terms of any family of reciprocal roots. -/
theorem curveRH_iff_norm {ι : Type*} [Fintype ι] {α : ι → ℂ} (h0 : ∀ i, α i ≠ 0)
    (hα : (lPoly k F).map (Int.castRingHom ℂ) = ∏ i, (1 - C (α i) * X)) :
    CurveRH k F ↔ ∀ i, ‖α i‖ = √(Nat.card k : ℝ) := by
  constructor
  · intro h i
    have := h (α i)⁻¹ ((aeval_lPoly_eq_zero_iff hα _).2 ⟨i, mul_inv_cancel₀ (h0 i)⟩)
    rwa [norm_inv, inv_inj] at this
  · intro h z hz
    obtain ⟨i, hi⟩ := (aeval_lPoly_eq_zero_iff hα z).1 hz
    rw [← h i, eq_inv_of_mul_eq_one_right hi, norm_inv]

theorem ne_zero_of_pairing {ι : Type*} {α : ι → ℂ} {σ : ι → ι}
    (hσ : ∀ i, α i * α (σ i) = Nat.card k) (i : ι) : α i ≠ 0 := fun h => by
  have := hσ i
  rw [h, zero_mul] at this
  exact card_ne_zero_complex k this.symm

/-- **A lower bound on the point counts gives the Riemann hypothesis.** `N_{m r}` only has to be
bounded below, for large `r`, up to an error that is `O(ρ ^ r √q ^ (m r))` for every `ρ > 1`. -/
theorem curveRH_of_lower_bound {m : ℕ} (hm : m ≠ 0)
    (h : ∀ ρ : ℝ, 1 < ρ → ∀ᶠ r : ℕ in atTop,
      (constDeg k F : ℝ) * (Nat.card k : ℝ) ^ (m * r) - ρ ^ r * √(Nat.card k : ℝ) ^ (m * r) ≤
        placeCount k F (m * r)) : CurveRH k F := by
  obtain ⟨α, hα, hN, σ, hσ⟩ := exists_recipRoots k F ℂ (card_ne_zero_complex k)
    (IsAlgClosed.splits _)
  have hq : (0 : ℝ) < Nat.card k := card_pos_real k
  have hs : 0 < √(Nat.card k : ℝ) := Real.sqrt_pos.2 hq
  have hs1 : 1 ≤ √(Nat.card k : ℝ) := by
    rw [Real.one_le_sqrt]; exact_mod_cast Nat.card_pos (α := k)
  rw [curveRH_iff_norm (ne_zero_of_pairing hσ) hα]
  refine norm_eq_sqrt_of_pairing hq α σ (by simpa using hσ) ?_
  refine norm_le_of_powerSum_re_le hs α hm fun ρ hρ => ?_
  -- absorb the constant `e` in the growth: `ρ = ρ' ^ 2`
  have hρ' : 1 < √ρ := by rw [Real.lt_sqrt zero_le_one]; simpa using hρ
  filter_upwards [h _ hρ', eventually_const_le_pow 2 hρ',
    eventually_const_le_pow (constDeg k F : ℝ) hρ', eventually_gt_atTop 0] with r h1 h2 h3 hr
  have hpow : (1 : ℝ) ≤ √(Nat.card k : ℝ) ^ (m * r) := one_le_pow₀ hs1
  have hsq : ρ ^ r = √ρ ^ r * √ρ ^ r := by
    rw [← mul_pow, Real.mul_self_sqrt (by linarith)]
  have hre : (∑ i, α i ^ (m * r)).re =
      (if constDeg k F ∣ m * r then (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ (m * r)) else 0)
        - placeCount k F (m * r) := by
    have := congrArg Complex.re (hN (m * r) (Nat.mul_pos (Nat.pos_of_ne_zero hm) hr))
    have e : ((if constDeg k F ∣ m * r then
        (constDeg k F : ℂ) * (1 + (Nat.card k : ℂ) ^ (m * r)) else 0)).re =
        if constDeg k F ∣ m * r then (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ (m * r))
          else 0 := by
      split_ifs
      · rw [show (constDeg k F : ℂ) * (1 + (Nat.card k : ℂ) ^ (m * r)) =
          (((constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ (m * r)) : ℝ) : ℂ) by push_cast; rfl,
          Complex.ofReal_re]
      · rfl
    rw [Complex.sub_re, e, Complex.natCast_re] at this
    linarith
  rw [hre, hsq]
  have hN0 : (0 : ℝ) ≤ placeCount k F (m * r) := Nat.cast_nonneg _
  set A := √ρ ^ r
  set B := √(Nat.card k : ℝ) ^ (m * r)
  have hAB : 0 ≤ A * B := by positivity
  split_ifs
  · have h4 : (constDeg k F : ℝ) ≤ A * B := h3.trans (le_mul_of_one_le_right (by linarith) hpow)
    nlinarith
  · nlinarith

/-- The same with an error `C √q ^ (m r)`, for `r ≥ r₀`. -/
theorem curveRH_of_lower_bound' {m : ℕ} (hm : m ≠ 0) (C : ℝ) (r₀ : ℕ)
    (h : ∀ r, r₀ ≤ r → (constDeg k F : ℝ) * (Nat.card k : ℝ) ^ (m * r) -
      C * √(Nat.card k : ℝ) ^ (m * r) ≤ placeCount k F (m * r)) : CurveRH k F := by
  refine curveRH_of_lower_bound hm fun ρ hρ => ?_
  filter_upwards [eventually_const_le_pow C hρ, eventually_ge_atTop r₀] with r h1 h2
  have := mul_le_mul_of_nonneg_right h1 (pow_nonneg (Real.sqrt_nonneg (Nat.card k : ℝ)) (m * r))
  linarith [h r h2]

/-- **The Hasse–Weil bound**, for any field of constants: `|N_r - [e ∣ r] e (1 + q ^ r)| ≤
2 g √q ^ r`. -/
theorem abs_placeCount_sub_le' (h : CurveRH k F) {r : ℕ} (hr : 0 < r) :
    |(placeCount k F r : ℝ) -
      (if constDeg k F ∣ r then (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ r) else 0)| ≤
        2 * genus k F * √(Nat.card k : ℝ) ^ r := by
  obtain ⟨α, hα, hN, σ, hσ⟩ := exists_recipRoots k F ℂ (card_ne_zero_complex k)
    (IsAlgClosed.splits _)
  have hn := (curveRH_iff_norm (ne_zero_of_pairing hσ) hα).1 h
  have e : (((placeCount k F r : ℝ) - (if constDeg k F ∣ r then
      (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ r) else 0) : ℝ) : ℂ) = -∑ i, α i ^ r := by
    have := hN r hr
    split_ifs at this ⊢ <;> push_cast <;> rw [this] <;> ring
  rw [← Real.norm_eq_abs, ← Complex.norm_real, e, norm_neg]
  refine (norm_sum_le _ _).trans (le_of_eq ?_)
  simp [norm_pow, hn]

/-- **The Hasse–Weil bound** `|N_r - q ^ r - 1| ≤ 2 g √q ^ r`, for `k` algebraically closed in
`F`. -/
theorem abs_placeCount_sub_le (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    (h : CurveRH k F) {r : ℕ} (hr : 0 < r) :
    |(placeCount k F r : ℝ) - (Nat.card k : ℝ) ^ r - 1| ≤
      2 * genus k F * √(Nat.card k : ℝ) ^ r := by
  have := abs_placeCount_sub_le' h hr
  rw [constDeg_eq_one k F hk, if_pos (one_dvd r)] at this
  convert this using 2
  push_cast; ring

variable (k F) in
/-- **The Riemann hypothesis is equivalent to the point-count bound**, two-sided for all `r` with
the constant `2 g`, or one-sided along the multiples of a single `m` with any constant. -/
theorem curveRH_tfae : List.TFAE [CurveRH k F,
    ∀ r, 0 < r → |(placeCount k F r : ℝ) -
      (if constDeg k F ∣ r then (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ r) else 0)| ≤
        2 * genus k F * √(Nat.card k : ℝ) ^ r,
    ∃ m, m ≠ 0 ∧ ∃ (C : ℝ) (r₀ : ℕ), ∀ r, r₀ ≤ r →
      (constDeg k F : ℝ) * (Nat.card k : ℝ) ^ (m * r) - C * √(Nat.card k : ℝ) ^ (m * r) ≤
        placeCount k F (m * r)] := by
  tfae_have 1 → 2 := fun h r hr => abs_placeCount_sub_le' h hr
  tfae_have 2 → 3 := fun h => by
    refine ⟨constDeg k F, (zetaData' k F).he.ne', 2 * genus k F, 1, fun r hr => ?_⟩
    have h1 := h (constDeg k F * r) (Nat.mul_pos (zetaData' k F).he hr)
    rw [if_pos (dvd_mul_right _ _)] at h1
    have h2 := (abs_le.1 h1).1
    have h3 : (0 : ℝ) ≤ constDeg k F := Nat.cast_nonneg _
    linarith
  tfae_have 3 → 1 := fun ⟨m, hm, C, r₀, h⟩ => curveRH_of_lower_bound' hm C r₀ h
  tfae_finish

/-- **The zeros of `s ↦ L(q ^ (-s))` lie on the line `Re s = 1 / 2`.** -/
theorem re_eq_half_of_zero (h : CurveRH k F) (s : ℂ)
    (hs : aeval ((Nat.card k : ℂ) ^ (-s)) (lPoly k F) = 0) : s.re = 1 / 2 := by
  have h1 := h _ hs
  have hq1 : (1 : ℝ) < Nat.card k := by exact_mod_cast Finite.one_lt_card (α := k)
  have hq : (0 : ℝ) < Nat.card k := by linarith
  rw [Complex.norm_natCast_cpow_of_pos Nat.card_pos, Real.sqrt_eq_rpow, ← Real.rpow_neg hq.le,
    Complex.neg_re] at h1
  have := (Real.rpow_right_inj hq hq1.ne').1 h1
  linarith

end RiemannRoch
