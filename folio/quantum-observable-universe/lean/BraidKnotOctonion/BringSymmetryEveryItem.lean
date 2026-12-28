import QOU.BringsSurface.BringSymmetryPresentation
import BraidKnotOctonion.BringSymmetryModels
import MathlibExt.BlockSchurLemmas

/-!
# The full symmetry group of Bring's surface: every item

The presentation, the fourteen classes with their sizes, the fourteen representations with their characters,
and the proof that these are all the irreducible representations, over every field in which `240 ≠ 0`.
-/

namespace QOU.BringsSurface.SymmetryGroup

open MathlibExt.CharacterInversion

universe u v

theorem closure_rst : Subgroup.closure ({r, s, t} : Set G) = ⊤ := by
  refine (Subgroup.eq_top_iff' _).2 fun g => ?_
  obtain ⟨x, rfl⟩ := presentedEquiv.surjective g
  have hx : x ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := rels))) := by
    rw [PresentedGroup.closure_range_of]; trivial
  have h : ∀ a : Gen, presentedEquiv (PresentedGroup.of a) ∈ Subgroup.closure ({r, s, t} : Set G) := by
    intro a
    rw [presentedEquiv_of]
    refine Subgroup.subset_closure ?_
    cases a
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)
  refine Subgroup.closure_induction (p := fun y _ => presentedEquiv y ∈ Subgroup.closure ({r, s, t} : Set G)) ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨a, rfl⟩; exact h a
  · change presentedEquiv 1 ∈ _; rw [map_one]; exact Subgroup.one_mem _
  · intro a b _ _ ha hb; change presentedEquiv (a * b) ∈ _; rw [map_mul]; exact Subgroup.mul_mem _ ha hb
  · intro a _ ha; change presentedEquiv a⁻¹ ∈ _; rw [map_inv]; exact Subgroup.inv_mem _ ha

theorem deg_pos : ∀ i : Fin 14, 0 < deg i := by decide

theorem deg_eq : ∀ i : Fin 14, deg i = (![1, 1, 1, 1, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6] : Fin 14 → ℕ) i := by decide

