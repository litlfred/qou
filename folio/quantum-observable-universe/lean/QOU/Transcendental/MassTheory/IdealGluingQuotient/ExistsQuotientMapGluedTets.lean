import QOU.Core.TetFaceCorners
import QOU.Transcendental.MassTheory.IdealGluingQuotient.DevRelOfMem
import QOU.Transcendental.MassTheory.IdealGluingQuotient.GluedTets
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.GluedOfDevRel

/-!
# The space of an ideal gluing: `exists_quotientMap_gluedTets`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `exists_quotientMap_gluedTets`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Archimedean.HyperbolicVolume
open QOU.Core.TetFaceCorners

variable {n : ℕ} (D : PlacedIdealGluing n)

/-- **The space glued from the tetrahedra is the quotient of `ℍ³` by the pairing group.** -/
theorem exists_quotientMap_gluedTets [NeZero n] (hC : D.Conditions) :
    ∃ q : ↥(upperHalf : Set (Fin 3 → ℝ)) → GluedTets D, IsQuotientMap q ∧
      (∀ x y, q x = q y ↔ ∃ γ ∈ D.pairGroup, poincareExt (γ : SL2C) x.1 = y.1) ∧
      ∀ a : Σ i, ClosedTet D i, q a.2.1 = Quot.mk _ a := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  have hfs : FaceStep D.toGluing D.pair D.stdForms D.g := fun i k p hp => faceStep_of_conditions D hC.toEdgeConditions i k hp
  have hreach : ∀ i h, Reach D.toGluing D.pair 0 i h ↔ h ∈ D.pairGroup := fun i h =>
    reach_iff_mem_closure hwf hpp hC.consistent hC.connected i h
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
  obtain ⟨⟨hinj, hsurj⟩, hcont, hopen⟩ := placed_tet_tiling D hC
  have hUH : ∀ (g : SL2C), Continuous fun y : ↥(upperHalf : Set (Fin 3 → ℝ)) =>
      (⟨poincareExt (g : SL2C) y.1, poincareExt_mapsTo g.2 y.2⟩ : ↥(upperHalf : Set (Fin 3 → ℝ))) := fun g =>
    Continuous.subtype_mk ((continuousOn_poincareExt g).comp_continuous continuous_subtype_val fun y => y.2) _
  -- the local point of a developed tetrahedron
  have hloc : ∀ (j : TetIdx D.toGluing D.pair 0) (y : ↥(upperHalf : Set (Fin 3 → ℝ))), y ∈ D.devTile j ↔
      ∀ k, 0 ≤ faceVal D (poincareExt (j.1.2⁻¹ : SL2C) y.1) (j.1.1, 1) k :=
    mem_devTile_iff D
  let F : TilePt D.devTile → GluedTets D := fun a =>
    Quot.mk _ ⟨a.1.1.1.1, ⟨⟨poincareExt (a.1.1.1.2⁻¹ : SL2C) a.1.2.1, poincareExt_mapsTo (a.1.1.1.2⁻¹).2 a.1.2.2⟩,
      (hloc a.1.1 a.1.2).1 a.2⟩⟩
  have hFc : Continuous F := by
    refine continuous_quot_mk.comp ?_
    refine continuous_iff_continuousAt.2 fun a => ?_
    obtain ⟨⟨j₀, y₀⟩, hy₀⟩ := a
    -- the index is locally constant
    have hO : IsOpen {b : TilePt D.devTile | b.1.1 = j₀} :=
      (isOpen_discrete {j₀}).preimage (continuous_fst.comp continuous_subtype_val)
    have hcl : ∀ j : TetIdx D.toGluing D.pair 0, Continuous fun y : {y // y ∈ D.devTile j} =>
        (⟨j.1.1, ⟨⟨poincareExt (j.1.2⁻¹ : SL2C) y.1.1, poincareExt_mapsTo (j.1.2⁻¹).2 y.1.2⟩, (hloc j y.1).1 y.2⟩⟩ :
          Σ i, ClosedTet D i) := fun j =>
      continuous_sigmaMk.comp (((hUH j.1.2⁻¹).comp continuous_subtype_val).subtype_mk _)
    rw [← continuousWithinAt_iff_continuousAt (hO.mem_nhds rfl)]
    refine continuousWithinAt_iff_continuousAt_restrict _ (show (⟨(j₀, y₀), hy₀⟩ : TilePt D.devTile) ∈ {b : TilePt D.devTile | b.1.1 = j₀} from rfl) |>.2 ?_
    refine Continuous.continuousAt ?_
    have h2 : Continuous fun b : {b : TilePt D.devTile | b.1.1 = j₀} =>
        (⟨b.1.1.2, by have := b.1.2; rw [b.2] at this; exact this⟩ : {y // y ∈ D.devTile j₀}) :=
      Continuous.subtype_mk (continuous_snd.comp (continuous_subtype_val.comp continuous_subtype_val)) _
    refine ((hcl j₀).comp h2).congr ?_
    rintro ⟨⟨⟨j, y⟩, hy⟩, h⟩
    change j = j₀ at h
    subst h
    rfl
  -- the two local points of a point in two developed tetrahedra are glued
  have hstep : ∀ (y : ↥(upperHalf : Set (Fin 3 → ℝ))) (j j' : TetIdx D.toGluing D.pair 0) (_ : D.devRel y j j')
      (hj : y ∈ D.devTile j) (hj' : y ∈ D.devTile j'), F ⟨(j, y), hj⟩ = F ⟨(j', y), hj'⟩ :=
    fun y j j' h hj hj' => glued_of_devRel D hC.toEdgeConditions h hj hj'
  have hcov : ∀ y : ↥(upperHalf : Set (Fin 3 → ℝ)), ∃ j : TetIdx D.toGluing D.pair 0, y ∈ D.devTile j := by
    intro y
    obtain ⟨e, he⟩ := hsurj y
    obtain ⟨⟨⟨j, z⟩, hz⟩, rfl⟩ := Quotient.exists_rep e
    obtain rfl : z = y := he
    exact ⟨j, hz⟩
  choose J hJ using hcov
  let q : ↥(upperHalf : Set (Fin 3 → ℝ)) → GluedTets D := fun y => F ⟨(J y, y), hJ y⟩
  have hqF : ∀ a : TilePt D.devTile, q a.1.2 = F a := fun a =>
    hstep a.1.2 _ _ (devRel_of_mem D hC a.1.2 (hJ _) a.2) _ _
  have hsnd : IsQuotientMap fun a : TilePt D.devTile => a.1.2 :=
    (hopen.isQuotientMap hcont hsurj).comp isQuotientMap_quotient_mk'
  have hqc : Continuous q := hsnd.continuous_iff.2 (hFc.congr fun a => (hqF a).symm)
  -- the tetrahedra in their places
  have hbase : ∀ a : Σ i, ClosedTet D i, q a.2.1 = Quot.mk _ a := by
    rintro ⟨i, p⟩
    have hj : p.1 ∈ D.devTile ⟨(i, 1), (hreach i 1).2 (one_mem _)⟩ := by
      rw [hloc]
      simp only [inv_one]
      have : poincareExt (1 : SL2C) p.1.1 = p.1.1 := poincareExt_one _
      rw [this]; exact p.2
    refine (hqF ⟨(⟨(i, 1), (hreach i 1).2 (one_mem _)⟩, p.1), hj⟩).trans ?_
    refine congrArg (Quot.mk _) (Sigma.ext rfl (heq_of_eq (Subtype.ext (Subtype.ext ?_))))
    change poincareExt ((1 : SL2C)⁻¹ : SL2C) p.1.1 = p.1.1
    rw [inv_one]; exact poincareExt_one _
  refine ⟨q, ?_, fun x y => ⟨fun h => ?_, ?_⟩, hbase⟩
  · refine IsQuotientMap.of_comp (f := fun a : Σ i, ClosedTet D i => a.2.1) ?_ hqc ?_
    · exact continuous_sigma fun i => continuous_subtype_val
    · rw [show (q ∘ fun a : Σ i, ClosedTet D i => a.2.1) = Quot.mk (faceRel D) from funext hbase]
      exact isQuotientMap_quot_mk
  · -- the orbit of a point is constant on the glued space
    let O : GluedTets D → Set (Fin 3 → ℝ) := Quot.lift
      (fun a => {z | ∃ γ ∈ D.pairGroup, poincareExt (γ : SL2C) a.2.1.1 = z}) (by
        rintro ⟨i, p⟩ ⟨i', p'⟩ ⟨k, -, -, h⟩
        have hk : D.pair i k ∈ D.pairGroup := Subgroup.subset_closure ⟨(i, k), rfl⟩
        change p'.1.1 = poincareExt (D.pair i k : SL2C) p.1.1 at h
        ext z
        simp only [Set.mem_setOf_eq, h]
        constructor
        · rintro ⟨γ, hγ, rfl⟩
          refine ⟨γ * (D.pair i k)⁻¹, mul_mem hγ (inv_mem hk), ?_⟩
          rw [poincareExt_mul_SL _ _ (poincareExt_mapsTo (D.pair i k).2 p.1.2), poincareExt_inv_apply _ p.1.2]
        · rintro ⟨γ, hγ, rfl⟩
          exact ⟨γ * D.pair i k, mul_mem hγ hk, poincareExt_mul_SL _ _ p.1.2⟩)
    have hO : ∀ z : ↥(upperHalf : Set (Fin 3 → ℝ)), O (q z) = {w | ∃ γ ∈ D.pairGroup, poincareExt (γ : SL2C) z.1 = w} := by
      intro z
      have hg : (J z).1.2 ∈ D.pairGroup := (hreach _ _).1 (J z).2
      ext w
      change (∃ γ ∈ D.pairGroup, poincareExt (γ : SL2C) (poincareExt ((J z).1.2⁻¹ : SL2C) z.1) = w) ↔ _
      constructor
      · rintro ⟨γ, hγ, rfl⟩
        exact ⟨γ * (J z).1.2⁻¹, mul_mem hγ (inv_mem hg), poincareExt_mul_SL _ _ z.2⟩
      · rintro ⟨γ, hγ, rfl⟩
        refine ⟨γ * (J z).1.2, mul_mem hγ hg, ?_⟩
        rw [← poincareExt_mul_SL _ _ z.2, mul_assoc, mul_inv_cancel, mul_one]
    have h1 : y.1 ∈ O (q y) := by rw [hO]; exact ⟨1, one_mem _, poincareExt_one _⟩
    rw [← h, hO] at h1
    exact h1
  · rintro ⟨γ, hγ, h⟩
    have hγr : Reach D.toGluing D.pair 0 0 γ := (hreach 0 γ).2 hγ
    have h1 : y ∈ D.devTile (holSMul hγr (J x)) := by
      change y.1 ∈ tetTile D.stdForms D.g 1 _
      rw [mem_tetTile_smul, one_mul, ← h]
      have := (mem_tetTile_poincareExt hβ γ 1 (J x) x.2).1 (hJ x)
      rwa [mul_one] at this
    refine Eq.trans ?_ (hqF ⟨(holSMul hγr (J x), y), h1⟩).symm
    refine congrArg (Quot.mk _) (Sigma.ext rfl (heq_of_eq (Subtype.ext (Subtype.ext ?_))))
    change poincareExt ((J x).1.2⁻¹ : SL2C) x.1 = poincareExt ((γ * (J x).1.2)⁻¹ : SL2C) y.1
    rw [mul_inv_rev, poincareExt_mul_SL _ _ y.2, ← h, poincareExt_inv_apply _ x.2]

end QOU.Archimedean.IdealPoincareGlobalStep
