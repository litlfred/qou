import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `IdealTetVolumeRigidity`, step 1 of 2: `eq_div_mul_blochD`

Split from `QOU.Transcendental.MassTheory.IdealTetVolumeRigidity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetVolumeRigidity.lean`.

Archimedean step: T1 eq_div_mul_blochD
-/

namespace QOU.Archimedean.IdealTetVolumeRigidity

open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof

/-- **Rigidity for a volume-type function.** Under continuity, the Bloch–Wigner symmetries and
the five-term relation, `V` is the multiple of `D` fixed by its value at `i`. -/
theorem eq_div_mul_blochD (V : ℂ → ℝ) (hc : ContinuousOn V {0, 1}ᶜ) (hs : BlochSymmetric V)
    (h5 : SuslinFiveTerm V) :
    ∀ z : ℂ, z ≠ 0 → z ≠ 1 → V z = V I / blochD I * blochD z := by
  obtain ⟨c, hcV⟩ := BlochSuslinRigidity.uniqueness (D := blochD) V hc hs h5
  have hI1 : (I : ℂ) ≠ 1 := by intro h; have := congrArg Complex.im h; simp at this
  have hcI : c = V I / blochD I := by
    rw [hcV I I_ne_zero hI1, mul_div_assoc, div_self blochD_I_pos.ne', mul_one]
  intro z h0 h1
  rw [hcV z h0 h1, hcI]

end QOU.Archimedean.IdealTetVolumeRigidity
