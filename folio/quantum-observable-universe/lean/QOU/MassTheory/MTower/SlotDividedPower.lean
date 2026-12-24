import QOU.MassTheory.MTower.ColourFidelity

/-!
# The mass-tower slot through divided powers

Owner ruling (2026-12-04): the mass-tower slot function uses divided powers throughout.
The slot is `f(x) = h · Σ_{m ≥ 0} ln(1 + x p^{2m+1})`, `p = q⁻¹`, `h = q - q⁻¹`. This file
proves, over every `[CommRing R] [Algebra ℚ R]` and with no `Real.log`, no `tsum` and no
topology, that the slot logarithm is the logarithm of the exclusion product
`Ξ(X) = Π_{m ≥ 0} (1 + X p^{2m+1})`, whose coefficients are the Euler `q`-divided powers
`p^{n²} / (p²; p²)_n`:

* `prod_one_sub_mul_coeff_formalExclusionPexp`:
  `(Π_{i=1}^{n} (1 - p^{2i})) · [Xⁿ] Ξ = p^{n²}` (cleared divided-power form).
* `formalSlotLogSum_logDeriv`: `X ∂_X Ξ = Ξ · X ∂_X L`, `L = formalSlotLogSum`,
  i.e. `L = ln Ξ` as formal series (both have constant term `0` and `1`).
* `formalSlotFSeries_logDeriv`: the same with the `h`-scaled series `formalSlotFSeries`.

So `f(x) = h · ln E(x)` with `E(x) = Σ_n xⁿ p^{n²} / (p²; p²)_n`: one divided-power series
and one logarithm at the end. The numerical evaluator is
`tools/qou-substrate/python/qou_substrate/divided_power.py` (`slot_f_commring_mpf`).
The archimedean evaluation (convergence for real `0 < p < 1`, `E(x) > 0` for `x > -q`)
belongs behind the transcendental boundary and is not used here. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.ColourFidelity

open PowerSeries

section SlotDividedPower

variable {S : Type*} [CommRing S]

/-- The Euler operator `X ∂_X` on `S⟦X⟧`, coefficientwise `[Xⁿ] (X ∂_X f) = n · [Xⁿ] f`. -/
noncomputable def eulerOp (f : PowerSeries S) : PowerSeries S :=
  PowerSeries.mk fun n => (n : S) * PowerSeries.coeff n f

theorem coeff_eulerOp (f : PowerSeries S) (n : ℕ) :
    PowerSeries.coeff n (eulerOp f) = (n : S) * PowerSeries.coeff n f :=
  PowerSeries.coeff_mk _ _

theorem eulerOp_add (f g : PowerSeries S) : eulerOp (f + g) = eulerOp f + eulerOp g := by
  ext n; simp [coeff_eulerOp, mul_add]

theorem eulerOp_sub (f g : PowerSeries S) : eulerOp (f - g) = eulerOp f - eulerOp g := by
  ext n; simp [coeff_eulerOp, mul_sub]

/-- Leibniz rule for `X ∂_X`. -/
theorem eulerOp_mul (f g : PowerSeries S) :
    eulerOp (f * g) = eulerOp f * g + f * eulerOp g := by
  ext n
  rw [map_add, coeff_eulerOp, PowerSeries.coeff_mul, PowerSeries.coeff_mul,
    PowerSeries.coeff_mul, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun ij hij => ?_
  rw [Finset.mem_antidiagonal] at hij
  rw [coeff_eulerOp, coeff_eulerOp, ← hij, Nat.cast_add]
  ring

/-- `X ∂_X` commutes with the rescaling `X ↦ a X`. -/
theorem eulerOp_rescale (a : S) (f : PowerSeries S) :
    eulerOp (PowerSeries.rescale a f) = PowerSeries.rescale a (eulerOp f) := by
  ext n
  rw [coeff_eulerOp, PowerSeries.coeff_rescale, PowerSeries.coeff_rescale, coeff_eulerOp]
  ring

theorem constantCoeff_eulerOp (f : PowerSeries S) :
    PowerSeries.constantCoeff (eulerOp f) = 0 := by
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, coeff_eulerOp]; simp

