import Mathlib.Tactic.LinearCombination
import MathlibExt.DividedPowerHurwitzRing
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# M_tower front F3c, K5 — Kenyon's arctan is an integral divided-power series; Ti₂ is not

Probe-side Lean for `computations/probes/mtower/f3c_closure_probe.py` (K5; epic `qou-mfx2`).
Owner question 2026-11-30 (via the lead): "waht is divied powers on kenyon arctan?".

In the corpus divided-power (Hurwitz) ring `HurwitzSeries R` (coefficient of `u^{[n]} = uⁿ/n!`),
the canonical map `toHurwitz : R[[X]] → HurwitzSeries R` sends `Σ fₙ Xⁿ` to `Σ n! fₙ u^{[n]}`.

* `arctanDP : HurwitzSeries ℤ`, coefficient `(-1)^k (2k)!` at `n = 2k+1`, zero at even `n`.
* `arctanDP_map`: its image in `HurwitzSeries ℚ` is `toHurwitz ℚ` of the arctan series
  `Σ (-1)^k X^{2k+1}/(2k+1)`: Kenyon's `arctan c = Σ (-1)^k (2k)! c^{[2k+1]}` has INTEGER
  divided-power coefficients (as `log(1+u) = Σ (-1)^{n+1} (n-1)! u^{[n]}` does).
* `ti2_not_integral`: the divided-power coefficient of `Ti₂ = Σ (-1)^k X^{2k+1}/(2k+1)²` at
  `n = 3` is `-2/3`, so `Ti₂` is not the image of any `HurwitzSeries ℤ`.

No `sorry`, no axiom.
-/

namespace QOU.MTowerF3c

open MathlibExt.DividedPowerHurwitzRing MathlibExt.DividedPowerHurwitzRing.HurwitzSeries

/-- The arctan power series over `ℚ`. -/
noncomputable def arctanPS : PowerSeries ℚ :=
  PowerSeries.mk fun n => if n % 2 = 1 then (-1 : ℚ) ^ (n / 2) / n else 0

/-- `Ti₂(X) = Σ (-1)^k X^{2k+1}/(2k+1)²` over `ℚ`. -/
noncomputable def ti2PS : PowerSeries ℚ :=
  PowerSeries.mk fun n => if n % 2 = 1 then (-1 : ℚ) ^ (n / 2) / ((n : ℚ) ^ 2) else 0

/-- Kenyon's arctan as an integral divided-power series. -/
def arctanDP : HurwitzSeries ℤ :=
  ⟨fun n => if n % 2 = 1 then (-1 : ℤ) ^ (n / 2) * ((n - 1).factorial : ℤ) else 0⟩

theorem arctanDP_coeff (n : ℕ) :
    ((n.factorial : ℚ) * PowerSeries.coeff n arctanPS)
      = ((if n % 2 = 1 then (-1 : ℤ) ^ (n / 2) * ((n - 1).factorial : ℤ) else 0 : ℤ) : ℚ) := by
  unfold arctanPS
  rw [PowerSeries.coeff_mk]
  split_ifs with h
  · have hn : 1 ≤ n := by omega
    have hf : (n.factorial : ℚ) = n * ((n - 1).factorial : ℚ) := by
      rw [← Nat.mul_factorial_pred (by omega : n ≠ 0)]; push_cast; ring
    have hn0 : (n : ℚ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
    rw [hf]; push_cast; rw [div_eq_mul_inv]
    linear_combination ((n - 1).factorial : ℚ) * (-1 : ℚ) ^ (n / 2) * mul_inv_cancel₀ hn0
  · simp

/-- **Divided-power integrality of Kenyon's arctan**: the coefficients of `toHurwitz ℚ arctanPS`
are the integers `(-1)^k (2k)!` at `n = 2k + 1` (and `0` at even `n`). -/
theorem arctanDP_map (n : ℕ) :
    (toHurwitz ℚ arctanPS).coeff n = ((arctanDP.coeff n : ℤ) : ℚ) := by
  rw [coeff_toHurwitz, arctanDP_coeff]
  rfl

/-- **`Ti₂` is not divided-power integral**: its coefficient at `n = 3` is `-2/3`. -/
theorem ti2_coeff_three : (toHurwitz ℚ ti2PS).coeff 3 = -2 / 3 := by
  rw [coeff_toHurwitz]
  unfold ti2PS
  rw [PowerSeries.coeff_mk]
  norm_num [Nat.factorial]

theorem ti2_not_integral : ¬ ∃ g : HurwitzSeries ℤ, ∀ n, (toHurwitz ℚ ti2PS).coeff n = (g.coeff n : ℚ) := by
  rintro ⟨g, hg⟩
  have h3 := hg 3
  rw [ti2_coeff_three] at h3
  have : (g.coeff 3 : ℚ) * 3 = -2 := by rw [← h3]; ring
  have hz : g.coeff 3 * 3 = -2 := by exact_mod_cast this
  omega

end QOU.MTowerF3c
