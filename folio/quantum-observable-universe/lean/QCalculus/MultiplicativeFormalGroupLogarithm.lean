import MathlibExt.HurwitzExpLog
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The multiplicative formal group and its logarithm on deviations `ħ = 1 - q⁻¹`

For units `q`, `q'` of a commutative ring the deviations `ħ_q = 1 - q⁻¹` compose by
`F(s, t) = s + t - s t`. This `F` is a commutative formal group law with unit `0`, and the inverse
of `s` is the deviation of `q⁻¹`.

The logarithm is written with divided powers, so there is no denominator: in the ring of divided
power series `∑ aₙ u^[n]` over a commutative ring, `L(s) = -log(1 - s)` is defined for every series
`s` with constant term `0`. It carries `F` to addition, its coefficients on the coordinate `u` are
`(n-1)!`, which is `∑ uⁿ / n`, and `L(ħ_q) = log q` for every `q` with constant term `1`.

Main statement: `aether_parameter_formal_group_every_item`.
-/

namespace QCalculus.MultiplicativeFormalGroupLogarithm

open MathlibExt.DividedPowerHurwitzRing HurwitzSeries

variable {R : Type*} [CommRing R]

/-- The group law `F(s, t) = s + t - s t`. -/
def gm (s t : R) : R := s + t - s * t

/-- The deviation `ħ_q = 1 - q⁻¹`. -/
def dev (q : Rˣ) : R := 1 - ((q⁻¹ : Rˣ) : R)

