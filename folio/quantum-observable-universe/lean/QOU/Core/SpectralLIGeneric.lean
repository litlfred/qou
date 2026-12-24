import MathlibExt.PrimePowerIndependence
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.RingTheory.Localization.Module
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Spectral and geometric sides, over an arbitrary field

Generic forms of the statements in `QOU.Transcendental.Zeta.SpectralLinearIndependence`. No real
analysis occurs here; the real statements are these at `A = K = ℝ` with `E = Real.exp`
(`Real.exp_zero`, `Real.exp_add`, `Real.exp_log`) and `s = √(t² - 4)`.

**Human-readable statement.**

1. `linearIndependent_int_of_exp` / `linearIndependent_rat_of_exp`: let `E` turn sums into
   products (`E 0 = 1`, `E (x + y) = E x * E y`) with values in a field of characteristic `0`,
   and let `L p ∈ A` satisfy `E (L p) = p` for every prime `p`. Then the family `L` is linearly
   independent over `ℤ`, hence over `ℚ`. This is unique factorisation in `ℚˣ`.
2. `hyp_add_inv`: if `s² = t² - 4` and `λ = (t + s)/2 ≠ 0`, then `λ + λ⁻¹ = t`.
3. `trace_le_of_hyp_norm_le`: in an ordered field, if `s ≥ 0`, `s² = t² - 4`, `t ≥ 3`,
   `r ≥ 0`, `r² = X` and `((t + s)/2)² ≤ X`, then `t ≤ r + 1`.
4. `not_linearIndependent_pair_half`: for any `ℚ`-module, `![p, p/2]` is not linearly
   independent (the relation `1·p − 2·(p/2) = 0`).
-/

set_option autoImplicit false

namespace QOU.Core.SpectralLIGeneric

section Primes

variable {A K : Type*} [AddCommGroup A] [CommRing K] [Algebra ℚ K] [Nontrivial K]

/-- **Exponentials of the `L p` being the primes forces `ℤ`-linear independence.** -/
theorem linearIndependent_int_of_exp (E : A → K) (hE0 : E 0 = 1)
    (hEadd : ∀ x y, E (x + y) = E x * E y) (L : Nat.Primes → A)
    (hL : ∀ p : Nat.Primes, E (L p) = ((p : ℕ) : K)) : LinearIndependent ℤ L := by
  rw [linearIndependent_iff']
  intro s g hsum
  apply MathlibExt.PrimePowerIndependence.primes_exponents_eq_zero_of_prod_eq_one s g
  let φ : Multiplicative A →* Kˣ :=
    { toFun := fun x => ⟨E x.toAdd, E (-x.toAdd), by rw [← hEadd, add_neg_cancel, hE0],
        by rw [← hEadd, neg_add_cancel, hE0]⟩
      map_one' := by ext; simp [hE0]
      map_mul' := fun x y => by ext; simp [hEadd] }
  have hφ : ∀ x : A, (φ (Multiplicative.ofAdd x) : K) = E x := fun x => rfl
  have h1 := congrArg (fun x : A => φ (Multiplicative.ofAdd x)) hsum
  simp only [ofAdd_sum, ofAdd_zsmul, map_prod, map_zpow] at h1
  let ι : ℚˣ →* Kˣ := Units.map (algebraMap ℚ K : ℚ →* K)
  have hι : Function.Injective ι := fun a b hab => Units.ext ((algebraMap ℚ K).injective
    (congrArg Units.val hab))
  let u : Nat.Primes → ℚˣ := fun p => Units.mk0 ((p : ℕ) : ℚ) (by exact_mod_cast p.2.ne_zero)
  have hu : ∀ p, ι (u p) = φ (Multiplicative.ofAdd (L p)) := fun p => Units.ext (by
    simp only [ι, u, Units.coe_map, MonoidHom.coe_coe, Units.val_mk0, map_natCast, hφ, hL])
  have h2 : ∏ p ∈ s, (u p) ^ g p = 1 := by
    apply hι
    rw [map_prod, map_one]
    simp only [map_zpow, hu]
    rw [h1]; exact map_one φ
  have h3 : ((∏ p ∈ s, (u p) ^ g p : ℚˣ) : ℚ) = 1 := by rw [h2]; rfl
  rw [Units.coe_prod] at h3
  simpa only [Units.val_zpow_eq_zpow_val, u, Units.val_mk0] using h3

/-- The same over `ℚ`, for a `ℚ`-module. -/
theorem linearIndependent_rat_of_exp [Module ℚ A] (E : A → K) (hE0 : E 0 = 1)
    (hEadd : ∀ x y, E (x + y) = E x * E y) (L : Nat.Primes → A)
    (hL : ∀ p : Nat.Primes, E (L p) = ((p : ℕ) : K)) : LinearIndependent ℚ L :=
  (LinearIndependent.iff_fractionRing ℤ ℚ).mp (linearIndependent_int_of_exp E hE0 hEadd L hL)

end Primes

section Hyperbolic

/-- **`λ + λ⁻¹ = t`** for `λ = ½(t + s)`, `λ' = ½(t - s)` with `s² = t² - 4`: `λ λ' = 1`
and `λ + λ' = t`, over any ring in which `2` is invertible. -/
theorem hyp_add_inv {K : Type*} [CommRing K] [Invertible (2 : K)] {t s : K}
    (hs : s * s = t ^ 2 - 4) :
    (⅟2 * (t + s)) * (⅟2 * (t - s)) = 1 ∧ ⅟2 * (t + s) + ⅟2 * (t - s) = t := by
  have h2 : (⅟2 : K) * 2 = 1 := invOf_mul_self 2
  have h4 : t ^ 2 - s * s = 2 * 2 := by rw [hs]; ring
  constructor
  · calc (⅟2 * (t + s)) * (⅟2 * (t - s)) = (⅟2 * ⅟2) * (t ^ 2 - s * s) := by ring
      _ = (⅟2 * 2) * (⅟2 * 2) := by rw [h4]; ring
      _ = 1 := by rw [h2]; ring
  · calc ⅟2 * (t + s) + ⅟2 * (t - s) = (⅟2 * 2) * t := by ring
      _ = t := by rw [h2, one_mul]

/-- **Few distinct norms.** `λ ≥ t - 1` for `t ≥ 3`, so `λ² ≤ X` forces `t ≤ √X + 1`
(`2λ = t + s`). -/
theorem trace_le_of_hyp_norm_le {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {t s l r X : K} (ht : 3 ≤ t) (hs0 : 0 ≤ s) (hs : s * s = t ^ 2 - 4) (hl2 : 2 * l = t + s)
    (hr0 : 0 ≤ r) (hr : r * r = X) (h : l ^ 2 ≤ X) : t ≤ r + 1 := by
  have hs2 : t - 2 ≤ s := by nlinarith
  have hl : t - 1 ≤ l := by linarith
  have hsq : (t - 1) ^ 2 ≤ X := by nlinarith
  nlinarith

end Hyperbolic

section Pair

/-- **A forced relation.** `p` and `p/2` are `ℚ`-dependent in any `ℚ`-module. -/
theorem not_linearIndependent_pair_half {A : Type*} [AddCommGroup A] [Module ℚ A] (p : A) :
    ¬ LinearIndependent ℚ ![p, (1 / 2 : ℚ) • p] := by
  intro h
  have := (LinearIndependent.pair_iff.mp h) 1 (-2) (by
    simp only [one_smul, smul_smul]; norm_num)
  norm_num at this

end Pair

end QOU.Core.SpectralLIGeneric
