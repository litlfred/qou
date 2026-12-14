import QOU.Transcendental.QCalculus.PhiBProd.MultipliableDenFactor

/-!
# `PhiBProd`, step 19 of 22: `faddeevPhi_phiBProd_substrate`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T3 faddeevPhi_phiBProd_substrate
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

/-- **The unconditional physical instance.**  At the substrate b-map
`substrateB t` (`t = ln q₀ > 0`), `phiBProd` satisfies every `FaddeevPhi`
axiom with no remaining hypotheses — the conjecture-class is a theorem-class
on the physical branch.  What stays open is only the `|q| = 1` fibre regime
(real `b`), where the product diverges and the contour integral is the sole
definition. -/
theorem faddeevPhi_phiBProd_substrate {t : ℝ} (ht : 0 < t) :
    FaddeevPhi (substrateB t) (phiBProd (substrateB t)) :=
  faddeevPhi_phiBProd _ (substrateB_re_pos ht)
    (fun w => multipliable_numFactor _ w (substrateB_sq_im_pos ht))
    (fun w => multipliable_denFactor _ w (substrateB_sq_im_pos ht))

end QOU.MathlibExt.PhiBProd