/-- Coefficients of `(1 + c X) · g`. -/
theorem coeff_succ_one_add_C_mul_X_mul (c : S) (g : PowerSeries S) (n : ℕ) :
    PowerSeries.coeff (n + 1) ((1 + PowerSeries.C c * PowerSeries.X) * g) =
      PowerSeries.coeff (n + 1) g + c * PowerSeries.coeff n g := by
  rw [add_mul, one_mul, map_add, mul_assoc, PowerSeries.coeff_C_mul,
    PowerSeries.coeff_succ_X_mul]

theorem coeff_zero_one_add_C_mul_X_mul (c : S) (g : PowerSeries S) :
    PowerSeries.coeff 0 ((1 + PowerSeries.C c * PowerSeries.X) * g) =
      PowerSeries.coeff 0 g := by
  rw [add_mul, one_mul, map_add, mul_assoc, PowerSeries.coeff_C_mul,
    PowerSeries.coeff_zero_X_mul, mul_zero, add_zero]

end SlotDividedPower

section SlotLogExclusion

variable (R : Type*) [CommRing R]

/-- **Divided powers of the exclusion product (cleared Euler form).** Over every `[CommRing R]`,
`(Π_{i=1}^{n} (1 - p^{2i})) · [Xⁿ] Ξ = p^{n²}` in `R⟦p⟧`. -/
theorem prod_one_sub_mul_coeff_formalExclusionPexp (n : ℕ) :
    (∏ i ∈ Finset.range n, (1 - (PowerSeries.X : PowerSeries R) ^ (2 * (i + 1)))) *
        PowerSeries.coeff n (formalExclusionPexp R) =
      (PowerSeries.X : PowerSeries R) ^ (n * n) := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.prod_range_succ, mul_assoc, formalExclusionPexp_coeff_qdiff R k,
      mul_left_comm, ih, ← pow_add]
    congr 1
    ring

/-- The exclusion product satisfies `Ξ(X) = (1 + p X) · Ξ(p² X)` as a series identity. -/
theorem formalExclusionPexp_eq_mul_rescale :
    formalExclusionPexp R =
      (1 + PowerSeries.C (PowerSeries.X : PowerSeries R) * PowerSeries.X) *
        PowerSeries.rescale ((PowerSeries.X : PowerSeries R) ^ 2) (formalExclusionPexp R) := by
  refine PowerSeries.ext fun n => ?_
  cases n with
  | zero =>
    rw [coeff_zero_one_add_C_mul_X_mul, PowerSeries.coeff_rescale, pow_zero, one_mul]
  | succ j =>
    rw [coeff_succ_one_add_C_mul_X_mul, PowerSeries.coeff_rescale, PowerSeries.coeff_rescale]
    have h := formalExclusionPexp_coeff_qdiff R j
    rw [← pow_mul, ← pow_mul]
    linear_combination h

variable [Algebra ℚ R]

/-- The slot logarithm satisfies `L(X) = L(p² X) + log(1 + p X)` as a series identity. -/
theorem formalSlotLogSum_eq_rescale_add :
    formalSlotLogSum R =
      PowerSeries.rescale ((PowerSeries.X : PowerSeries R) ^ 2) (formalSlotLogSum R) +
        formalLogOneAdd (PowerSeries.X : PowerSeries R) := by
  refine PowerSeries.ext fun n => ?_
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [map_add, PowerSeries.coeff_rescale]
    simp [formalSlotLogSum, formalLogOneAdd]
  · have h := one_sub_p_pow_mul_coeff_formalSlotLogSum (R := R) (n := n) hn
    rw [map_add, PowerSeries.coeff_rescale, ← pow_mul]
    linear_combination h

