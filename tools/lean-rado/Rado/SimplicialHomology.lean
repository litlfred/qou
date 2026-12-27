import Rado.Triangulation
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.Field.ZMod

/-!
# `MathlibExt.Rado.SimplicialHomology` — mod-2 simplicial homology of a triangulation

Bean `qou-ch2g` (split from `qou-0nr6`).

The simplicial chain complex of a finite triangulation over `𝔽₂ = ZMod 2`:
`C₂ = 𝔽₂^F → C₁ = 𝔽₂^E → C₀ = 𝔽₂^V`, with the boundary of a triangle the sum of its three edges
and the boundary of an edge the sum of its two ends. Mod 2 no orientation is needed.

Main results:
* `boundary₁_comp_boundary₂`: `∂₁ ∘ ∂₂ = 0`;
* `eulerChar_eq_betti`: `#V − #E + #F = b₀ − b₁ + b₂`, the Euler characteristic of the
  triangulation is the alternating sum of its mod-2 Betti numbers.

This is the algebraic half of the statement of `qou-ch2g`. The topological half (these Betti
numbers are those of the space, so they do not depend on the triangulation) needs the
comparison of simplicial and singular homology and is not proved here.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

namespace FiniteTriangulation

open Finset

variable {X : Type*} [TopologicalSpace X] (T : FiniteTriangulation X)

/-- Mod-2 `k`-chains. -/
abbrev C₀ := T.V → ZMod 2
/-- Mod-2 1-chains. -/
abbrev C₁ := T.edges → ZMod 2
/-- Mod-2 2-chains. -/
abbrev C₂ := T.faces → ZMod 2

