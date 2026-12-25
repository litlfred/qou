import Mathlib.Algebra.Group.Torsion
import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.GroupTheory.Commensurable
import MathlibExt.IntegralEnd

/-!
# Stabilizers of commensurable lattices

Let a group `G` act by automorphisms on an abelian group `V`, and let `A ≤ V` be finitely
generated. If `n A ≤ B ≤ A` with `n ≠ 0`, only finitely many subgroups lie between `n A` and `A`, so
the stabilizer of `A` has a subgroup of finite index that stabilizes `B`
(`LatticeStabilizer.relIndex_stabilizer_ne_zero`). If `V` is torsion-free the two stabilizers are
commensurable (`LatticeStabilizer.commensurable_stabilizer`).

For commutative rings `R` and `S` with images in a ring `K` such that `n S ⊆ R ⊆ S`, with `S` finite
over `ℤ`, it follows that `GL_κ(R)` and `GL_κ(S)` are commensurable in `GL_κ(K)`
(`IntegralEnd.commensurable_units`).
-/

open scoped Pointwise

namespace LatticeStabilizer

variable {G V : Type*} [Group G] [AddCommGroup V] [DistribMulAction G V]

/-- Finitely many subgroups lie between `n A` and `A`. -/
theorem finite_between {A : AddSubgroup V} (hA : A.FG) {n : ℕ} (hn : n ≠ 0) :
    {B : AddSubgroup V | (∀ a ∈ A, n • a ∈ B) ∧ B ≤ A}.Finite := by
  have hfg : AddGroup.FG A := (AddGroup.fg_iff_addSubgroup_fg A).2 hA
  let q : A →+ A ⧸ (nsmulAddMonoidHom (α := A) n).range := QuotientAddGroup.mk' _
  have hfin : Finite (A ⧸ (nsmulAddMonoidHom (α := A) n).range) := by
    have : AddGroup.FG (A ⧸ (nsmulAddMonoidHom (α := A) n).range) := inferInstance
    refine AddCommGroup.finite_of_fg_torsion _ fun x => ?_
    obtain ⟨a, rfl⟩ := QuotientAddGroup.mk'_surjective _ x
    refine isOfFinAddOrder_iff_nsmul_eq_zero.2 ⟨n, Nat.pos_of_ne_zero hn, ?_⟩
    rw [← map_nsmul]
    exact (QuotientAddGroup.eq_zero_iff _).2 ⟨a, rfl⟩
  have hsub : Finite (AddSubgroup (A ⧸ (nsmulAddMonoidHom (α := A) n).range)) :=
    Finite.of_injective _ SetLike.coe_injective
  refine (Set.finite_range fun C : AddSubgroup (A ⧸ (nsmulAddMonoidHom (α := A) n).range) =>
    (C.comap q).map A.subtype).subset fun B hB => ⟨(B.comap A.subtype).map q, ?_⟩
  change (((B.comap A.subtype).map q).comap q).map A.subtype = B
  have hker : q.ker ≤ B.comap A.subtype := by
    rintro x hx
    obtain ⟨a, rfl⟩ := (QuotientAddGroup.eq_zero_iff _).1 hx
    exact hB.1 a a.2
  rw [AddSubgroup.comap_map_eq, sup_eq_left.2 hker, AddSubgroup.map_comap_eq, AddSubgroup.range_subtype,
    inf_eq_right.2 hB.2]

/-- The stabilizer of `B` has finite index in that of `A`, if `n A ≤ B ≤ A`. -/
theorem relIndex_stabilizer_ne_zero {A B : AddSubgroup V} (hA : A.FG) {n : ℕ} (hn : n ≠ 0)
    (h₁ : ∀ a ∈ A, n • a ∈ B) (h₂ : B ≤ A) :
    (MulAction.stabilizer G B).relIndex (MulAction.stabilizer G A) ≠ 0 := by
  let H := MulAction.stabilizer G A
  have hfin : (MulAction.orbit H B).Finite := by
    refine (finite_between hA hn).subset ?_
    rintro _ ⟨g, rfl⟩
    have hg : (g : G) • A = A := g.2
    refine ⟨fun a ha => ?_, ?_⟩
    · rw [← hg] at ha
      obtain ⟨b, hb, rfl⟩ := AddSubgroup.mem_smul_pointwise_iff_exists _ _ _ |>.1 ha
      rw [show n • (g : G) • b = (g : G) • n • b from smul_comm _ _ _]
      exact AddSubgroup.smul_mem_pointwise_smul _ _ _ (h₁ b hb)
    · change (g : G) • B ≤ A
      rw [← hg]
      exact AddSubgroup.pointwise_smul_le_pointwise_smul_iff.2 h₂
  have key : (MulAction.stabilizer G B).subgroupOf H = MulAction.stabilizer H B := rfl
  rw [Subgroup.relIndex, key, MulAction.index_stabilizer]
  exact (Set.ncard_pos hfin).2 (MulAction.nonempty_orbit _) |>.ne'