/-- `(1 + p X) · X ∂_X log(1 + p X) = p X`. -/
theorem one_add_mul_eulerOp_formalLogOneAdd :
    (1 + PowerSeries.C (PowerSeries.X : PowerSeries R) * PowerSeries.X) *
        eulerOp (formalLogOneAdd (PowerSeries.X : PowerSeries R)) =
      PowerSeries.C (PowerSeries.X : PowerSeries R) * PowerSeries.X := by
  refine PowerSeries.ext fun n => ?_
  have hcoef : ∀ m : ℕ, ((m + 1 : ℕ) : PowerSeries R) *
      algebraMap ℚ (PowerSeries R) ((-1 : ℚ) ^ (m + 1 - 1) / ((m + 1 : ℕ) : ℚ)) =
        algebraMap ℚ (PowerSeries R) ((-1 : ℚ) ^ m) := by
    intro m
    rw [← map_natCast (algebraMap ℚ (PowerSeries R)), ← map_mul]
    congr 1
    rw [Nat.add_sub_cancel, ← mul_div_assoc,
      mul_div_cancel_left₀ _ (by exact_mod_cast Nat.succ_ne_zero m)]
  cases n with
  | zero =>
    rw [coeff_zero_one_add_C_mul_X_mul, coeff_eulerOp, PowerSeries.coeff_C_mul,
      PowerSeries.coeff_X]
    simp
  | succ j =>
    rw [coeff_succ_one_add_C_mul_X_mul, coeff_eulerOp, coeff_eulerOp,
      coeff_formalLogOneAdd_of_pos _ (by omega : 1 ≤ j + 1), PowerSeries.coeff_C_mul,
      PowerSeries.coeff_X]
    have hlead := hcoef j
    rcases j with _ | k
    · rw [if_pos rfl, Nat.cast_zero, zero_mul, mul_zero, add_zero, mul_one, ← mul_assoc, hlead]
      simp
    · rw [coeff_formalLogOneAdd_of_pos _ (by omega : 1 ≤ k + 1), if_neg (by omega)]
      have hprev := hcoef k
      have hsign : algebraMap ℚ (PowerSeries R) ((-1 : ℚ) ^ (k + 1)) =
          -algebraMap ℚ (PowerSeries R) ((-1 : ℚ) ^ k) := by
        rw [pow_succ, mul_neg_one, map_neg]
      linear_combination (PowerSeries.X : PowerSeries R) ^ (k + 2) * hlead +
        (PowerSeries.X : PowerSeries R) ^ (k + 2) * hprev +
        (PowerSeries.X : PowerSeries R) ^ (k + 2) * hsign