theorem dev_mul (q q' : Rˣ) : dev (q * q') = gm (dev q) (dev q') := by
  simp only [dev, gm, mul_inv, Units.val_mul]; ring

/-- The logarithm `L(s) = -log(1 - s)` of the multiplicative formal group, on divided power
series. -/
def lgm (s : HurwitzSeries R) : HurwitzSeries R := -logH (1 - s)

theorem coeff_zero_one_sub {s : HurwitzSeries R} (hs : s.coeff 0 = 0) : (1 - s).coeff 0 = 1 := by
  rw [sub_eq_add_neg, coeff_add, coeff_neg, hs, neg_zero, add_zero]; simp

/-- `L(F(s, t)) = L(s) + L(t)`. -/
theorem lgm_gm {s t : HurwitzSeries R} (hs : s.coeff 0 = 0) (ht : t.coeff 0 = 0) :
    lgm (gm s t) = lgm s + lgm t := by
  have e : 1 - gm s t = (1 - s) * (1 - t) := by unfold gm; ring
  unfold lgm
  rw [e, logH_mul (coeff_zero_one_sub hs) (coeff_zero_one_sub ht)]; ring

/-- `L(ħ_q) = log q`, for a unit `q` with constant term `1`. -/
theorem lgm_dev (q : (HurwitzSeries R)ˣ) (hq : (q : HurwitzSeries R).coeff 0 = 1) :
    lgm (dev q) = logH (q : HurwitzSeries R) := by
  have hi : ((q⁻¹ : (HurwitzSeries R)ˣ) : HurwitzSeries R).coeff 0 = 1 := by
    have h := congrArg (fun f : HurwitzSeries R => f.coeff 0) q.mul_inv
    simp only [coeff_mul_zero, hq, one_mul] at h
    rw [h]; simp
  have h := logH_mul hq hi
  have h1 : logH (1 : HurwitzSeries R) = 0 := by
    rw [← expH_zero, logH_expH]; ext n; simp
  rw [q.mul_inv, h1] at h
  have e : (1 : HurwitzSeries R) - dev q = ((q⁻¹ : (HurwitzSeries R)ˣ) : HurwitzSeries R) := by
    unfold dev; ring
  unfold lgm
  rw [e]
  linear_combination h

/-- On the coordinate `u` the logarithm has divided-power coefficients `(n-1)!`, that is
`L(u) = ∑ uⁿ / n`. -/
theorem coeff_lgm_coordinate (n : ℕ) :
    (lgm (dpGamma 1 : HurwitzSeries R)).coeff (n + 1) = (Nat.factorial n : R) := by
  let G : HurwitzSeries R := ⟨fun n => (Nat.factorial n : R)⟩
  have h0 : (1 - dpGamma 1 : HurwitzSeries R).coeff 0 = 1 := coeff_zero_one_sub (by simp)
  have hG : G * (1 - dpGamma 1) = 1 := by
    ext m
    rw [mul_sub, mul_one, coeff_sub, coeff_mul, coeff_one]
    cases m with
    | zero => simp [G]
    | succ m =>
      rw [Finset.sum_eq_single m]
      · have e : m + 1 - m = 1 := by omega
        rw [coeff_dpGamma, e, if_pos rfl, if_neg (Nat.succ_ne_zero m), Nat.choose_succ_self_right]
        simp only [G, Nat.factorial_succ]; push_cast; ring
      · intro i hi hne
        have := Finset.mem_range.mp hi
        rw [coeff_dpGamma, if_neg (by omega), mul_zero]
      · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h
  have hd := dpDeriv_eq_dpDeriv_logH_mul h0
  have hu : dpDeriv (1 - dpGamma 1 : HurwitzSeries R) = -1 := by
    ext m; cases m <;> simp
  rw [hu] at hd
  have hL : dpDeriv (lgm (dpGamma 1 : HurwitzSeries R)) = G := by
    unfold lgm
    rw [dpDeriv_neg]
    linear_combination G * hd + dpDeriv (logH (1 - dpGamma 1 : HurwitzSeries R)) * hG
  rw [← coeff_dpDeriv, hL]

/-- **Every item of the page.** (1) `ħ_{q q'} = ħ_q + ħ_{q'} - ħ_q ħ_{q'}`. (2) `F(s, t) = s + t - s t`
is a commutative formal group law with unit `0`; `ħ_1 = 0`, only at `q = 1`; and
`F(ħ_q, ħ_{q⁻¹}) = 0`. (3) `1 - ħ_q = q⁻¹`, and `L(s) = -log(1 - s)` is its logarithm: additive for
`F`, with `L(0) = 0` and `L(u) = ∑ (n-1)! u^[n] = ∑ uⁿ / n`, and `L(ħ_q) = log q` for each
divided power series `q` with constant term `1`. (4) The coordinate fixed by the bar involution:
`q (q + q⁻¹ - 2) = (q - 1)²`. -/
theorem aether_parameter_formal_group_every_item :
    (∀ q q' : Rˣ, dev (q * q') = dev q + dev q' - dev q * dev q') ∧
    (∀ s t r : R, gm (gm s t) r = gm s (gm t r) ∧ gm s t = gm t s ∧ gm s 0 = s ∧ gm 0 s = s) ∧
    (∀ q : Rˣ, (dev q = 0 ↔ q = 1) ∧ gm (dev q) (dev q⁻¹) = 0 ∧
      1 - dev q = ((q⁻¹ : Rˣ) : R)) ∧
    (∀ s t : HurwitzSeries R, s.coeff 0 = 0 → t.coeff 0 = 0 → lgm (gm s t) = lgm s + lgm t) ∧
    lgm (0 : HurwitzSeries R) = 0 ∧
    (∀ n, (lgm (dpGamma 1 : HurwitzSeries R)).coeff (n + 1) = (Nat.factorial n : R)) ∧
    (∀ q : (HurwitzSeries R)ˣ, (q : HurwitzSeries R).coeff 0 = 1 →
      lgm (dev q) = logH (q : HurwitzSeries R)) ∧
    ∀ q : Rˣ, (q : R) * (q + ((q⁻¹ : Rˣ) : R) - 2) = (q - 1) ^ 2 := by
  refine ⟨dev_mul, fun s t r => ⟨by unfold gm; ring, by unfold gm; ring, by unfold gm; ring,
    by unfold gm; ring⟩, fun q => ⟨⟨fun h => ?_, ?_⟩, ?_, by unfold dev; ring⟩,
    fun s t hs ht => lgm_gm hs ht, ?_, coeff_lgm_coordinate, lgm_dev, fun q => ?_⟩
  · have : ((q⁻¹ : Rˣ) : R) = 1 := (sub_eq_zero.mp h).symm
    exact inv_eq_one.mp (Units.ext this)
  · rintro rfl; simp [dev]
  · rw [← dev_mul, mul_inv_cancel]; simp [dev]
  · have h := lgm_gm (R := R) (s := 0) (t := 0) (by simp) (by simp)
    have e : gm (0 : HurwitzSeries R) 0 = 0 := by unfold gm; ring
    rw [e] at h
    linear_combination -h
  · linear_combination q.mul_inv

end QCalculus.MultiplicativeFormalGroupLogarithm
