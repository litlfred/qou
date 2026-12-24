import QOU.Transcendental.SimplexGluing.Space
import QOU.Transcendental.MassTheory.IdealGluingQuotient.GluedTets
import QOU.Core.FigureEightTable

/-!
# Ideal tetrahedra as simplices: `gluedTets_homeomorph_of_maps`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `gluedTets_homeomorph_of_maps`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.QuaternionPoincare QOU.Core.SimplexGluing QOU.Core.IdealGluingCombinatorics
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Homeomorphisms of the tetrahedra that respect the face pairings glue** to a homeomorphism of the glued
simplices, without their vertices, and the glued ideal tetrahedra. -/
theorem gluedTets_homeomorph_of_maps {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hwf : D.WellFormed)
    (φ : ∀ i, Point (Fin 4) ℝ 2 ≃ₜ ClosedTet D i)
    (hface : ∀ i p k, p.coord k = 0 ↔ faceVal D (φ i p).1.1 (i, 1) k = 0)
    (hpair : ∀ i k (τ : Equiv.Perm (Fin 4)) (p : Point (Fin 4) ℝ 2), (∀ v, D.perm i k v = τ v) → p.coord k = 0 →
      (φ (D.partner i k).1 (p.map τ)).1.1 = poincareExt (D.pair i k : SL2C) (φ i p).1.1) :
    ∃ e : Glue.Space (Glue.ofGluing D.toGluing) ℝ 2 ≃ₜ GluedTets D,
      ∀ i p, e (Glue.pt _ i p) = Quot.mk _ ⟨i, φ i p⟩ := by
  -- the bijections of vertices
  have hbij : ∀ i k, Function.Injective (D.perm i k) := fun i k =>
    Function.LeftInverse.injective (hwf.2.2.2.1 i k)
  let σ : Fin n → Fin 4 → Equiv.Perm (Fin 4) := fun i k =>
    Equiv.ofBijective (D.perm i k) (Finite.injective_iff_bijective.1 (hbij i k))
  have hrel : ∀ a b : Fin n × Point (Fin 4) ℝ 2, Glue.Rel (Glue.ofGluing D.toGluing) a b →
      (Quot.mk (faceRel D) ⟨a.1, φ a.1 a.2⟩ : GluedTets D) = Quot.mk _ ⟨b.1, φ b.1 b.2⟩ := by
    intro a b h
    induction h with
    | rel a b h =>
      obtain ⟨⟨rfl, hτ⟩, hk⟩ := h
      exact Quot.sound ⟨_, (hface _ _ _).1 hk, rfl, hpair _ _ _ _ hτ hk⟩
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih ih' => exact ih.trans ih'
  have hrel' : ∀ a b : Σ i, ClosedTet D i, faceRel D a b →
      Glue.pt (Glue.ofGluing D.toGluing) a.1 ((φ a.1).symm a.2) = Glue.pt _ b.1 ((φ b.1).symm b.2) := by
    rintro ⟨i, a⟩ ⟨j, b⟩ ⟨k, hk, hj, hb⟩
    obtain ⟨p, rfl⟩ := (φ i).surjective a
    obtain rfl : j = (D.partner i k).1 := hj
    have hk' : p.coord k = 0 := (hface i p k).2 hk
    have h : b = φ _ (p.map (σ i k)) := Subtype.ext (Subtype.ext (hb.trans (hpair i k (σ i k) p (fun _ => rfl) hk').symm))
    subst h
    simp only [Homeomorph.symm_apply_apply]
    exact Quot.sound (Relation.EqvGen.rel _ _ (Glue.Step.mk ⟨rfl, fun _ => rfl⟩ hk'))
  let F : Glue.Space (Glue.ofGluing D.toGluing) ℝ 2 → GluedTets D :=
    Quot.lift (fun a => Quot.mk _ ⟨a.1, φ a.1 a.2⟩) fun a b h => hrel _ _ h
  let F' : GluedTets D → Glue.Space (Glue.ofGluing D.toGluing) ℝ 2 :=
    Quot.lift (fun a => Glue.pt _ a.1 ((φ a.1).symm a.2)) hrel'
  refine ⟨
    { toFun := F
      invFun := F'
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := ?_
      continuous_invFun := ?_ }, fun i p => rfl⟩
  · rintro ⟨i, p⟩
    show Glue.pt _ i ((φ i).symm (φ i p)) = _
    rw [Homeomorph.symm_apply_apply]; rfl
  · rintro ⟨i, p⟩
    show Quot.mk _ (⟨i, φ i ((φ i).symm p)⟩ : Σ i, ClosedTet D i) = _
    rw [Homeomorph.apply_symm_apply]
  · refine continuous_quot_lift _ (continuous_quot_mk.comp ?_)
    exact continuous_sigma fun i => continuous_sigmaMk.comp (φ i).continuous
  · refine continuous_quot_lift _ (?_ : Continuous fun a : Σ i, ClosedTet D i => Glue.pt _ a.1 ((φ a.1).symm a.2))
    exact continuous_sigma fun i => (continuous_quot_mk.comp continuous_sigmaMk).comp (φ i).symm.continuous

end QOU.Archimedean.IdealPoincareGlobalStep
