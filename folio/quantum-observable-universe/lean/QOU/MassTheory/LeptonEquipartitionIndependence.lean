/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import QOU.MassTheory.LeptonTwoRuleReading
import QOU.StandardModel.KoideSingletDoubletEquipartition

/-!
# The tau's balance is independent of the other lepton premises

`LeptonTwoRuleReading q v u` bundles the volume rule for the muon, three unit conditions and
Koide's balance. Here the balance is separated from the rest.

* `balance_iff_resolvent`: the balance says exactly that `u_τ` is a root of the resolvent.
* `tau_unique`: above the muon the resolvent has at most one root, so the balance and `u_τ > u_μ`
  fix the tau.
* `premises_leave_tau_free`: the other premises hold for every `u_τ` with a unit sum.
* `premises_and_balance_iff`: every `u_τ > u_μ` satisfies the other premises, and exactly one of
  them satisfies the balance.
* `balance_independent`: for the same `q`, `v`, `u_e`, `u_μ` there is a tau heavier than the muon
  with which the whole reading holds, and another with which every other premise holds and the
  balance fails.

The square root `r` of `3(u_e² + 4 u_e u_μ + u_μ²)` is a hypothesis of the last two theorems;
over `ℝ` it exists. No measured value is used.
-/

set_option autoImplicit false

namespace QOU.MassTheory.LeptonReading

open QOU.MassTheory.MuonRelation
open QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge
open QOU.StandardModel.KoideSingletDoubletEquipartition (homogKoideResolvent
  koide_discriminant_pos_and_upper_root_dominance)

/-- The balance of `LeptonTwoRuleReading`, as a statement about `u`. -/
def KoideBalance {K : Type*} [CommRing K] (u : Fin 3 → K) : Prop :=
  normSq3 (threeDoubletVec u) * ((2 : K) ^ 3 - 2 * 2) = normSq3 (threeSingletVec u) * (2 * 2)

/-- Every premise of `LeptonTwoRuleReading` except the balance. -/
structure PremisesWithoutBalance {K : Type*} [CommRing K] (q v : K) (u : Fin 3 → K) : Prop where
  muon : MuonLeptonRelation q v (u 1 ^ 2) (u 0 ^ 2)
  sum_unit : IsUnit (u 0 + u 1 + u 2)
  two_unit : IsUnit (2 : K)
  three_unit : IsUnit (3 : K)

/-- The reading is the other premises together with the balance. -/
theorem reading_iff {K : Type*} [CommRing K] {q v : K} {u : Fin 3 → K} :
    LeptonTwoRuleReading q v u ↔ PremisesWithoutBalance q v u ∧ KoideBalance u :=
  ⟨fun h => ⟨⟨h.muon, h.sum_unit, h.two_unit, h.three_unit⟩, h.koide_balance⟩,
    fun h => ⟨h.1.muon, h.1.sum_unit, h.1.two_unit, h.1.three_unit, h.2⟩⟩

/-- **The other premises do not see the tau.** They hold for every value `t` of `u_τ` for which
the sum of the roots is a unit. -/
theorem premises_leave_tau_free {K : Type*} [CommRing K] {q v x y z t : K}
    (h : PremisesWithoutBalance q v ![x, y, z]) (ht : IsUnit (x + y + t)) :
    PremisesWithoutBalance q v ![x, y, t] :=
  ⟨h.muon, ht, h.two_unit, h.three_unit⟩

