/-
# The `S₅`-equivariance test rules out both Higgs readings, read literally

Front `8f-ew` (S4), 2026-12-04, at the generations thread's suggestion (S2, PR #11313,
`EvenLadderMonodromyFixedPoints`). Beans `qou-pgzo`, `qou-ukqh`. Audit:
`docs/audits/2026-12-04-electroweak-gap-map.md` §7b. Carl's tap keeps `4₁` and `T(2,8)` open; this
file drops neither, it tests one premise.

**The premise.** A carrier is read through `Aut(Σ₄) = S₅` when its fibre embeds in Bring's surface
and its monodromy extends to an automorphism `g ∈ S₅`. Then the monodromy has finite order equal
to the order of `g`.

* **`T(2,8)`.** Its Milnor fibre `z² + w⁸ = 1` has periodic monodromy of order `8`. Every element
  of `S₅` satisfies `g⁶⁰ = 1` (`perm_five_pow_sixty`), so no element has order `8`
  (`no_order_eight_in_S5`). Excluded.
* **`4₁`.** The figure-eight knot is fibred with genus-one fibre and monodromy
  `M = !![2,1;1,1]` on `H₁` (Rolfsen, §10.I). `M` has infinite order (`fig8_monodromy_infinite`:
  its top-left entry is at least `n + 1` on `Mⁿ`, so `Mⁿ ≠ 1` for `n ≥ 1`). A monodromy that is
  the restriction of a finite-order automorphism has finite order on homology. Excluded.

**Reading.** The literal equivariance premise excludes both Higgs readings, so it cannot tell them
apart. Together with S2's result it keeps only the electron. Either the `S₅` reading is not
literal for bosons, or it does not apply to them. Tier: standard. No measured value enters.

-- Ref: [rolfsen] D. Rolfsen, Knots and Links (1976), §10.I (fibred knots; figure-eight monodromy).
-- Ref: [milnor1968] J. Milnor, Singular Points of Complex Hypersurfaces, Ann. of Math. Studies 61
--   (1968) (Milnor fibre of `z² + w^n`).
-/
import Mathlib.Tactic

namespace QOU.StandardModel.HiggsS5EquivarianceTest

/-- Every element of `S₅` has order dividing `60`. -/
theorem perm_five_order_dvd_sixty (g : Equiv.Perm (Fin 5)) : orderOf g ∣ 60 := by
  rw [← Equiv.Perm.lcm_cycleType]
  apply Multiset.lcm_dvd.mpr
  intro a ha
  have h2 : 2 ≤ a := Equiv.Perm.two_le_of_mem_cycleType ha
  have h5 : a ≤ 5 := by
    have := Equiv.Perm.le_card_support_of_mem_cycleType ha
    have hs : g.support.card ≤ 5 := by
      simpa using Finset.card_le_univ g.support
    omega
  interval_cases a <;> norm_num

theorem perm_five_pow_sixty (g : Equiv.Perm (Fin 5)) : g ^ 60 = 1 :=
  orderOf_dvd_iff_pow_eq_one.mp (perm_five_order_dvd_sixty g)

/-- **`S₅` has no element of order `8`**, so the order-`8` monodromy of `T(2,8)` does not extend. -/
theorem no_order_eight_in_S5 (g : Equiv.Perm (Fin 5)) : orderOf g ≠ 8 := by
  intro h
  have hd : orderOf g ∣ 60 := perm_five_order_dvd_sixty g
  rw [h] at hd
  norm_num at hd

/-- The figure-eight monodromy `[[2, 1], [1, 1]]` on `H₁ ≅ ℤ²` of its genus-one fibre. -/
def fig8Monodromy : Module.End ℤ (Fin 2 → ℤ) where
  toFun v i :=
    match i with
    | 0 => 2 * v 0 + v 1
    | 1 => v 0 + v 1
  map_add' v w := by
    ext i
    fin_cases i <;> simp <;> ring
  map_smul' c v := by
    ext i
    fin_cases i <;> simp <;> ring

/-- First basis vector `(1, 0)` of `H₁ ≅ ℤ²`. -/
def e0Vec : Fin 2 → ℤ
  | 0 => 1
  | 1 => 0

/-- On `(1, 0)`, both entries of `Mⁿ (1, 0)` are nonnegative and the first is at least `n + 1`. -/
theorem fig8_pow_bounds (n : ℕ) :
    (n : ℤ) + 1 ≤ (fig8Monodromy ^ n) e0Vec 0 ∧
      0 ≤ (fig8Monodromy ^ n) e0Vec 1 := by
  induction n with
  | zero =>
    simp [e0Vec]
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    rw [pow_succ', Module.End.mul_apply]
    generalize (fig8Monodromy ^ n) e0Vec = w at h0 h1 ⊢
    dsimp [fig8Monodromy]
    constructor <;> omega

/-- **The figure-eight monodromy has infinite order.** -/
theorem fig8_monodromy_infinite (n : ℕ) (hn : 1 ≤ n) : fig8Monodromy ^ n ≠ 1 := by
  intro h
  have h0 := (fig8_pow_bounds n).1
  rw [h] at h0
  simp [e0Vec] at h0
  omega

end QOU.StandardModel.HiggsS5EquivarianceTest
