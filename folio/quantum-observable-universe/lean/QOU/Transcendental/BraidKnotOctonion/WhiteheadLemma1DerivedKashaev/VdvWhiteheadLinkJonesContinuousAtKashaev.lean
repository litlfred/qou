import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1DerivedKashaev
import BraidKnotOctonion.WhiteheadLemma1Derived
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.VdvWhiteheadLinkJonesAtKashaevPoint

/-!
# `WhiteheadLemma1DerivedKashaev`, step 2 of 3: `vdvWhiteheadLinkJones_continuousAt_kashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1DerivedKashaev` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 vdvWhiteheadLinkJones_continuousAt_kashaev
-/


namespace QOU.Knot.FigureEightVolume

open QOU.Mass.QuantumSl2.Alg


/-- `vdvWhiteheadLinkJones` is continuous at the Kashaev point `s = e^{πi/N}`. -/
theorem vdvWhiteheadLinkJones_continuousAt_kashaev (N : ℕ) :
    ContinuousAt (fun s => vdvWhiteheadLinkJones s N)
      (Complex.exp (((Real.pi / N : ℝ) : ℂ) * Complex.I)) := by
  set s₀ := Complex.exp (((Real.pi / N : ℝ) : ℂ) * Complex.I)
  have hs0 : s₀ ≠ 0 := Complex.exp_ne_zero _
  have hz : ∀ k : ℤ, ContinuousAt (fun s : ℂ => s ^ k) s₀ :=
    fun k => continuousAt_id.zpow₀ k (Or.inl hs0)
  unfold vdvWhiteheadLinkJones
  refine tendsto_finset_sum _ fun n hn => ?_
  have hn' := Finset.mem_range.mp hn
  refine ContinuousAt.mul ?_ ?_
  · unfold vdvBeltFused
    exact tendsto_finset_sum _ fun j _ => hz _
  · unfold vdvClasp
    refine (hz _).mul (tendsto_finset_sum _ fun k _ => (hz _).mul
      (tendsto_finset_prod _ fun j hj => ?_))
    have hj' := Finset.mem_range.mp hj
    exact (((continuousAt_const.sub (hz _)).mul (continuousAt_const.sub (hz _))).div
      (continuousAt_const.sub (hz _)) (kpoint_den_ne_zero (by omega)))


end QOU.Knot.FigureEightVolume