/-- The boundary of a 2-chain: the coefficient of an edge is the sum over the triangles
containing it. -/
noncomputable def boundary₂ : T.C₂ →ₗ[ZMod 2] T.C₁ where
  toFun f e := ∑ t : T.faces, if (e : Finset T.V) ⊆ t then f t else 0
  map_add' f g := by
    ext e; simp only [Pi.add_apply, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun t _ => by split_ifs <;> simp
  map_smul' a f := by
    ext e; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun t _ => by split_ifs <;> simp

/-- The boundary of a 1-chain: the coefficient of a vertex is the sum over the edges at it. -/
noncomputable def boundary₁ : T.C₁ →ₗ[ZMod 2] T.C₀ where
  toFun g v := ∑ e : T.edges, if v ∈ (e : Finset T.V) then g e else 0
  map_add' f g := by
    ext v; simp only [Pi.add_apply, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun t _ => by split_ifs <;> simp
  map_smul' a f := by
    ext v; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun t _ => by split_ifs <;> simp

/-- A three-element set has exactly two two-element subsets through each of its points. -/
theorem card_pairs_through {α : Type*} [DecidableEq α] {t : Finset α} (ht : t.card = 3) {v : α}
    (hv : v ∈ t) : ((t.powersetCard 2).filter (v ∈ ·)).card = 2 := by
  set s := t.erase v
  have hvs : v ∉ s := Finset.notMem_erase v t
  have hts : t = insert v s := (Finset.insert_erase hv).symm
  have hs : s.card = 2 := by rw [Finset.card_erase_of_mem hv, ht]
  rw [hts, Finset.powersetCard_succ_insert hvs 1, Finset.filter_union]
  have h1 : (s.powersetCard 2).filter (v ∈ ·) = ∅ := by
    refine Finset.filter_eq_empty_iff.2 fun e he hve => hvs ?_
    exact (Finset.mem_powersetCard.1 he).1 hve
  have h2 : ((s.powersetCard 1).image (insert v)).filter (v ∈ ·) =
      (s.powersetCard 1).image (insert v) :=
    Finset.filter_true_of_mem fun e he => by
      obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 he; exact Finset.mem_insert_self v a
  rw [h1, h2, Finset.empty_union, Finset.card_image_of_injOn, Finset.card_powersetCard, hs]
  · rfl
  intro a ha b hb hab
  have ha' : v ∉ a := fun h => hvs ((Finset.mem_powersetCard.1 ha).1 h)
  have hb' : v ∉ b := fun h => hvs ((Finset.mem_powersetCard.1 hb).1 h)
  simpa [ha', hb'] using congrArg (Finset.erase · v) hab

/-- A two-element subset of a triangle is an edge. -/
theorem mem_edges_of_subset {t : Finset T.V} (ht : t ∈ T.faces) {e : Finset T.V} (he : e ⊆ t)
    (hc : e.card = 2) : e ∈ T.edges :=
  Finset.mem_biUnion.2 ⟨t, ht, Finset.mem_powersetCard.2 ⟨he, hc⟩⟩

/-- `∂₁ ∘ ∂₂ = 0`: each vertex of a triangle lies on two of its edges. -/
theorem boundary₁_comp_boundary₂ : T.boundary₁ ∘ₗ T.boundary₂ = 0 := by
  refine LinearMap.ext fun f => funext fun v => ?_
  simp only [LinearMap.comp_apply, boundary₁, boundary₂, LinearMap.coe_mk, AddHom.coe_mk,
    LinearMap.zero_apply, Pi.zero_apply]
  rw [Finset.sum_coe_sort T.edges (fun e => if v ∈ e then
      ∑ t : T.faces, (if e ⊆ (t : Finset T.V) then f t else 0) else 0)]
  have h : ∀ e ∈ T.edges, (if v ∈ e then
      ∑ t : T.faces, (if e ⊆ (t : Finset T.V) then f t else 0) else 0) =
      ∑ t : T.faces, (if v ∈ e ∧ e ⊆ (t : Finset T.V) then f t else 0) := fun e _ => by
    split_ifs with hv
    · exact Finset.sum_congr rfl fun t _ => by simp [hv]
    · simp [hv]
  rw [Finset.sum_congr rfl h, Finset.sum_comm]
  refine Finset.sum_eq_zero fun t _ => ?_
  rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
  have hfil : T.edges.filter (fun e => v ∈ e ∧ e ⊆ (t : Finset T.V)) =
      ((t : Finset T.V).powersetCard 2).filter (v ∈ ·) := by
    ext e
    simp only [Finset.mem_filter, Finset.mem_powersetCard]
    constructor
    · rintro ⟨he, hv, hs⟩; exact ⟨⟨hs, T.edge_card e he⟩, hv⟩
    · rintro ⟨⟨hs, hc⟩, hv⟩; exact ⟨T.mem_edges_of_subset t.2 hs hc, hv, hs⟩
  rw [hfil]
  by_cases hv : v ∈ (t : Finset T.V)
  · rw [card_pairs_through (T.card_face t t.2) hv]
    have h2 : ((2 : ℕ) : ZMod 2) = 0 := rfl
    rw [h2, zero_mul]
  · rw [Finset.filter_false_of_mem fun e he hve =>
      hv ((Finset.mem_powersetCard.1 he).1 hve)]
    simp

/-- The image of `∂₂` lies in the kernel of `∂₁`. -/
theorem range_boundary₂_le : LinearMap.range T.boundary₂ ≤ LinearMap.ker T.boundary₁ := by
  rintro _ ⟨f, rfl⟩
  exact LinearMap.congr_fun T.boundary₁_comp_boundary₂ f

/-- `H₀` with `𝔽₂` coefficients: vertices modulo boundaries of edges. -/
noncomputable abbrev H₀ := T.C₀ ⧸ LinearMap.range T.boundary₁

/-- `H₁` with `𝔽₂` coefficients: cycles modulo boundaries. -/
noncomputable abbrev H₁ := LinearMap.ker T.boundary₁ ⧸
  (LinearMap.range T.boundary₂).comap (LinearMap.ker T.boundary₁).subtype

/-- `H₂` with `𝔽₂` coefficients: 2-cycles. -/
noncomputable abbrev H₂ := LinearMap.ker T.boundary₂

/-- The mod-2 Betti numbers. -/
noncomputable def betti₀ : ℕ := Module.finrank (ZMod 2) T.H₀
/-- The first mod-2 Betti number. -/
noncomputable def betti₁ : ℕ := Module.finrank (ZMod 2) T.H₁
/-- The second mod-2 Betti number. -/
noncomputable def betti₂ : ℕ := Module.finrank (ZMod 2) T.H₂

/-- The Euler characteristic `#V − #E + #F` is the alternating sum of the mod-2 Betti numbers. -/
theorem eulerChar_eq_betti : T.eulerChar = T.betti₀ - T.betti₁ + T.betti₂ := by
  have c0 : Module.finrank (ZMod 2) T.C₀ = Fintype.card T.V := Module.finrank_fintype_fun_eq_card _
  have c1 : Module.finrank (ZMod 2) T.C₁ = T.edges.card := by
    rw [Module.finrank_fintype_fun_eq_card, Fintype.card_coe]
  have c2 : Module.finrank (ZMod 2) T.C₂ = T.faces.card := by
    rw [Module.finrank_fintype_fun_eq_card, Fintype.card_coe]
  have e0 := Submodule.finrank_quotient_add_finrank (LinearMap.range T.boundary₁)
  have e1 := LinearMap.finrank_range_add_finrank_ker T.boundary₁
  have e2 := Submodule.finrank_quotient_add_finrank
    ((LinearMap.range T.boundary₂).comap (LinearMap.ker T.boundary₁).subtype)
  have e3 := LinearMap.finrank_range_add_finrank_ker T.boundary₂
  have hc : Module.finrank (ZMod 2)
      ((LinearMap.range T.boundary₂).comap (LinearMap.ker T.boundary₁).subtype) =
      Module.finrank (ZMod 2) (LinearMap.range T.boundary₂) :=
    (Submodule.comapSubtypeEquivOfLe T.range_boundary₂_le).finrank_eq
  simp only [eulerChar, betti₀, betti₁, betti₂, H₀, H₁, H₂]
  rw [hc] at e2
  rw [c0] at e0; rw [c1] at e1; rw [c2] at e3
  omega

end FiniteTriangulation

end MathlibExt.Rado
