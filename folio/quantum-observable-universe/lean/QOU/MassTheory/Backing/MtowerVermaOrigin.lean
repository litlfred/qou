import QOU.MassTheory.MTower.SlotBarCovariance
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# Backing for `prop:mtower-verma-origin`

Ring-first and limit-free. The level sum `Σ_{m ≥ 0} t^{n(2m+1)}`, `t = q⁻¹`, is the
formal power series `levelSeries n ∈ R⟦t⟧` whose coefficient at `k` is `1` when
`k = n(2m+1)` (i.e. `k mod 2n = n`) and `0` otherwise. Its closed form
`(1 − t^{2n}) · levelSeries n = tⁿ` is an identity of power series
(`levelSeries_closed`), checked coefficient by coefficient: no limit is taken.

To read it at a value of `q`, let `A` be any commutative ring with `q` a unit and
`φ : R⟦t⟧ →+* A` a ring map sending `t` to `q⁻¹` (the `t`-adic evaluation, e.g. into
Laurent series). Then `c_n := (q − q⁻¹) φ(levelSeries n)` satisfies
`c_n (qⁿ − q⁻ⁿ) = q − q⁻¹`, i.e. `c_n = 1/[n]_q`, and, when `qⁿ − q⁻ⁿ` is a unit, for
either statistic `s` the coefficient `s^{n+1} c_n` agrees with `s^{n+1} c'` for every
solution `c'` of the barred equation: premise `P_f` (`mtower_verma_origin`).

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/mtower-verma-origin.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.MtowerVermaOrigin

open PowerSeries QOU.MTower.SlotBarCovariance

variable {R : Type*} [CommRing R]

/-- The level series `Σ_{m ≥ 0} t^{n(2m+1)}`: coefficient `1` at `k` with `k % 2n = n`. -/
noncomputable def levelSeries (n : ℕ) : PowerSeries R :=
  PowerSeries.mk fun k => if k % (2 * n) = n then 1 else 0

/-- **The level sum in closed form**, as power series: `(1 − t^{2n}) · S = tⁿ` for `n ≥ 1`. -/
theorem levelSeries_closed (n : ℕ) (hn : 1 ≤ n) :
    (1 - X ^ (2 * n)) * levelSeries (R := R) n = X ^ n := by
  ext k
  rw [sub_mul, one_mul, map_sub, coeff_X_pow_mul', coeff_X_pow, levelSeries, coeff_mk]
  by_cases hk : 2 * n ≤ k
  · rw [if_pos hk, coeff_mk, ← Nat.mod_eq_sub_mod hk, sub_self]
    rw [if_neg (by omega)]
  · rw [if_neg hk, sub_zero, Nat.mod_eq_of_lt (by omega)]

/-- **Premise `P_f`** (`prop:mtower-verma-origin`). -/
theorem mtower_verma_origin {A : Type*} [CommRing A] (q : Aˣ) (φ : PowerSeries R →+* A)
    (hφ : φ X = ↑q⁻¹) (n : ℕ) (hn : 1 ≤ n) (s c' : A)
    (hu : IsUnit ((q : A) ^ n - (↑q⁻¹ : A) ^ n))
    (hc' : c' * ((↑q⁻¹ : A) ^ n - (q : A) ^ n) = (↑q⁻¹ : A) - q) :
    ((q : A) - ↑q⁻¹) * φ (levelSeries n) * ((q : A) ^ n - (↑q⁻¹ : A) ^ n) = (q : A) - ↑q⁻¹ ∧
      s ^ (n + 1) * c' = s ^ (n + 1) * (((q : A) - ↑q⁻¹) * φ (levelSeries n)) := by
  have hS : (1 - (↑q⁻¹ : A) ^ (2 * n)) * φ (levelSeries n) = (↑q⁻¹ : A) ^ n := by
    have := congrArg φ (levelSeries_closed (R := R) n hn)
    rwa [map_mul, map_sub, map_one, map_pow, map_pow, hφ] at this
  have hclosed := slot_coeff_eq q n (φ (levelSeries n)) _ hS rfl
  exact ⟨hclosed, slot_coeff_bar_invariant_any_statistic q n s _ c' hu hclosed hc'⟩

end QOU.MassTheory.Backing.MtowerVermaOrigin
