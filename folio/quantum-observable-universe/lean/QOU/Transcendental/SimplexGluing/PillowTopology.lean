import Mathlib.Topology.Instances.Int
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Separation.Hausdorff
import QOU.Core.Pillowcase

/-!
# SimplexGluing: the topology of the pillowcase

* `pillow_topology`: the projection of the plane onto the pillowcase is continuous and open, the pillowcase is
  Hausdorff, and the four corners are closed.

Archimedean step: T3 `pillow_topology`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core

/-- The quotient topology. -/
instance : TopologicalSpace (Pillowcase ℝ) := inferInstanceAs (TopologicalSpace (Quot _))

/-- **The topology of the pillowcase.** -/
theorem pillow_topology : Continuous (Pillowcase.mk (R := ℝ)) ∧ IsOpenMap (Pillowcase.mk (R := ℝ)) ∧
    T2Space (Pillowcase ℝ) ∧ IsClosed {z : Pillowcase ℝ | z.IsCorner} := by
  have cm : Continuous (Pillowcase.mk (R := ℝ)) := continuous_quot_mk
  have cQ : ∀ {s : Set (Pillowcase ℝ)}, IsOpen (Pillowcase.mk ⁻¹' s) → IsOpen s := fun h => h
  have cl : IsClosed (range ((↑) : ℤ → ℝ)) := Int.isClosedEmbedding_coe_real.isClosed_range
  have om : IsOpenMap (Pillowcase.mk (R := ℝ)) := by
    intro U hU
    refine cQ ?_
    have : Pillowcase.mk ⁻¹' (Pillowcase.mk '' U) = ⋃ p : ℤ × ℤ,
        ((fun x : ℝ × ℝ => (x.1 + 2 * (p.1 : ℝ), x.2 + 2 * (p.2 : ℝ))) ⁻¹' U ∪
          (fun x : ℝ × ℝ => (-x.1 + 2 * (p.1 : ℝ), -x.2 + 2 * (p.2 : ℝ))) ⁻¹' U) := by
      ext x
      rw [mem_iUnion]
      constructor
      · rintro ⟨u, hu, e⟩
        obtain ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := (Pillowcase.mk_eq_iff.1 e).symm
        · exact ⟨(m, n), .inl (by rw [mem_preimage, ← h1, ← h2]; exact hu)⟩
        · exact ⟨(m, n), .inr (by rw [mem_preimage, ← h1, ← h2]; exact hu)⟩
      · rintro ⟨⟨m, n⟩, h | h⟩
        · exact ⟨_, h, Pillowcase.mk_eq_iff.2 (PillowRel.symm ⟨m, n, .inl ⟨rfl, rfl⟩⟩)⟩
        · exact ⟨_, h, Pillowcase.mk_eq_iff.2 (PillowRel.symm ⟨m, n, .inr ⟨rfl, rfl⟩⟩)⟩
    rw [this]
    refine isOpen_iUnion fun p => (hU.preimage ?_).union (hU.preimage ?_)
    · exact (continuous_fst.add continuous_const).prodMk (continuous_snd.add continuous_const)
    · exact (continuous_fst.neg.add continuous_const).prodMk (continuous_snd.neg.add continuous_const)
  refine ⟨cm, om, ⟨fun z z' hz => ?_⟩, isOpen_compl_iff.1 (cQ ?_)⟩
  · obtain ⟨x, rfl⟩ := Quot.exists_rep z
    obtain ⟨y, rfl⟩ := Quot.exists_rep z'
    -- The relation is closed.
    have hR : {p : (ℝ × ℝ) × ℝ × ℝ | PillowRel p.1 p.2} =
        ((fun p : (ℝ × ℝ) × ℝ × ℝ => (p.2.1 - p.1.1) / 2) ⁻¹' range ((↑) : ℤ → ℝ) ∩
          (fun p : (ℝ × ℝ) × ℝ × ℝ => (p.2.2 - p.1.2) / 2) ⁻¹' range ((↑) : ℤ → ℝ)) ∪
        ((fun p : (ℝ × ℝ) × ℝ × ℝ => (p.2.1 + p.1.1) / 2) ⁻¹' range ((↑) : ℤ → ℝ) ∩
          (fun p : (ℝ × ℝ) × ℝ × ℝ => (p.2.2 + p.1.2) / 2) ⁻¹' range ((↑) : ℤ → ℝ)) := by
      ext p
      constructor
      · rintro ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
        · exact .inl ⟨⟨m, by dsimp only; rw [h1]; ring⟩, n, by dsimp only; rw [h2]; ring⟩
        · exact .inr ⟨⟨m, by dsimp only; rw [h1]; ring⟩, n, by dsimp only; rw [h2]; ring⟩
      · rintro (⟨⟨m, h1⟩, n, h2⟩ | ⟨⟨m, h1⟩, n, h2⟩)
        · exact ⟨m, n, .inl ⟨by rw [h1]; ring, by rw [h2]; ring⟩⟩
        · exact ⟨m, n, .inr ⟨by rw [h1]; ring, by rw [h2]; ring⟩⟩
    have cR : IsClosed {p : (ℝ × ℝ) × ℝ × ℝ | PillowRel p.1 p.2} := by
      rw [hR]
      have a1 : Continuous fun p : (ℝ × ℝ) × ℝ × ℝ => p.1.1 := continuous_fst.comp continuous_fst
      have a2 : Continuous fun p : (ℝ × ℝ) × ℝ × ℝ => p.1.2 := continuous_snd.comp continuous_fst
      have b1 : Continuous fun p : (ℝ × ℝ) × ℝ × ℝ => p.2.1 := continuous_fst.comp continuous_snd
      have b2 : Continuous fun p : (ℝ × ℝ) × ℝ × ℝ => p.2.2 := continuous_snd.comp continuous_snd
      exact ((cl.preimage ((b1.sub a1).div_const 2)).inter (cl.preimage ((b2.sub a2).div_const 2))).union
        ((cl.preimage ((b1.add a1).div_const 2)).inter (cl.preimage ((b2.add a2).div_const 2)))
    have hxy : (x, y) ∈ {p : (ℝ × ℝ) × ℝ × ℝ | PillowRel p.1 p.2}ᶜ := fun h => hz (Pillowcase.mk_eq_iff.2 h)
    obtain ⟨U, V, hU, hV, xU, yV, hUV⟩ := isOpen_prod_iff.1 cR.isOpen_compl x y hxy
    refine ⟨_, _, om U hU, om V hV, ⟨x, xU, rfl⟩, ⟨y, yV, rfl⟩, disjoint_left.2 ?_⟩
    rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, e⟩
    exact hUV (show (u, v) ∈ U ×ˢ V from ⟨hu, hv⟩) (show PillowRel u v from Pillowcase.mk_eq_iff.1 e.symm)
  · have : Pillowcase.mk ⁻¹' {z : Pillowcase ℝ | z.IsCorner}ᶜ =
        (Prod.fst ⁻¹' range ((↑) : ℤ → ℝ) ∩ Prod.snd ⁻¹' range ((↑) : ℤ → ℝ))ᶜ := by
      ext x
      refine not_congr (Pillowcase.isCorner_mk.trans ⟨?_, ?_⟩)
      · rintro ⟨m, n, rfl⟩; exact ⟨⟨m, rfl⟩, n, rfl⟩
      · rintro ⟨⟨m, h1⟩, n, h2⟩; exact ⟨m, n, Prod.ext h1.symm h2.symm⟩
    rw [this]
    exact ((cl.preimage continuous_fst).inter (cl.preimage continuous_snd)).isOpen_compl

end QOU.Core
