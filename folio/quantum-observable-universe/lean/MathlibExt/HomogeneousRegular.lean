import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Separation.Regular

/-!
# Homogeneous spaces are regular

Let a topological group `G` act continuously on a space `Y`, and let all orbit maps `g ↦ g y` be
open. Then `Y` is a regular space (`regularSpace_of_isOpenMap_smul`). In particular `G/Λ` is regular
for every subgroup `Λ`, closed or not (`regularSpace_quotient`).
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRegular

open Set
open scoped Topology Pointwise

variable {G Y : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

theorem regularSpace_of_isOpenMap_smul [TopologicalSpace Y] [MulAction G Y] [ContinuousSMul G Y]
    (ho : ∀ y : Y, IsOpenMap fun g : G => g • y) : RegularSpace Y := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun y V hV => ?_
  have hc : ContinuousAt (fun z : G × G => (z.1⁻¹ * z.2) • y) (1, 1) := by fun_prop
  have hV' : V ∈ 𝓝 ((((1 : G), (1 : G)).1⁻¹ * ((1 : G), (1 : G)).2) • y) := by simpa using hV
  obtain ⟨U, hU, U', hU', hUU⟩ := mem_nhds_prod_iff.mp (hc hV')
  let W := U ∩ U'
  have hW : W ∈ 𝓝 (1 : G) := Filter.inter_mem hU hU'
  have hnhds (z : Y) : (· • z) '' W ∈ 𝓝 z := by
    simpa using (ho z).image_mem_nhds hW
  refine ⟨closure ((· • y) '' W), Filter.mem_of_superset (hnhds y) subset_closure, isClosed_closure,
    fun z hz => ?_⟩
  obtain ⟨_, ⟨g, hg, rfl⟩, h, hh, hgh⟩ := mem_closure_iff_nhds.mp hz _ (hnhds z)
  have h₁ : z = (g⁻¹ * h) • y := by
    rw [mul_smul]
    exact eq_inv_smul_iff.mpr hgh.symm
  rw [h₁]
  exact hUU (mk_mem_prod hg.1 hh.2)

theorem isOpenMap_smul_quotient (Λ : Subgroup G) (y : G ⧸ Λ) : IsOpenMap fun g : G => g • y := by
  obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective y
  exact QuotientGroup.isOpenMap_coe.comp (isOpenMap_mul_right x)

instance regularSpace_quotient (Λ : Subgroup G) : RegularSpace (G ⧸ Λ) :=
  regularSpace_of_isOpenMap_smul (isOpenMap_smul_quotient Λ)

end MathlibExt.HomogeneousRegular
