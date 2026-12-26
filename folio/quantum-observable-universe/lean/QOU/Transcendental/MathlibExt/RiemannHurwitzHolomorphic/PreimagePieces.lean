import Mathlib.Algebra.BigOperators.Finprod
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.FibreCharts
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.RootPieces

/-!
# The preimage of a small convex set under a holomorphic map

Let `π` be a holomorphic map with coordinates around the fibre over `y`, and `W` a nonempty open set near
`y` that is convex in the chart at `y`. Then `π⁻¹(W)` is a disjoint union of `n` contractible open sets,
and `n + ∑ (mult π z - 1)`, summed over `z ∈ π⁻¹(W)`, is the number of points of the fibre over `y`
counted with multiplicity (`preimage_pieces`).

Archimedean step: T3 preimage_pieces
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Filter Manifold

/-- **The preimage of a small convex set** is a disjoint union of contractible open sets, as many as the
Riemann–Hurwitz formula predicts. -/
theorem preimage_pieces {S Y : Type*} [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y]
    [ChartedSpace ℂ Y] {π : S → Y} {y : Y} {F : Finset S} {α : S → OpenPartialHomeomorph S ℂ} {r : ℝ}
    {U : Set Y} (h : FibreCharts π y F α r U) {W : Set Y} (hWU : W ⊆ U) (hWo : IsOpen W)
    (hWn : W.Nonempty) (hWc : Convex ℝ (chartAt ℂ y '' W)) :
    ∃ (n : ℕ) (O : Fin n → Set S), (∀ i, IsOpen (O i)) ∧ Pairwise (Function.onFun Disjoint O) ∧
      (∀ i, ContractibleSpace (O i)) ∧ ⋃ i, O i = π ⁻¹' W ∧
      n + ∑ᶠ z ∈ π ⁻¹' W, (mult π z - 1) = ∑ x ∈ F, mult π x := by
  set φ := chartAt ℂ y
  let C : Set ℂ := (fun c => c + φ y) ⁻¹' (φ '' W)
  have hWs : W ⊆ φ.source := hWU.trans h.sub
  have hCc : Convex ℝ C := hWc.translate_preimage_left (φ y)
  have hCo : IsOpen C := (φ.isOpen_image_of_subset_source hWo hWs).preimage (by fun_prop)
  have hCn : C.Nonempty := by
    obtain ⟨w, hw⟩ := hWn
    exact ⟨φ w - φ y, by simpa [C] using mem_image_of_mem φ hw⟩
  have hCr : ∀ c ∈ C, ‖c‖ < r := by
    rintro c ⟨w, hw, hwc⟩
    have := h.near w (hWU hw)
    rwa [show chartAt ℂ y w - chartAt ℂ y y = c from sub_eq_iff_eq_add.2 hwc] at this
  have hC0 : (0 : ℂ) ∈ C ↔ y ∈ W := by
    constructor
    · rintro ⟨w, hw, hwc⟩
      have hwc : φ w = φ y := by simpa using hwc
      rwa [← φ.injOn (hWs hw) (mem_chart_source ℂ y) hwc]
    · exact fun hy => ⟨y, hy, by simp⟩
  -- the pieces around each point of the fibre
  have hp : ∀ x : F, ∃ (κ : Type) (_ : Fintype κ) (O : κ → Set ℂ), (∀ i, IsOpen (O i)) ∧
      Pairwise (Function.onFun Disjoint O) ∧ (∀ i, ContractibleSpace (O i)) ∧
      ⋃ i, O i = {z | z ^ mult π x.1 ∈ C} ∧ (0 ∈ C → Fintype.card κ = 1) ∧
      (0 ∉ C → Fintype.card κ = mult π x.1) := fun x =>
    pow_preimage_pieces hCc hCo hCn (h.mult_ne x.1 x.2)
  choose κ hκ O hOo hOd hOc hOu hO0 hO1 using hp
  have hOt : ∀ x i, O x i ⊆ (α x.1).target := fun x i w hw => by
    refine h.target x.1 x.2 w (hCr _ ?_)
    have : w ∈ ⋃ i, O x i := mem_iUnion.2 ⟨i, hw⟩
    rwa [hOu] at this
  let P : (Σ x : F, κ x) → Set S := fun j => (α j.1.1).symm '' O j.1 j.2
  have hPs : ∀ j, P j ⊆ (α j.1.1).source := by
    rintro j _ ⟨w, hw, rfl⟩
    exact (α j.1.1).map_target (hOt _ _ hw)
  have hPu : ⋃ j, P j = π ⁻¹' W := by
    ext z
    constructor
    · intro hz
      obtain ⟨⟨x, i⟩, w, hw, rfl⟩ := mem_iUnion.1 hz
      have hwt := hOt _ _ hw
      have hs := (α x.1).map_target hwt
      have hpw := h.power x.1 x.2 _ hs
      rw [(α x.1).right_inv hwt] at hpw
      have hwC : w ^ mult π x.1 ∈ C := by
        have : w ∈ ⋃ i, O x i := mem_iUnion.2 ⟨i, hw⟩
        rwa [hOu] at this
      rw [← hpw] at hwC
      obtain ⟨v, hv, hve⟩ := hwC
      have hve : φ v = φ (π ((α x.1).symm w)) := by simpa [φ] using hve
      rw [mem_preimage, ← φ.injOn (hWs hv) (h.source x.1 x.2 _ hs) hve]
      exact hv
    · intro hz
      obtain ⟨x, hx, hzx⟩ := h.cover z (hWU hz)
      have hw : α x z ∈ ⋃ i, O ⟨x, hx⟩ i := by
        rw [hOu, mem_setOf_eq, ← h.power x hx z hzx]
        exact ⟨π z, hz, by simp [φ]⟩
      obtain ⟨i, hi⟩ := mem_iUnion.1 hw
      exact mem_iUnion.2 ⟨⟨⟨x, hx⟩, i⟩, α x z, hi, (α x).left_inv hzx⟩
  have hPd : Pairwise (Function.onFun Disjoint P) := by
    rintro ⟨x, i⟩ ⟨x', i'⟩ hne
    by_cases hx : x = x'
    · subst hx
      have hi : i ≠ i' := fun e => hne (by rw [e])
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨w, hw, rfl⟩ ⟨w', hw', e⟩
      have := (α x.1).symm.injOn (hOt _ _ hw') (hOt _ _ hw) e
      exact Set.disjoint_left.1 (hOd x hi) hw (this ▸ hw')
    · exact (h.disj x.1 x.2 x'.1 x'.2 fun e => hx (Subtype.ext e)).mono (hPs _) (hPs _)
  -- the count
  have hcard : Fintype.card (Σ x : F, κ x) + ∑ᶠ z ∈ π ⁻¹' W, (mult π z - 1) =
      ∑ x ∈ F, mult π x := by
    have hF1 : ∀ z ∈ π ⁻¹' W, z ∉ F → mult π z - 1 = 0 := fun z hz hzF => by
      obtain ⟨x, hx, hzx⟩ := h.cover z (hWU hz)
      rw [h.one x hx z hzx fun e => hzF (e ▸ hx)]
    rw [Fintype.card_sigma]
    by_cases hy : y ∈ W
    · have h1 : ∑ᶠ z ∈ π ⁻¹' W, (mult π z - 1) = ∑ x ∈ F, (mult π x - 1) := by
        rw [← finsum_mem_coe_finset]
        refine finsum_mem_inter_support_eq' _ _ _ fun z hz => ⟨fun hzW => ?_, fun hzF => ?_⟩
        · by_contra hzF
          exact hz (hF1 z hzW hzF)
        · rw [mem_preimage, (h.fibre z).1 hzF]; exact hy
      rw [h1, Finset.sum_congr rfl fun x _ => hO0 x (hC0.2 hy), ← Finset.sum_coe_sort F,
        ← Finset.sum_coe_sort F, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun x _ => by have := h.mult_ne x.1 x.2; omega
    · have h1 : ∑ᶠ z ∈ π ⁻¹' W, (mult π z - 1) = 0 := by
        rw [finsum_mem_congr rfl fun z hz => hF1 z hz fun hzF => hy ((h.fibre z).1 hzF ▸ hz),
          finsum_mem_zero]
      rw [h1, add_zero, Finset.sum_congr rfl fun x _ => hO1 x fun h0 => hy (hC0.1 h0),
        ← Finset.sum_coe_sort F]
  let e := Fintype.equivFin (Σ x : F, κ x)
  refine ⟨_, P ∘ e.symm, fun i => ?_, fun i j hij => hPd (e.symm.injective.ne hij), fun i => ?_, ?_,
    hcard⟩
  · exact (α _).symm.isOpen_image_of_subset_source (hOo _ _) (hOt _ _)
  · haveI := hOc (e.symm i).1 (e.symm i).2
    exact ((α (e.symm i).1.1).symm.homeomorphOfImageSubsetSource (hOt _ _) rfl).symm.contractibleSpace
  · rw [← hPu]
    exact e.symm.surjective.iUnion_comp P

end MathlibExt.RiemannHurwitzHolomorphic
