import QOU.Transcendental.QCalculus.ExtendedBloch.ClsEqZero

/-!
# The Rogers dilogarithm on the cover of `ℂ ∖ {0,1}`, in logarithmic coordinates: `dilog_reflect`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- `(z, a, b)` lies on the cover: `a = log z + pπi` and `b = −log(1−z) + qπi`. -/
def IsLift (w : ℂ × ℂ × ℂ) : Prop :=
  w.1 ≠ 0 ∧ w.1 ≠ 1 ∧ (∃ p : ℤ, w.2.1 = log w.1 + p * (Real.pi * I)) ∧
    ∃ q : ℤ, w.2.2 = -log (1 - w.1) + q * (Real.pi * I)

noncomputable instance (z : ℂ) : Decidable (z ∈ notCut) :=
  inferInstanceAs (Decidable (z.im ≠ 0 ∨ z.re < 1))

/-- The Rogers dilogarithm in logarithmic coordinates, modulo `π²`. -/
noncomputable def rog (w : ℂ × ℂ × ℂ) : CModPiSq :=
  if w.1 ∈ notCut then
    cls (cLiTwoExt w.1 + (w.2.1 * log (1 - w.1) + w.2.2 * log w.1 + log w.1 * log (1 - w.1)) / 2
      - (Real.pi : ℂ) ^ 2 / 6)
  else
    cls (-cLiTwoExt (1 - w.1)
      + (w.2.1 * log (1 - w.1) + w.2.2 * log w.1 - log w.1 * log (1 - w.1)) / 2)

/-- The reflection formula for `Li₂`. -/
theorem dilog_reflect {z : ℂ} (hz : z ∈ rogersDomain) :
    cLiTwoExt z + cLiTwoExt (1 - z) + log z * log (1 - z) = (Real.pi : ℂ) ^ 2 / 6 := by
  have h := QOU.QBeta.FiveTwoComplexPentagon.cRogersL_add_one_sub hz
  unfold cRogersL at h
  rw [sub_sub_cancel] at h
  push_cast at h
  linear_combination h

end ExtendedBloch
