import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SinhEqZeroImp

/-!
# `AndersenMistegardBorel`, step 11 of 17: `borelCore_pole_iff`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T3 borelCore_pole_iff
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles
variable {n : ℕ}

/-- **Pole set of `h`.** For `w ≠ 0`, `h` has a pole at `w` iff `w = iπm` with `m ≠ 0` and at
most `n − 3` of the `p_j` dividing `m`. -/
theorem borelCore_pole_iff (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) {w : ℂ} (hw : w ≠ 0) :
    meromorphicOrderAt (borelCore p) w < 0 ↔
      ∃ m : ℤ, m ≠ 0 ∧ w = polePt m ∧ divCount p m + 3 ≤ n := by
  constructor
  · intro hlt
    by_contra hno
    have hs : sinh w ≠ 0 := by
      intro h0
      obtain ⟨m, rfl⟩ := sinh_eq_zero_imp h0
      have hm : m ≠ 0 := by rintro rfl; simp [polePt] at hw
      rw [meromorphicOrderAt_borelCore p hp hm] at hlt
      have : (divCount p m : ℤ) - ((n - 2 : ℕ) : ℤ) < 0 := by exact_mod_cast hlt
      exact hno ⟨m, hm, rfl, by omega⟩
    have hA : AnalyticAt ℂ (borelCore p) w := by
      unfold borelCore
      refine AnalyticAt.div ?_ (analyticAt_id.mul (analyticAt_sinh.pow _))
        (mul_ne_zero hw (pow_ne_zero _ hs))
      exact (analyticOrderAt_prod univ (fun j z => sinh (z / p j)) (x := w)
        (fun j => analyticAt_sinh_div _ _)).1
    exact absurd hA.meromorphicOrderAt_nonneg (not_le.mpr hlt)
  · rintro ⟨m, hm, rfl, hc⟩
    rw [meromorphicOrderAt_borelCore p hp hm]
    have : (divCount p m : ℤ) - ((n - 2 : ℕ) : ℤ) < 0 := by omega
    exact_mod_cast this

end Poles
end QOU.Mass.AndersenMistegard
