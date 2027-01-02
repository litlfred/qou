import QOU.BraidsAndKnots.ColouredJonesMirror
import QOU.Transcendental.MathlibExt.SphereChart.ExistsExtension
import QOU.Transcendental.VolumeConjecture.Statement

/-!
# The volume conjecture for the mirror image

A link and its mirror image have homeomorphic complements. Their coloured Jones polynomials at a root of unity are complex conjugate numbers. So the volume conjecture
holds for a link if and only if it holds for its mirror image.

Archimedean step: T3 `volumeConjectureFor_mirror`
-/

set_option autoImplicit false

namespace QOU.VolumeConjecture

open Set QOU.HyperbolicVolume QOU.LinkCarrier.KashaevJones QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid Filter
open _root_.MathlibExt.SphereChart QOU.Knot.FigureEightVolume

/-- **The volume conjecture for a link and for its mirror image.** -/
theorem volumeConjectureFor_mirror (L : PolygonalLink ℝ (Fin 3 → ℝ)) (hL : 0 < L.k) (hL' : 0 < (L.map refl₃).k) :
    (∀ v, HasHyperbolicVolume (linkCompl (L.map refl₃)) v ↔ HasHyperbolicVolume (linkCompl L) v) ∧
      (∀ N, jonesGrowth ⟨⟦L.map refl₃⟧, hL'⟩ N = jonesGrowth ⟨⟦L⟧, hL⟩ N) ∧
      (VolumeConjectureFor (L.map refl₃) hL' ↔ VolumeConjectureFor L hL) := by
  have im : refl₃ '' L.carrier = (L.map refl₃).carrier := by
    ext x
    rw [PolygonalLink.mem_carrier, dedges_map]
    constructor
    · rintro ⟨y, hy, rfl⟩
      obtain ⟨e, he, hy⟩ := PolygonalLink.mem_carrier.1 hy
      refine ⟨_, ⟨e.1, e.2, he, rfl⟩, ?_⟩
      have h := mem_image_of_mem refl₃.toAffineMap hy
      rwa [image_segment] at h
    · rintro ⟨_, ⟨a, b, he, rfl⟩, hx⟩
      have h : x ∈ refl₃.toAffineMap '' segment ℝ a b := by rw [image_segment]; exact hx
      obtain ⟨y, hy, rfl⟩ := h
      exact ⟨y, PolygonalLink.mem_carrier.2 ⟨(a, b), he, hy⟩, rfl⟩
  obtain ⟨Φ, hΦ⟩ := exists_extension refl₃.toHomeomorphOfFiniteDimensional
  have mem : ∀ y, y ∈ linkInSphere L ↔ Φ y ∈ linkInSphere (L.map refl₃) := fun y => by
    have e : Φ '' linkInSphere L = linkInSphere (L.map refl₃) := by
      rw [linkInSphere, linkInSphere, ← im, image_image, image_image]
      exact image_congr fun x _ => hΦ x
    rw [← e, Φ.injective.mem_set_image]
  let e : linkCompl L ≃ₜ linkCompl (L.map refl₃) := Φ.subtype fun y => not_congr (mem y)
  have tr : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (_ : X ≃ₜ Y) {v : ℝ}, HasHyperbolicVolume X v → HasHyperbolicVolume Y v := by
    intro X Y _ _ e v hv
    obtain ⟨Γ, p, free, cov, surj, orb, T⟩ := hv
    exact ⟨Γ, (e : C(X, Y)).comp p, free, e.comp_isCoveringMap cov, e.surjective.comp surj, fun y y' => e.injective.eq_iff.trans (orb y y'), T⟩
  have V : ∀ v, HasHyperbolicVolume (linkCompl (L.map refl₃)) v ↔ HasHyperbolicVolume (linkCompl L) v := fun v => ⟨tr e.symm, tr e⟩
  have J : ∀ N, jonesGrowth ⟨⟦L.map refl₃⟧, hL'⟩ N = jonesGrowth ⟨⟦L⟧, hL⟩ N := by
    intro N
    have u : (quarterRoot (N + 1))⁻¹ = Units.map (starRingEnd ℂ).toMonoidHom (quarterRoot (N + 1)) := by
      refine Units.ext ?_
      rw [Units.val_inv_eq_inv_val]
      change (Complex.exp _)⁻¹ = (starRingEnd ℂ) (Complex.exp _)
      rw [← Complex.exp_neg, ← Complex.exp_conj, map_mul, Complex.conj_ofReal, Complex.conj_I, mul_neg]
    unfold jonesGrowth
    have m := map_colouredJonesR3 (N + 1) (quarterRoot (N + 1)) (starRingEnd ℂ) ⟨⟦L⟧, hL⟩
    rw [colouredJonesR3_mirror (N + 1) _ hL hL', u]
    exact congrArg (fun x : ℝ => 2 * Real.pi / ((N + 1 : ℕ) : ℝ) * Real.log x) ((congrArg norm m.symm).trans (RCLike.norm_conj _))
  refine ⟨V, J, forall_congr' fun v => imp_congr (V v) (tendsto_congr J)⟩

end QOU.VolumeConjecture
