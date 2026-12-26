import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm.BlochDZeroPrime
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm.IVolEqBlochD
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm.MeasurableSetIdealTet

/-!
# The term of a boundary triangle

The integral of the signed cone over an ideal triangle, seen from `∞`, is a value of the
Bloch–Wigner function.

The other steps are in the modules of `TriangleTerm/`, one theorem in each.

Archimedean step: T3 hasInt_triangle
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

/-- **The term of a boundary triangle.** -/
theorem hasInt_triangle {A B C : ℝ × ℂ × ℝ} {a b c : ℂ} {ra rb rc : ℝ} (ha : 0 < ra) (hb : 0 < rb)
    (hc : 0 < rc) (hA : A = ra • liftB (some a)) (hB : B = rb • liftB (some b))
    (hC : C = rc • liftB (some c)) :
    HasInt (fun p => coneSign ![liftB none, A, B, C] p) (blochD ((c - a) / (b - a))) := by
  have e : ![liftB none, A, B, C] = fun i => (![1, ra, rb, rc] : Fin 4 → ℝ) i •
      (liftB ∘ ![none, some a, some b, some c]) i := by
    funext i
    fin_cases i
    · exact (one_smul _ _).symm
    · exact hA
    · exact hB
    · exact hC
  have h1 : ∀ i, 0 < (![1, ra, rb, rc] : Fin 4 → ℝ) i := by
    intro i; fin_cases i; exacts [one_pos, ha, hb, hc]
  have hfin : H3.vol (idealTet ![none, some a, some b, some c]) ≠ ⊤ :=
    ((vol_idealTet_le _).trans_lt ENNReal.ofReal_lt_top).ne
  have hI := (integrable_indicator_iff (measurableSet_idealTet _)).2
    (integrableOn_const (C := (1 : ℝ)) hfin)
  simp only [e, coneSign_smul _ h1]
  refine ⟨hI.const_mul _, ?_⟩
  rw [← iVol_eq_blochD]
  show ∫ p, _ * _ ∂H3.vol = _
  rw [integral_const_mul]
  exact congrArg _ (integral_indicator_one (measurableSet_idealTet _))

end QOU.HyperbolicVolume.TruncatedTetrahedron
