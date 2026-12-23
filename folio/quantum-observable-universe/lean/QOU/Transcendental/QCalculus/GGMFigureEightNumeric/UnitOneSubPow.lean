import Mathlib.Analysis.Normed.Ring.Units

/-!
# `1 - s^n` is invertible when `s` is topologically nilpotent

Let `A` be a complete normed commutative ring and let `s^n → 0` in `A`. Then every `1 - s^(j+1)` is a
unit, because it divides `1 - s^((j+1) k)`, which is a unit for large `k` by the geometric series. The
inverses are bounded, because they converge to `1`.

Archimedean step: T3 isUnit_one_sub_pow
-/

set_option autoImplicit false

open Filter Topology

namespace QOU.QCalculus.GGMFigureEightNumeric

/-- **The factors `1 - s^(j+1)` are units with bounded inverses** when `s^n → 0`. -/
theorem isUnit_one_sub_pow {A : Type*} [NormedCommRing A] [CompleteSpace A] {s : A}
    (hs : Tendsto (fun n : ℕ => s ^ n) atTop (𝓝 0)) :
    (∀ j : ℕ, IsUnit (1 - s ^ (j + 1))) ∧
      ∃ K : ℝ, 0 < K ∧ ∀ j : ℕ, ‖Ring.inverse (1 - s ^ (j + 1))‖ ≤ K := by
  have hs1 : Tendsto (fun j : ℕ => s ^ (j + 1)) atTop (𝓝 0) := (tendsto_add_atTop_iff_nat 1).2 hs
  constructor
  · intro j
    have h1 : Tendsto (fun k : ℕ => ‖(s ^ (j + 1)) ^ k‖) atTop (𝓝 0) := by
      have h2 : Tendsto (fun k : ℕ => (j + 1) * k) atTop atTop :=
        tendsto_id.const_mul_atTop' j.succ_pos
      simpa [pow_mul] using (hs.comp h2).norm
    obtain ⟨k, hk⟩ := (h1.eventually (gt_mem_nhds one_pos)).exists
    refine isUnit_of_dvd_unit ?_ (Units.oneSub _ hk).isUnit
    rw [Units.val_oneSub]
    simpa using sub_dvd_pow_sub_pow (1 : A) (s ^ (j + 1)) k
  · have h1 : Tendsto (fun j : ℕ => Ring.inverse (1 - s ^ (j + 1))) atTop
        (𝓝 (Ring.inverse ((1 : Aˣ) : A))) :=
      (NormedRing.inverse_continuousAt (1 : Aˣ)).tendsto.comp
        (by simpa using hs1.const_sub 1)
    obtain ⟨K, hK⟩ := h1.norm.bddAbove_range
    exact ⟨|K| + 1, by positivity, fun j =>
      (hK ⟨j, rfl⟩).trans ((le_abs_self K).trans (by linarith))⟩

end QOU.QCalculus.GGMFigureEightNumeric
