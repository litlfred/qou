/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.CompactConnected
import MathlibExt.CuspChains.Simplices
import MathlibExt.CycleClass

/-!
# The top homology of cusp tuples has rank at most one

Let `M` be a manifold of dimension `m + 1`, the quotient of `Y` by `Γ`, with horoballs that cover the
complement of a connected compact set (`MathlibExt.CuspChains.Cusps.Quot`), and let `R` be any
commutative ring. Two cycles `z`, `z'` of tuples of `m + 2` cusps modulo `Γ` are proportional:
`a z - b z'` is a boundary, up to the square of `(m + 2)!`, where `a` and `b` are the local degrees
of `z'` and `z` at a point (`exists_proportional`). If `a = 0`, then `z'` itself is a boundary, up to
the same factor.

**Why.** The cycles lift to chains of tuples of points with boundary in the horoballs
(`Cusps.exists_alt_lift_rel`), and these give classes of `M` relative to the complement of `K`. Such a
class is determined by its image in the local homology at a point (`restrict_injective`), which is `R`.

Archimedean step: T3 Cusps.Quot.exists_proportional
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Set CategoryTheory Module MathlibExt.OrbitChains MathlibExt.Smearing MathlibExt.CycleClass
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.MayerVietorisChains
  MathlibExt.SingularNaturality

/-- **Cycles of cusp tuples in the top degree are proportional.** -/
theorem Cusps.Quot.exists_proportional {R : Type} [CommRing R] {Γ S Y M : Type} [Group Γ]
    [MulAction Γ S] [MulAction Γ Y] [TopologicalSpace Y] [TopologicalSpace M] [T2Space M]
    {H : Cusps Γ S Y} {st : Straight Γ Y} {p : C(Y, M)} {K : Set M} {U : S → Set Y}
    (Q : H.Quot st p K U) {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] {m : ℕ} (hE : finrank ℝ E = m + 1)
    (hloc : ∀ x : M, ∃ W : Set M, IsOpen W ∧ x ∈ W ∧ Nonempty (W ≃ₜ E)) (hK : IsCompact K)
    (hc : IsPreconnected K) (hne : K.Nonempty) {z z' : C R S (m + 2)}
    (hz : d R S (m + 1) z ∈ rel R Γ S (m + 1)) (hz' : d R S (m + 1) z' ∈ rel R Γ S (m + 1)) :
    ∃ a b : R, ((m + 2).factorial ^ 2) • (a • z - b • z') ∈ bd R Γ S (m + 2) ∧
      (a = 0 → ((m + 2).factorial ^ 2) • z' ∈ bd R Γ S (m + 2)) := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨W, hW, hxW, ⟨h⟩⟩ := hloc x
  obtain ⟨e⟩ := manifold_local_top R hW hxW h (n := m) (by simp [hE])
  let P := onSetCpx R (inS Kᶜ)
  have key : ∀ y : C R Y (m + 2), d R Y (m + 1) y ∈ trans R Y Γ (m + 1) ⊔ H.on R (m + 1) →
      str R st p (m + 1) y ∈ relCyc P m := fun y hy => by
    show SingularSubdivision.sbd m _ ∈ P.N m
    rw [sbd_str]; exact Q.str_mem hy
  let Z : Submodule R (C R Y (m + 2)) :=
    (trans R Y Γ (m + 1) ⊔ H.on R (m + 1)).comap (d R Y (m + 1))
  let φ : Z →ₗ[R] relHS R M Kᶜ (m + 1) :=
    relCls P m ∘ₗ (str R st p (m + 1)).restrict (p := Z) (q := relCyc P m) key
  let ev : Z →ₗ[R] R :=
    e.hom.hom ∘ₗ (restrictHS R (singleton_subset_iff.2 hx) (m + 1)).hom ∘ₗ φ
  have hev : ∀ y : Z, ev y = 0 → push R H.κ (m + 2) y ∈ bd R Γ S (m + 2) := fun y hy => by
    have h1 : restrictHS R (singleton_subset_iff.2 hx) (m + 1) (φ y) = 0 :=
      (ConcreteCategory.bijective_of_isIso e.hom).1 (hy.trans (map_zero e.hom.hom).symm)
    have h2 : φ y = 0 := CompactConnected.restrict_injective hE hloc hK hc hx h1
    obtain ⟨t, ht⟩ := (relCls_eq_zero_iff P m _).1 h2
    exact Q.push_mem_bd t ht
  obtain ⟨y, hy, hd⟩ := H.exists_alt_lift_rel hz
  obtain ⟨y', hy', hd'⟩ := H.exists_alt_lift_rel hz'
  refine ⟨ev ⟨y', hd'⟩, ev ⟨y, hd⟩, ?_, fun h0 => ?_⟩
  · have h1 := hev (ev ⟨y', hd'⟩ • ⟨y, hd⟩ - ev ⟨y, hd⟩ • ⟨y', hd'⟩) (by
      rw [map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_comm, sub_self])
    have h2 := Submodule.sub_mem _ (Submodule.smul_mem _ (ev ⟨y', hd'⟩) hy)
      (Submodule.smul_mem _ (ev ⟨y, hd⟩) hy')
    have := Submodule.sub_mem _ h1 (rel_le_bd _ h2)
    convert this using 1
    simp only [Submodule.coe_sub, Submodule.coe_smul, map_sub, map_smul, smul_sub]
    rw [smul_comm _ (ev ⟨y', hd'⟩), smul_comm _ (ev ⟨y, hd⟩)]
    abel
  · have := Submodule.sub_mem _ (hev ⟨y', hd'⟩ h0) (rel_le_bd _ hy')
    rwa [sub_sub_cancel] at this

end MathlibExt.CuspChains
