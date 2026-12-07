import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PolePtZeta

/-!
# `AndersenMistegardBorel`, step 13 of 17: `pole_set_eq`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T3 pole_set_eq
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles
variable {n : ℕ}

/-- **The pole set in the Borel plane.** -/
theorem pole_set_eq (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) {κ : ℂ} {P : ℕ}
    (hκ : κ ^ 2 = 2 * π * I * P) (hP : P ≠ 0) :
    {ζ : ℂ | ∃ w ≠ 0, ζ = (w / κ) ^ 2 ∧ meromorphicOrderAt (borelCore p) w < 0} =
      {ζ : ℂ | ∃ m : ℤ, m ≠ 0 ∧ divCount p m + 3 ≤ n ∧
        ζ = (m : ℂ) ^ 2 * π * I / (2 * P)} := by
  ext ζ
  simp only [Set.mem_setOf_eq]
  constructor
  · rintro ⟨w, hw, rfl, hpole⟩
    obtain ⟨m, hm, rfl, hc⟩ := (borelCore_pole_iff p hp hw).1 hpole
    exact ⟨m, hm, hc, polePt_zeta hκ hP m⟩
  · rintro ⟨m, hm, hc, rfl⟩
    have hw : polePt m ≠ 0 := by
      unfold polePt
      exact mul_ne_zero (mul_ne_zero (Int.cast_ne_zero.mpr hm)
        (ofReal_ne_zero.mpr Real.pi_ne_zero)) I_ne_zero
    exact ⟨polePt m, hw, (polePt_zeta hκ hP m).symm,
      (borelCore_pole_iff p hp hw).2 ⟨m, hm, rfl, hc⟩⟩

end Poles

end QOU.Mass.AndersenMistegard