/-- **Every item of the page.** -/
theorem bring_symmetry_every_item :
    -- the presentation, and three explicit elements of `S₅ × C₂` that satisfy it and generate the group
    ((r ^ 5 = 1 ∧ s ^ 2 = 1 ∧ t ^ 2 = 1 ∧ (r * t) ^ 2 = 1 ∧ (s * t) ^ 2 = 1 ∧ (r * s) ^ 4 = 1 ∧
        (s * r ^ 3 * s * r ^ 2) ^ 2 = 1) ∧
      Subgroup.closure ({r.1, s.1} : Set (Equiv.Perm (Fin 5))) = ⊤ ∧ Subgroup.closure ({r, s, t} : Set G) = ⊤ ∧
      (∃ e : P ≃* G, e (PresentedGroup.of Gen.r) = r ∧ e (PresentedGroup.of Gen.s) = s ∧ e (PresentedGroup.of Gen.t) = t) ∧
      Nat.card P = 240) ∧
    -- fourteen conjugacy classes and their sizes
    ((∀ g : G, ∃! j, IsConj g (classRep j)) ∧ classRep 0 = 1 ∧
      ∀ j, (Nat.card {g : G // IsConj g (classRep j)} : ℤ) = classSize j) ∧
    -- the degrees and the row orthogonality of the table
    ((∀ i, deg i = (![1, 1, 1, 1, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6] : Fin 14 → ℕ) i) ∧ ∑ i, deg i ^ 2 = 240 ∧
      ∀ i j, ∑ l, classSize l * chi i l * chi j l = if i = j then 240 else 0) ∧
    -- over every commutative ring: fourteen representations, the twists by the two signs of four base representations of `S₅`,
    -- which are the trivial one, the vectors of sum `0` on five points, the vectors of sum `0` on six points for a transitive
    -- action, and the exterior square of the second
    (∀ (k : Type u) [CommRing k],
      (∀ i g, rep k i g = (((Equiv.Perm.sign g.1 : ℤ) ^ rsign i * csign g.2 ^ rtwo i : ℤ) : k) • base k (rbase i) g.1) ∧
      ((∀ g, base k 0 g = 1) ∧
        (∀ g (v : Fin 4 → k) x, zsum (n := 4) (base k 1 g v) (g x) = zsum v x) ∧
        ((∀ x, ∃ g, six g 0 = x) ∧ ∀ g (v : Fin 5 → k) x, zsum (n := 5) (base k 2 g v) (six g x) = zsum v x) ∧
        (∀ g (v w : Fin 4 → k), base k 3 g (wedge v w) = wedge (base k 1 g v) (base k 1 g w)) ∧
        ∀ (n : ℕ) (v : Fin (n + 1) → k), ∑ x, v x = 0 → ∃! w : Fin n → k, zsum w = v) ∧
      -- the characters are the rows of the table
      (∀ i j, LinearMap.trace k (Fin (deg i) → k) (rep k i (classRep j)) = (chi i j : k)) ∧
      -- if `240` is a unit, the group algebra is the product of the fourteen matrix algebras, there are no maps
      -- between different representations, and every representation is a sum of copies of the fourteen
      (IsUnit (240 : k) → Function.Bijective (toBlocks (rep k)) ∧
        (∀ i j, i ≠ j → ∀ T : (Fin (deg i) → k) →ₗ[k] (Fin (deg j) → k), Equivariant (rep k i) (rep k j) T → T = 0) ∧
        (∀ i, ∀ T : Blk k (deg i), Equivariant (rep k i) (rep k i) T → ∃ c : k, T = c • 1) ∧
        ∀ (M : Type v) [AddCommGroup M] [Module k M] (σ : G →* Module.End k M),
          ∃ (N : Fin 14 → Submodule k M) (e : M ≃ₗ[k] ∀ i, Fin (deg i) → N i),
            (∀ g m i a, e (σ g m) i a = ∑ b, (rep k i g (Pi.single b 1) a) • e m i b) ∧
            -- over a field the dimension is a sum of the degrees
            (IsField k → Module.Finite k M → Module.finrank k M = ∑ i, deg i * Module.finrank k (N i))) ∧
      -- over a field in which `240 ≠ 0` the fourteen are irreducible, and they are all the irreducible ones
      (IsField k → (240 : k) ≠ 0 → (∀ i, Irred (rep k i)) ∧
        ∀ (M : Type v) [AddCommGroup M] [Module k M] (σ : G →* Module.End k M), Irred σ →
          ∃! i, ∃ T : (Fin (deg i) → k) ≃ₗ[k] M, Equivariant (rep k i) σ T.toLinearMap)) := by
  refine ⟨⟨relations_hold, perm_closure_r_s, closure_rst,
      ⟨presentedEquiv, presentedEquiv_of _, presentedEquiv_of _, presentedEquiv_of _⟩, ?_⟩,
    ⟨isConj_classRep, classRep_zero, card_class⟩, ⟨deg_eq, by decide, char_table_row_orthogonality⟩,
    fun k _ => ⟨fun _ _ => rfl, ⟨base_zero, base_one, ⟨six_transitive, base_two⟩, base_three, fun _ => zsum_unique⟩,
      trace_rep k, fun hu => ?_, fun hk h0 => ?_⟩⟩
  · rw [Nat.card_congr presentedEquiv.toEquiv, Nat.card_eq_fintype_card, card_G]
  · have hb := blocks_bijective k hu
    refine ⟨hb, fun i j hij T hT => hom_eq_zero _ hb.2 hij hT, fun i T hT => hom_eq_smul _ hb.2 (deg_pos i) hT, fun M _ _ σ => ?_⟩
    obtain ⟨N, e, he⟩ := exists_decomposition (rep k) hb deg_pos σ
    exact ⟨N, e, he, fun hk hf => finrank_eq hk e⟩
  · obtain ⟨u, hu⟩ := hk.mul_inv_cancel h0
    have hb := blocks_bijective k (isUnit_iff_exists_inv.2 ⟨u, hu⟩)
    exact ⟨fun i => irred_rho _ hk hb.2 i (deg_pos i), fun M _ _ σ hσ => irred_classification _ hk hb deg_pos σ hσ⟩

end QOU.BringsSurface.SymmetryGroup
