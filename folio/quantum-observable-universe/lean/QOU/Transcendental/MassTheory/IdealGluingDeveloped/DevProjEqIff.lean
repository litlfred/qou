import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The developed space of an ideal gluing: `devProj_eq_iff`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `devProj_eq_iff`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The fibres of the projection are the orbits of the closed walks.** -/
theorem devProj_eq_iff {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    (x x' : DevSpace D) : devProj hC x = devProj hC x' ↔
      ∃ (γ : SL2C) (hγ : Reach D.toGluing D.pair 0 0 γ), devAct hC hγ x = x' := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  -- the points of the developed space over a point of a tetrahedron
  let S : (Σ i, ClosedTet D i) → Set (DevSpace D) := fun a =>
    {x | ∃ (h : SL2C) (hr : Reach D.toGluing D.pair 0 a.1 h) (y : ↥(upperHalf : Set (Fin 3 → ℝ)))
      (hy : y ∈ D.devTile ⟨(a.1, h), hr⟩), y.1 = poincareExt (h : SL2C) a.2.1.1 ∧ devPt _ y hy = x}
  have memS : ∀ (a : Σ i, ClosedTet D i) (h : SL2C) (hr : Reach D.toGluing D.pair 0 a.1 h),
      (⟨poincareExt (h : SL2C) a.2.1.1, poincareExt_mapsTo h.2 a.2.1.2⟩ :
        ↥(upperHalf : Set (Fin 3 → ℝ))) ∈ D.devTile ⟨(a.1, h), hr⟩ := fun a h hr => by
    rw [mem_devTile_iff]
    simp only [poincareExt_inv_apply h a.2.1.2]
    exact a.2.2
  have hS : ∀ a b, faceRel D a b → S a = S b := by
    rintro ⟨i, p⟩ ⟨i', p'⟩ ⟨k, h0, h1, h2⟩
    dsimp only at h0 h1 h2
    subst h1
    -- crossing the face
    have cross : ∀ (h : SL2C) (hr : Reach D.toGluing D.pair 0 i h)
        (y : ↥(upperHalf : Set (Fin 3 → ℝ))) (_ : y.1 = poincareExt (h : SL2C) p.1.1)
        (hy : y ∈ D.devTile ⟨(i, h), hr⟩)
        (hy' : y ∈ D.devTile ⟨((D.partner i k).1, h * (D.pair i k)⁻¹), Reach.step k hr⟩),
        devPt _ y hy = devPt _ y hy' := fun h hr y _ hy hy' =>
      Quotient.sound (Relation.EqvGen.rel _ _ ⟨rfl, Relation.EqvGen.rel _ _ ⟨hy, hy', k, rfl⟩⟩)
    have e0 : ∀ h : SL2C, poincareExt (h * (D.pair i k)⁻¹ : SL2C) p'.1.1 =
        poincareExt (h : SL2C) p.1.1 := fun h => by
      rw [h2, poincareExt_mul_SL _ _ (poincareExt_mapsTo (D.pair i k).2 p.1.2),
        poincareExt_inv_apply _ p.1.2]
    ext x
    constructor
    · rintro ⟨h, hr, y, hy, e, rfl⟩
      have hy' : y ∈ D.devTile ⟨((D.partner i k).1, h * (D.pair i k)⁻¹), Reach.step k hr⟩ := by
        have := memS ⟨(D.partner i k).1, p'⟩ _ (Reach.step k hr)
        convert this using 1
        exact Subtype.ext (e.trans (e0 h).symm)
      exact ⟨_, Reach.step k hr, y, hy', e.trans (e0 h).symm, (cross h hr y e hy hy').symm⟩
    · rintro ⟨h', hr', y, hy', e, rfl⟩
      have hr : Reach D.toGluing D.pair 0 i (h' * D.pair i k) :=
        hr'.trans (Reach.step_back hwf hpp i k)
      have e1 : y.1 = poincareExt (h' * D.pair i k : SL2C) p.1.1 := by
        rw [← e0, mul_inv_cancel_right]; exact e
      have hy : y ∈ D.devTile ⟨(i, h' * D.pair i k), hr⟩ := by
        have := memS ⟨i, p⟩ _ hr
        convert this using 1
        exact Subtype.ext e1
      refine ⟨_, hr, y, hy, e1, ?_⟩
      have e2 : (⟨((D.partner i k).1, h' * D.pair i k * (D.pair i k)⁻¹), Reach.step k hr⟩ :
          TetIdx D.toGluing D.pair 0) = ⟨((D.partner i k).1, h'), hr'⟩ :=
        Subtype.ext (Prod.ext rfl (mul_inv_cancel_right _ _))
      refine (cross _ hr y e1 hy (by rw [e2]; exact hy')).trans ?_
      congr 1
  let SQ : GluedTets D → Set (DevSpace D) := Quot.lift S hS
  have mem_SQ : ∀ x, x ∈ SQ (devProj hC x) := fun x => by
    obtain ⟨⟨⟨⟨⟨i, h⟩, hr⟩, y⟩, hy⟩, rfl⟩ := Quotient.exists_rep x
    exact ⟨h, hr, y, hy, (poincareExt_apply_inv h y.2).symm, rfl⟩
  constructor
  · intro e
    have h1 := mem_SQ x
    have h2 := mem_SQ x'
    rw [← e] at h2
    generalize devProj hC x = z at h1 h2
    obtain ⟨a, rfl⟩ := Quot.exists_rep z
    obtain ⟨h, hr, y, hy, e1, rfl⟩ := h1
    obtain ⟨h', hr', y', hy', e2, rfl⟩ := h2
    obtain ⟨hγ, hγj⟩ := exists_holSMul_eq hwf hpp (⟨(a.1, h), hr⟩ : TetIdx D.toGluing D.pair 0)
      ⟨(a.1, h'), hr'⟩ rfl
    refine ⟨_, hγ, ?_⟩
    have e3 : (⟨poincareExt (h' * h⁻¹ : SL2C) y.1, poincareExt_mapsTo (h' * h⁻¹).2 y.2⟩ :
        ↥(upperHalf : Set (Fin 3 → ℝ))) = y' := Subtype.ext (by
      change poincareExt (h' * h⁻¹ : SL2C) y.1 = y'.1
      rw [poincareExt_mul_SL _ _ y.2, e1, poincareExt_inv_apply h a.2.1.2, e2])
    subst e3
    change devPt (holSMul hγ _) _ _ = _
    congr 1
  · rintro ⟨γ, hγ, rfl⟩
    obtain ⟨⟨⟨⟨⟨i, h⟩, hr⟩, y⟩, hy⟩, rfl⟩ := Quotient.exists_rep x
    refine congrArg (Quot.mk _) (Sigma.ext rfl (heq_of_eq (Subtype.ext (Subtype.ext ?_))))
    change poincareExt (h⁻¹ : SL2C) y.1 = poincareExt ((γ * h)⁻¹ : SL2C) (poincareExt (γ : SL2C) y.1)
    rw [mul_inv_rev, poincareExt_mul_SL _ _ (poincareExt_mapsTo γ.2 y.2),
      poincareExt_inv_apply γ y.2]

end QOU.Archimedean.IdealPoincareGlobalStep
