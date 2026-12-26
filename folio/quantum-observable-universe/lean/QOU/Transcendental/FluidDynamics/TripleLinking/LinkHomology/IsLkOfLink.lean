import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.KnotPairCurves
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.KnotPairSymm

/-!
# Additive functions of loops in the complement of a two-component link: `of_link`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `of_link`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma IsLk.of_link {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) {P Q : PathHom (Off X Y) ℤ} (H : IsLk X Y r P Q) {a : Off X Y}
    (γ : Path a a) {c : ℝ → S3} (hc : S3.ClosedCurve 1 c) (e : ∀ t : unitInterval, c t = γ t) {p q : ℤ} (hp : IsLink c Y p) (hq : IsLink c X q) :
    P.val γ = p ∧ Q.val γ = q := by
  have bl := baseLoop_pLoop γ
  obtain ⟨p', q', hd, hl⟩ := exists_hasDegs_charQ h.curves hr bl.per bl.off
  obtain ⟨e1, e2⟩ := (H.degs γ).unique hd
  obtain ⟨l1, l2⟩ := hl c hc fun s hs => by
    rw [pLoop_eq _ hs]; exact (e ⟨s, hs⟩).trans (congrArg Subtype.val (γ.extend_extends' ⟨s, hs⟩).symm)
  exact ⟨e1.trans (l1.unique hc (closedCurve_of_smooth h.hY.smooth h.hY.periodic) hp),
    e2.trans (l2.unique hc (closedCurve_of_smooth h.hX.smooth h.hX.periodic) hq)⟩

end QOU.TripleLinking
