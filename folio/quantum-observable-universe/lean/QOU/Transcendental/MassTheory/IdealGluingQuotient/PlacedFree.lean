import QOU.Transcendental.MassTheory.IdealGluingQuotient.FacesThroughPoint
import QOU.Transcendental.MassTheory.IdealGluingQuotient.DevRelOfMem

/-!
# The space of an ideal gluing: `placed_free`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `placed_free`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Core.TetTileGroup
open QOU.Core.TetFaceCorners

/-- **The pairing group acts freely on `ℍ³`.** -/
theorem placed_free {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions) {γ : SL2C} (hγ : γ ∈ D.pairGroup)
    {y : Fin 3 → ℝ} (hy : y ∈ upperHalf) (h : poincareExt (γ : SL2C) y = y) : γ = 1 := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  have hfs : FaceStep D.toGluing D.pair D.stdForms D.g := fun i k p hp => faceStep_of_conditions D hC i k hp
  have hγr : Reach D.toGluing D.pair 0 0 γ := (reach_iff_mem_closure hwf hpp hC.consistent hC.connected 0 γ).2 hγ
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
  obtain ⟨x, hx⟩ := (placed_tet_tiling D hC).1.2 ⟨y, hy⟩
  obtain ⟨⟨⟨j, z⟩, hz⟩, rfl⟩ := Quotient.exists_rep x
  obtain rfl : z = ⟨y, hy⟩ := hx
  have hj : y ∈ tetTile D.stdForms D.g 1 j := hz
  have hj' : y ∈ tetTile D.stdForms D.g 1 (holSMul hγr j) := by
    rw [mem_tetTile_smul, one_mul]
    have := (mem_tetTile_poincareExt hβ γ 1 j hy).1 hj
    rwa [h, mul_one] at this
  have hrel : tetRel D.stdForms D.g 1 y j (holSMul hγr j) := devRel_of_mem D hC ⟨y, hy⟩ hj hj'
  obtain ⟨hpos, hcarry⟩ := faces_through_point D hC hy
  have hmem : ∀ a : TetIdx D.toGluing D.pair 0, y ∈ tetTile D.stdForms D.g 1 a ↔ ∀ k, 0 ≤ faceVal D y a.1 k := fun a => by
    simp only [tetTile, Set.mem_setOf_eq, one_mul, faceVal]
    exact ⟨fun h => h.2, fun h => ⟨hy, h⟩⟩
  -- the values on the faces of `γ j` are those on the faces of `j`, up to positive factors
  have hsign : ∀ k, faceVal D y (holSMul hγr j).1 k = 0 ↔ faceVal D y j.1 k = 0 := fun k => by
    have h1 := sign_pullSL_mul _ (hβ j.1.1 k) γ (j.1.2 * D.g j.1.1) hy
    have h2 : poincareExt (γ⁻¹ : SL2C) y = y := by
      have := poincareExt_inv_apply γ hy
      rwa [h] at this
    rw [h2, ← mul_assoc] at h1
    exact eq_zero_iff_of_sign h1.1 h1.2
  let Z : Fin n × SL2C → Set (Fin 4) := fun s => {k | (∀ m, 0 ≤ faceVal D y s m) ∧ faceVal D y s k = 0}
  -- a face crossed at `y` contains `y`
  have hface : ∀ (a : TetIdx D.toGluing D.pair 0) k, y ∈ tetTile D.stdForms D.g 1 a →
      y ∈ tetTile D.stdForms D.g 1 (tetCross a k) → faceVal D y a.1 k = 0 := by
    intro a k ha hb
    refine le_antisymm (not_lt.1 fun h0 => ?_) ((hmem a).1 ha k)
    refine not_mem_tetCross hwf hpp hβ hfs 1 a k ?_ hb
    rw [one_mul]; exact h0
  have hEq := QOU.Core.IdealGluingFree.eq_of_chain (G := D.toGluing) (pair := D.pair) hwf hpp
    (fun φ hφ => by
      obtain ⟨N, h1, h2, h3, -, h4⟩ := hC.edge φ hφ
      exact ⟨N, h1, h2, h3, h4⟩)
    (R := fun s s' => ∃ a a' : TetIdx D.toGluing D.pair 0, a.1 = s ∧ a'.1 = s' ∧ tetStep D.stdForms D.g 1 y a a')
    (Z := Z)
    (fun s s' ⟨a, a', h1, h2, h3⟩ => ⟨a', a, h2, h1, tetStep_symm hwf hpp 1 h3⟩)
    (by
      rintro _ _ ⟨a, a', rfl, rfl, ha, ha', k, rfl⟩
      have h0 := hface a k ha ha'
      refine ⟨k, ⟨(hmem a).1 ha, h0⟩, rfl, fun l hl => ⟨(hmem _).1 ha', ?_⟩⟩
      by_cases hlk : l = k
      · subst hlk
        have := hface (tetCross a l) (D.partner a.1.1 l).2 ha' (by rw [tetCross_back hwf hpp]; exact ha)
        rw [hwf.2.2.1]; exact this
      · exact hcarry a.1 k l (Ne.symm hlk) h0 hl.2)
    (by
      intro s a ha b hb c hc hab
      by_contra hcon
      push_neg at hcon
      obtain ⟨m, hm⟩ := exists_fourth a b c hab hcon.1 hcon.2
      obtain ⟨k, hk, hk0⟩ := hpos s m
      rcases hm k hk with rfl | rfl | rfl
      · exact hk0.ne' ha.2
      · exact hk0.ne' hb.2
      · exact hk0.ne' hc.2)
    (t := j.1) (t' := (holSMul hγr j).1)
    (by
      have key : ∀ a b : TetIdx D.toGluing D.pair 0, tetRel D.stdForms D.g 1 y a b → Relation.EqvGen (fun s s' => ∃ a a' : TetIdx D.toGluing D.pair 0,
          a.1 = s ∧ a'.1 = s' ∧ tetStep D.stdForms D.g 1 y a a') a.1 b.1 := by
        intro a b hab
        induction hab with
        | rel a b h => exact Relation.EqvGen.rel _ _ ⟨a, b, rfl, rfl, h⟩
        | refl => exact Relation.EqvGen.refl _
        | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
        | trans _ _ _ _ _ ih₁ ih₂ => exact Relation.EqvGen.trans _ _ _ ih₁ ih₂
      exact key _ _ hrel)
    rfl
    (by
      ext k
      simp only [Z, Set.mem_setOf_eq, hsign]
      exact ⟨fun h => ⟨(hmem j).1 hj, h.2⟩, fun h => ⟨(hmem _).1 hj', h.2⟩⟩)
  have h2 := congrArg Prod.snd hEq
  exact mul_eq_right.1 (show γ * j.1.2 = j.1.2 from h2)

end QOU.Archimedean.IdealPoincareGlobalStep