/-- **The stabilizers of commensurable lattices are commensurable.** -/
theorem commensurable_stabilizer [IsAddTorsionFree V] {A B : AddSubgroup V} (hA : A.FG)
    (hB : B.FG) {n : ℕ} (hn : n ≠ 0) (h₁ : ∀ a ∈ A, n • a ∈ B) (h₂ : B ≤ A) :
    (MulAction.stabilizer G B).Commensurable (MulAction.stabilizer G A) := by
  let C : AddSubgroup V := A.map (nsmulAddMonoidHom n)
  have hC : MulAction.stabilizer G C = MulAction.stabilizer G A := by
    ext g
    rw [MulAction.mem_stabilizer_iff, MulAction.mem_stabilizer_iff]
    have : g • C = (g • A).map (nsmulAddMonoidHom n) := by
      ext x
      constructor
      · rintro ⟨_, ⟨a, ha, rfl⟩, rfl⟩
        exact ⟨g • a, AddSubgroup.smul_mem_pointwise_smul _ _ _ ha, smul_comm _ _ _⟩
      · rintro ⟨_, ⟨a, ha, rfl⟩, rfl⟩
        exact ⟨n • a, ⟨a, ha, rfl⟩, smul_comm _ _ _⟩
    rw [this]
    exact (AddSubgroup.map_injective (fun a b h => ((AddCommute.all a b).nsmul_right_inj hn).mp h)).eq_iff
  refine ⟨relIndex_stabilizer_ne_zero hA hn h₁ h₂, hC ▸ relIndex_stabilizer_ne_zero hB hn ?_ ?_⟩
  · exact fun b hb => ⟨b, h₂ hb, rfl⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact h₁ a ha

end LatticeStabilizer

namespace IntegralEnd

variable (R K κ : Type*) [CommRing R] [CommRing K] [Algebra R K]

/-- The vectors of `K ^ κ` with coordinates in the image of `R`. -/
def lattice : AddSubgroup (κ → K) := (incl R K κ).toAddMonoidHom.range

variable {R K κ}

/-- The units of the maps that preserve `R ^ κ` are the stabilizer of that lattice. -/
theorem units_integral_eq :
    (integral R K κ).units = MulAction.stabilizer ((κ → K) →ₗ[K] κ → K)ˣ (lattice R K κ) := by
  have hle (g : ((κ → K) →ₗ[K] κ → K)ˣ) :
      (g : (κ → K) →ₗ[K] κ → K) ∈ integral R K κ ↔ g • lattice R K κ ≤ lattice R K κ := by
    constructor
    · rintro h _ ⟨_, ⟨v, rfl⟩, rfl⟩
      obtain ⟨w, hw⟩ := h v
      exact ⟨w, hw.symm⟩
    · intro h v
      obtain ⟨w, hw⟩ := h (AddSubgroup.smul_mem_pointwise_smul _ g _ ⟨v, rfl⟩)
      exact ⟨w, hw.symm⟩
  ext g
  rw [Submonoid.mem_units_iff, hle, hle, MulAction.mem_stabilizer_iff]
  refine ⟨fun h => le_antisymm h.1 ?_, fun h => ⟨h.le, ?_⟩⟩
  · exact AddSubgroup.le_pointwise_smul_iff.2 h.2
  · exact (inv_smul_eq_iff.2 h.symm).le

variable {S : Type*} [CommRing S] [Algebra S K] [Finite κ]

theorem lattice_fg [Module.Finite ℤ R] : (lattice R K κ).FG := by
  have : AddGroup.FG (κ → R) := Module.Finite.iff_addGroup_fg.1 inferInstance
  exact (AddGroup.fg_iff_addSubgroup_fg _).1 (AddGroup.fg_range _)

/-- **`GL_κ(R)` and `GL_κ(S)` are commensurable** in `GL_κ(K)` if `n S ⊆ R ⊆ S` in `K`. -/
theorem commensurable_units [IsAddTorsionFree K] [Module.Finite ℤ R] [Module.Finite ℤ S]
    (h : ∀ r : R, ∃ s : S, algebraMap R K r = algebraMap S K s) {n : ℕ} (hn : n ≠ 0)
    (h' : ∀ s : S, ∃ r : R, n • algebraMap S K s = algebraMap R K r) :
    (integral R K κ).units.Commensurable (integral S K κ).units := by
  rw [units_integral_eq, units_integral_eq]
  refine LatticeStabilizer.commensurable_stabilizer lattice_fg lattice_fg hn ?_ ?_
  · rintro _ ⟨v, rfl⟩
    choose r hr using h'
    exact ⟨fun i => r (v i), funext fun i => (hr (v i)).symm⟩
  · rintro _ ⟨v, rfl⟩
    choose s hs using h
    exact ⟨fun i => s (v i), funext fun i => (hs (v i)).symm⟩

end IntegralEnd