/-- **The balance is the resolvent**, when `12` is not a zero divisor. -/
theorem balance_iff_resolvent {K : Type*} [CommRing K] (h12 : ∀ a : K, 12 * a = 0 → a = 0)
    (x y t : K) : KoideBalance ![x, y, t] ↔ homogKoideResolvent x y t = 0 := by
  have e : normSq3 (threeDoubletVec ![x, y, t]) * ((2 : K) ^ 3 - 2 * 2) -
      normSq3 (threeSingletVec ![x, y, t]) * (2 * 2) = 12 * homogKoideResolvent x y t := by
    simp [normSq3, threeDoubletVec, threeSingletVec, homogKoideResolvent]
    ring
  unfold KoideBalance
  constructor
  · intro h; exact h12 _ (by rw [← e, h, sub_self])
  · intro h; rw [h, mul_zero] at e; exact sub_eq_zero.mp e

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **One tau above the muon.** For `0 ≤ x ≤ y`, two roots of the resolvent above `y` are equal. -/
theorem tau_unique {x y t t' : K} (hx : 0 ≤ x) (hxy : x ≤ y)
    (h : homogKoideResolvent x y t = 0) (h' : homogKoideResolvent x y t' = 0)
    (ht : y < t) (ht' : y < t') : t = t' := by
  unfold homogKoideResolvent at h h'
  have e : (t - t') * (t + t' - 4 * (x + y)) = 0 := by linear_combination h - h'
  rcases mul_eq_zero.mp e with e | e
  · exact sub_eq_zero.mp e
  · exfalso
    have p : 0 < (t - y) * (t' - y) := mul_pos (sub_pos.mpr ht) (sub_pos.mpr ht')
    have p' : (t - y) * (t' - y) = x ^ 2 - 8 * (x * y) - 2 * y ^ 2 := by
      linear_combination t * e - h - y * e
    have hy : 0 ≤ y := hx.trans hxy
    have := mul_nonneg hx hy
    have := mul_self_le_mul_self hx hxy
    nlinarith

/-- **Above the muon, only the balance selects the tau.** Fix `q`, `v` and roots `0 < x < y` for
the electron and the muon that obey the volume rule, over an ordered ring in which positive
elements are units, and let `r > 0` with `r² = 3(x² + 4xy + y²)`. Every `t > y` satisfies all the
other premises, and it satisfies the balance exactly when `t = 2(x + y) + r`, which is above `y`. -/
theorem premises_and_balance_iff (hU : ∀ a : K, 0 < a → IsUnit a) {q v x y r : K}
    (hx : 0 < x) (hxy : x < y) (hmu : MuonLeptonRelation q v (y ^ 2) (x ^ 2))
    (hr : 0 < r) (hr2 : r ^ 2 = 3 * (x ^ 2 + 4 * x * y + y ^ 2)) :
    y < 2 * (x + y) + r ∧ ∀ t, y < t → PremisesWithoutBalance q v ![x, y, t] ∧
      (KoideBalance ![x, y, t] ↔ t = 2 * (x + y) + r) := by
  have hy : 0 < y := hx.trans hxy
  have h12 : ∀ a : K, 12 * a = 0 → a = 0 := fun a h =>
    (mul_eq_zero.mp h).resolve_left (by positivity)
  obtain ⟨h0, -, -, hlt⟩ :=
    (koide_discriminant_pos_and_upper_root_dominance x y hx.le hy.le (add_pos hx hy)).2 r hr2 hr
  refine ⟨hlt, fun t ht => ⟨⟨hmu, hU _ (add_pos (add_pos hx hy) (hy.trans ht)), hU _ two_pos,
    hU _ three_pos⟩, ?_⟩⟩
  rw [balance_iff_resolvent h12]
  exact ⟨fun h => tau_unique hx.le hxy.le h h0 ht hlt, fun h => h ▸ h0⟩

/-- **Independence.** Under the same hypotheses, some tau above the muon satisfies the whole
reading, and another tau above the muon satisfies every premise except the balance. -/
theorem balance_independent (hU : ∀ a : K, 0 < a → IsUnit a) {q v x y r : K}
    (hx : 0 < x) (hxy : x < y) (hmu : MuonLeptonRelation q v (y ^ 2) (x ^ 2))
    (hr : 0 < r) (hr2 : r ^ 2 = 3 * (x ^ 2 + 4 * x * y + y ^ 2)) :
    (∃ t, y < t ∧ LeptonTwoRuleReading q v ![x, y, t]) ∧
      ∃ t, y < t ∧ PremisesWithoutBalance q v ![x, y, t] ∧ ¬ KoideBalance ![x, y, t] := by
  obtain ⟨hlt, H⟩ := premises_and_balance_iff hU hx hxy hmu hr hr2
  have hlt' := hlt.trans (lt_add_one _)
  exact ⟨⟨_, hlt, reading_iff.mpr ⟨(H _ hlt).1, (H _ hlt).2.mpr rfl⟩⟩,
    ⟨_, hlt', (H _ hlt').1, fun h => (lt_add_one _).ne' ((H _ hlt').2.mp h)⟩⟩

end Ordered

end QOU.MassTheory.LeptonReading
