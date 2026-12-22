import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.V41Even

/-!
# `FigureEightComplexVolume`, step 5 of 13: `imV₄₁`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-- **Im 𝔙₄₁ is a harmonic quadratic form.** `Im 𝔙₄₁(u) = (√3/4)·(Re²u − Im²u)`
    — the Chern–Simons part is `κ·Re(u²)`; it vanishes on the DIAGONALS
    `|Re u| = |Im u|`, NOT on the coordinate axes. (Contrast the heuristic
    `√3·Re u·Im u` of the earlier gluing probe, which corresponds to a REAL `a₂`
    and is REFUTED by `τ = −i√3`.) -/
theorem imV₄₁ (u : ℂ) : (V₄₁ u).im = cuspModulus * (u.re ^ 2 - u.im ^ 2) := by
  simp only [V₄₁, Complex.add_im, Complex.ofReal_im, Complex.mul_im, a₂_re, a₂_im,
    zero_add]
  have hre : (u ^ 2).re = u.re ^ 2 - u.im ^ 2 := by
    rw [pow_two, Complex.mul_re]; ring
  have him : (u ^ 2).im = 2 * u.re * u.im := by
    rw [pow_two, Complex.mul_im]; ring
  rw [hre, him]; ring

end QOU.Knot.FigureEightComplexVolume
