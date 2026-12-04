import QOU.LiftingDescent.FormalGroupLaw

/-!
# The multiplicative formal group law (Example 4.1.9 of the thesis)

`F(X, Y) = X + Y + XY`, the law of `𝔾_m` in the coordinate `u = t - 1`, taken coordinatewise
in every dimension (the product of copies of `𝔾_m`). It is commutative. Heights are not
formalised here.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Ex. 4.1.9.1.
-/

namespace Leitner2005.Thesis

open MvPowerSeries QOU.FormalGroups

noncomputable section

variable {R : Type*} [CommRing R] {ι : Type*} [Finite ι]

/-- The series `X + Y + XY` in coordinate `j`. -/
def multiplicativeF (j : ι) : MvPowerSeries (Fin 2 × ι) R :=
  X (0, j) + X (1, j) + X (0, j) * X (1, j)

lemma subst2_multiplicativeF {τ : Type*} {a b : ι → MvPowerSeries τ R} (ha : NoConst a)
    (hb : NoConst b) (j : ι) :
    subst2 a b (multiplicativeF j) = a j + b j + a j * b j := by
  rw [multiplicativeF, subst2_add ha hb, subst2_add ha hb, subst2_mul ha hb]
  simp only [subst2_X ha hb]
  rfl

omit [Finite ι] in
lemma noConst_multiplicativeF : NoConst (multiplicativeF (R := R) (ι := ι)) :=
  fun j => by simp [multiplicativeF]

/-- **Example 4.1.9.1.** The multiplicative formal group law `F(X, Y) = X + Y + XY`. -/
def multiplicative : FormalGroupLaw R ι where
  F := multiplicativeF
  noConst := noConst_multiplicativeF
  unit_left := by
    funext j
    rw [subst2_multiplicativeF (noConst_coords 0) noConst_zero]
    simp [coords]
  unit_right := by
    funext j
    rw [subst2_multiplicativeF noConst_zero (noConst_coords 0)]
    simp [coords]
  assoc := by
    have nab : NoConst (fun i =>
        subst2 (coords (R := R) (ι := ι) (m := 3) 0) (coords 1) (multiplicativeF i)) :=
      noConst_subst2 (noConst_coords 0) (noConst_coords 1) noConst_multiplicativeF
    have nbc : NoConst (fun i =>
        subst2 (coords (R := R) (ι := ι) (m := 3) 1) (coords 2) (multiplicativeF i)) :=
      noConst_subst2 (noConst_coords 1) (noConst_coords 2) noConst_multiplicativeF
    funext j
    rw [subst2_multiplicativeF nab (noConst_coords 2),
      subst2_multiplicativeF (noConst_coords 0) nbc]
    simp only [subst2_multiplicativeF (noConst_coords _) (noConst_coords _)]
    ring

/-- The multiplicative law is commutative. -/
theorem multiplicative_isComm : (multiplicative (R := R) (ι := ι)).IsComm := by
  intro j
  show subst2 (coords 1) (coords 0) (multiplicativeF j) = multiplicativeF j
  rw [subst2_multiplicativeF (noConst_coords 1) (noConst_coords 0)]
  simp only [coords, multiplicativeF]
  ring

end

end Leitner2005.Thesis
