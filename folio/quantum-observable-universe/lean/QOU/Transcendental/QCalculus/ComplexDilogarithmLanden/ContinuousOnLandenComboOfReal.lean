import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden
import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden.HasDerivAtLandenCombo
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.DilogArgumentMaps

/-!
# `ComplexDilogarithmLanden`, step 5 of 6: `continuousOn_landenCombo_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmLanden` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 continuousOn_landenCombo_ofReal
-/

namespace QOU.MathlibExt
open Complex

/-- **`landenCombo` is continuous along the closed negative axis, up to and
including `0`.** The endpoint is the point of the lemma: the derivative fails
there (`z ≠ 0` is one of `hasDerivAt_landenCombo`'s hypotheses), but continuity
does not, and continuity is all the constancy theorem needs at the endpoint.

⚠ No hypothesis on `t`. A first version carried `ht : t ≤ 0` and Lean flagged it
unused — correctly: continuity is checked pointwise on `Icc t 0`, and each point
of that set already satisfies `s ≤ 0` from its own membership. For `t > 0` the
set is empty and the statement is vacuously true, so dropping the bound
generalises rather than weakens. -/
theorem continuousOn_landenCombo_ofReal {t : ℝ} :
    ContinuousOn (fun s : ℝ => landenCombo ((s : ℝ) : ℂ)) (Set.Icc t 0) := by
  intro s hs
  have hs0 : (s : ℝ) ≤ 0 := hs.2
  -- each of the three terms is continuous AT `s`, endpoint `0` included
  have hofR : ContinuousAt (fun u : ℝ => ((u : ℝ) : ℂ)) s :=
    Complex.continuous_ofReal.continuousAt
  -- `cLiTwoExt` unfolds to `-∫ …`, so bare `.comp` lets higher-order unification
  -- pick `Neg.neg` as the outer function. Pin `g` and `f` on every composition.
  have h1 : ContinuousAt (fun u : ℝ => cLiTwoExt ((u : ℝ) : ℂ)) s :=
    ContinuousAt.comp (g := cLiTwoExt) (f := fun u : ℝ => ((u : ℝ) : ℂ))
      (analyticOnNhd_cLiTwoExt _ (ofReal_mem_notCut_of_nonpos hs0)).continuousAt hofR
  have hinner : ContinuousAt (fun u : ℝ => ((u : ℝ) : ℂ) / (((u : ℝ) : ℂ) - 1)) s :=
    hofR.div (hofR.sub continuousAt_const) (ofReal_sub_one_ne_zero hs0)
  have h2 : ContinuousAt
      (fun u : ℝ => cLiTwoExt (((u : ℝ) : ℂ) / (((u : ℝ) : ℂ) - 1))) s :=
    ContinuousAt.comp (g := cLiTwoExt)
      (f := fun u : ℝ => ((u : ℝ) : ℂ) / (((u : ℝ) : ℂ) - 1))
      (analyticOnNhd_cLiTwoExt _ (landenArg_mem_notCut hs0)).continuousAt hinner
  have hsub1 : ContinuousAt (fun u : ℝ => 1 - ((u : ℝ) : ℂ)) s :=
    continuousAt_const.sub hofR
  have hlog : ContinuousAt (fun u : ℝ => Complex.log (1 - ((u : ℝ) : ℂ))) s :=
    ContinuousAt.comp (g := Complex.log) (f := fun u : ℝ => 1 - ((u : ℝ) : ℂ))
      (Complex.hasDerivAt_log (one_sub_ofReal_mem_slitPlane hs0)).continuousAt hsub1
  have h3 : ContinuousAt
      (fun u : ℝ => Complex.log (1 - ((u : ℝ) : ℂ)) ^ 2 / 2) s :=
    (hlog.pow 2).div_const 2
  exact (((h1.add h2).add h3)).continuousWithinAt
end QOU.MathlibExt