/-- **The slot logarithm is the logarithm of the divided-power exclusion product.**
Over every `[CommRing R] [Algebra ℚ R]`, in `(R⟦p⟧)⟦X⟧`,
`X ∂_X Ξ = Ξ · X ∂_X L` with `Ξ = formalExclusionPexp R` (constant term `1`, coefficients the
divided powers `p^{n²}/(p²;p²)_n`) and `L = formalSlotLogSum R` (constant term `0`). -/
theorem formalSlotLogSum_logDeriv :
    eulerOp (formalExclusionPexp R) =
      formalExclusionPexp R * eulerOp (formalSlotLogSum R) := by
  set p : PowerSeries R := PowerSeries.X
  set u : PowerSeries (PowerSeries R) := 1 + PowerSeries.C p * PowerSeries.X with hu
  set σ := PowerSeries.rescale (p ^ 2)
  set Ξ := formalExclusionPexp R with hΞ
  set L := formalSlotLogSum R
  have hA : Ξ = u * σ Ξ := formalExclusionPexp_eq_mul_rescale R
  have hB : L = σ L + formalLogOneAdd p := formalSlotLogSum_eq_rescale_add R
  have hC : u * eulerOp (formalLogOneAdd p) = PowerSeries.C p * PowerSeries.X :=
    one_add_mul_eulerOp_formalLogOneAdd R
  have hu' : eulerOp u = PowerSeries.C p * PowerSeries.X := by
    refine PowerSeries.ext fun n => ?_
    rw [hu, coeff_eulerOp, map_add, PowerSeries.coeff_one, PowerSeries.coeff_C_mul,
      PowerSeries.coeff_X]
    split_ifs with ha hb hb <;> (try subst ha) <;> (try subst hb) <;>
      first
        | (exfalso; omega)
        | simp only [Nat.cast_zero, Nat.cast_one, mul_zero, one_mul, zero_add,
            add_zero, mul_one]
  have h1 : eulerOp Ξ = PowerSeries.C p * PowerSeries.X * σ Ξ + u * σ (eulerOp Ξ) := by
    conv_lhs => rw [hA]
    rw [eulerOp_mul, hu', eulerOp_rescale]
  have h2 : Ξ * eulerOp L = u * σ (Ξ * eulerOp L) + σ Ξ * (PowerSeries.C p * PowerSeries.X) := by
    conv_lhs => rw [hB, eulerOp_add, eulerOp_rescale, hA]
    rw [map_mul, ← hC]
    ring
  -- `B := X∂Ξ - Ξ·X∂L` satisfies `B = (1 + pX) · B(p²X)` and has constant term `0`, so `B = 0`.
  have hBrec : eulerOp Ξ - Ξ * eulerOp L = u * σ (eulerOp Ξ - Ξ * eulerOp L) := by
    rw [map_sub]
    linear_combination h1 - h2
  rw [← sub_eq_zero]
  set B := eulerOp Ξ - Ξ * eulerOp L
  refine PowerSeries.ext fun n => ?_
  rw [map_zero]
  induction n with
  | zero =>
    show PowerSeries.coeff 0 B = 0
    simp only [B, map_sub, PowerSeries.coeff_zero_eq_constantCoeff_apply, map_mul,
      constantCoeff_eulerOp, mul_zero, sub_zero]
  | succ k ih =>
    have hk := congrArg (PowerSeries.coeff (k + 1)) hBrec
    rw [hu, coeff_succ_one_add_C_mul_X_mul, PowerSeries.coeff_rescale,
      PowerSeries.coeff_rescale, ih, mul_zero, mul_zero, add_zero, ← pow_mul] at hk
    have hinv := one_sub_X_pow_mul_geomSkipSeries (R := R) (k := 2 * (k + 1)) (by omega)
    have hz : (1 - p ^ (2 * (k + 1))) * PowerSeries.coeff (k + 1) B = 0 := by
      rw [sub_mul, one_mul, ← hk, sub_self]
    calc PowerSeries.coeff (k + 1) B
        = (geomSkipSeries R (2 * (k + 1)) * (1 - p ^ (2 * (k + 1)))) *
            PowerSeries.coeff (k + 1) B := by rw [mul_comm (geomSkipSeries R _), hinv, one_mul]
      _ = geomSkipSeries R (2 * (k + 1)) *
            ((1 - p ^ (2 * (k + 1))) * PowerSeries.coeff (k + 1) B) := by ring
      _ = 0 := by rw [hz, mul_zero]

/-- The `h`-scaled form: `C(1 - p²) · X ∂_X Ξ = Ξ · X ∂_X (formalSlotFSeries R)`, i.e.
`p · slotF = (1 - p²) · ln Ξ`, so `slotF = h · ln E` with `h = q - q⁻¹ = p⁻¹ (1 - p²)`. -/
theorem formalSlotFSeries_logDeriv :
    PowerSeries.C (1 - (PowerSeries.X : PowerSeries R) ^ 2) * eulerOp (formalExclusionPexp R) =
      formalExclusionPexp R * eulerOp (formalSlotFSeries R) := by
  have hC : ∀ (c : PowerSeries R) (f : PowerSeries (PowerSeries R)),
      eulerOp (PowerSeries.C c * f) = PowerSeries.C c * eulerOp f := by
    intro c f; refine PowerSeries.ext fun n => ?_
    rw [coeff_eulerOp, PowerSeries.coeff_C_mul, PowerSeries.coeff_C_mul, coeff_eulerOp]; ring
  rw [formalSlotFSeries, hC, formalSlotLogSum_logDeriv R]
  ring

end SlotLogExclusion

end QOU.MTower.ColourFidelity
