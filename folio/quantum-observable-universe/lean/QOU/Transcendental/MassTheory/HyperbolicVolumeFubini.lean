import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini.HypVolumeChimneyOfAeLt

/-
  H4-2: the Fubini reduction — hyperbolic volume of a chimney collapses to a
  TWO-dimensional integral over its base.

  This is `qou-5gai` H4-2 / `qou-w3eg` H4-2, the step joining H3 (the region)
  to H4-1 (the vertical integral):

      hypVolume (chimney T R)  =  ∫⁻ (x,y) in T,  1 / (2(R² − x² − y²))

  for a base `T` inside the disk of radius `R`.  Milnor's computation is a
  two-dimensional integral over the base triangle; everything before H4-3 is
  the justification that one may pass from the solid to that base integral,
  and this file is that justification.

  THE TWO REAL STEPS, and both were flagged in `qou-w3eg` before being done.

  1. **The Pi/Prod split.**  H1's carrier is `Fin 3 → ℝ` (forced: only the Pi
     carrier carries `IsAddHaarMeasure`, which H2's dilation invariance needs),
     but Tonelli is stated for a product.  `splitEquiv` below is the bridge:
     `Fin 3 → ℝ ≃ᵐ ℝ × (ℝ × ℝ)`, height first, and it is measure-preserving
     because both halves are — `volume_preserving_piFinSuccAbove` splits one
     coordinate off the Pi, `volume_preserving_finTwoArrow` turns the remaining
     two into a pair.  The bean predicted this would be the cost of the Pi
     carrier; it is, and it is a one-definition cost, paid once here.

  2. **The `lintegral`/Bochner bridge.**  `hypVolume` is a `withDensity`
     measure, so its integrals are `ℝ≥0∞`-valued `∫⁻`; H4-1
     (`integral_Ioi_rpow_neg_three`) is a Bochner `∫`.  `fibreMass_eq`
     reconciles them through `ofReal_integral_eq_lintegral_ofReal`, which needs
     the integrand's honest integrability (`integrableOn_Ioi_rpow_of_lt`, valid
     exactly because the exponent `−3 < −1`) — i.e. the convergence H4-1
     established is what licenses the bridge, not a formality.

  WHY THE DISK HYPOTHESIS IS NOT COSMETIC.  `fibreMass_eq_top` proves the
  converse: over a base point ON or OUTSIDE the circle the chimney's floor
  degenerates to `z > 0` and the fibre carries INFINITE mass.  So
  `hypVolume_chimney_of_subset_disk`'s hypothesis is the exact boundary between
  a finite and an infinite answer, and is stated rather than assumed away.

  WHAT IS *NOT* HERE — read before citing.

  * **No triangle, no angles, no tetrahedron, no Λ.**  As in H3, `chimney` is
    over an ARBITRARY base.  H4-3 (evaluating the base integral over a triangle
    inscribed in the circle), H4-4 (the orthoscheme value `½Λ(θ)`) and H4-5
    (assembly into `Λ(α)+Λ(β)+Λ(γ)`) are open.  Nothing here says a chimney IS
    an ideal tetrahedron — that identification is Milnor's geometry and needs
    hyperbolic structure Mathlib does not have.
  * **The obtuse case is still untouched**, and is still the flagged place to
    go wrong: Milnor subdivides from the circumcentre only "if all three angles
    are acute", and otherwise a piece enters with a MINUS sign (`qou-w3eg`).
  * **H2 remains partial** — dilation and horizontal translation only; the
    Möbius/inversion half of `Isom(H³)` is not proved, so "hyperbolic volume"
    is still a name backed by two generators, not the full isometry group.
  * **Nothing wired.**  No mass, binding, or substrate claim.

  Archimedean (ℝ): Lebesgue measure, `sqrt`, ordering — §7c.

  -- Ref: [milnor1982] Appendix (the normalization and the base-integral route)
  -- Ref: [thurston1978] Ch. 7
  -- Ref: [leitner2026] beans qou-5gai (H4-2), qou-w3eg (H4-2), qou-idvt (T2)
-/

/-!

The earlier steps of this file are a chain of modules under `HyperbolicVolumeFubini/`, one
archimedean step each (issue #12834).

Archimedean step: T3 hypVolume_chimney_of_subset_disk
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

/-- The pointwise corollary, for a base in the OPEN disk. -/
theorem hypVolume_chimney_of_subset_disk {T : Set (ℝ × ℝ)} (hT : MeasurableSet T) {R : ℝ}
    (hTR : ∀ w ∈ T, w.1 ^ 2 + w.2 ^ 2 < R ^ 2) :
    hypVolume (chimney T R)
      = ∫⁻ w in T, ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))) := by
  rw [hypVolume_chimney hT R]
  exact setLIntegral_congr_fun hT fun w hw => fibreMass_eq (hTR w hw)

end QOU.Archimedean.HyperbolicVolume
