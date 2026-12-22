import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.SignflipForcesDiagonalCross

/-!
# `FigureEightComplexVolume`, step 11 of 13: `f3_re_linear_same_sign`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-- **F3 cannot sign-flip (the #3773 survivor, refuted against the corrected
    form).** For the F3 family `u = ⟨k·d, c₀⟩` — real part linear-through-zero at
    q* (value `k·d`, `d = q−q*`), imaginary part the anchor-constant `c₀` — as
    long as the linear excursion stays below the constant, `(k·d)² < c₀²`, the CS
    part is NEGATIVE. Hence at two anchors both with `(k·dᵢ)² < c₀²` the sign is
    the SAME (both negative): F3 keeps both on the same side of the diagonal and
    cannot reproduce the sign flip. (The mirror sub-case, `Re = a₀`
    const and `Im = k·d`, is `imV₄₁_pos_iff` with the roles swapped — both
    positive.) This lemma is the small-excursion building block; the fully
    robust F3 refutation (not assuming `(k·dᵢ)²<c₀²`, but respecting the pinned
    product-slope) is the `c₀`-incompatibility argument (`c₀ < c_mu* ≈ 0.0748`
    AND `c₀ > c_pr* ≈ 0.1509` simultaneously — impossible) in
    `sdeformed_channel_signflip_probe.py` + the 2026-07-26 audit; the conclusion
    (F3 cannot reproduce the measured μ>0>p flip) is the same. -/
theorem f3_re_linear_same_sign {k d c₀ : ℝ} (h : (k * d) ^ 2 < c₀ ^ 2) :
    (V₄₁ ⟨k * d, c₀⟩).im < 0 := by
  rw [imV₄₁_neg_iff]
  simpa using h

end QOU.Knot.FigureEightComplexVolume
