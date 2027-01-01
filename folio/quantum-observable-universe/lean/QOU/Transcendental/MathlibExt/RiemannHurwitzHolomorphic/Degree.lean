import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.RingTheory.RootsOfUnity.Complex
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.FibreCharts

/-!
# The degree is locally constant

For a holomorphic map with coordinates around the fibre over `y`, the number of points of each near
fibre, counted with multiplicity, is the same as over `y` (`degree_near`).

Archimedean step: T3 degree_near
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Filter Manifold

/-- **The fibres near `y` have the same number of points, counted with multiplicity.** -/
theorem degree_near {S Y : Type*} [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y]
    [ChartedSpace ℂ Y] {π : S → Y} {y : Y} {F : Finset S} {α : S → OpenPartialHomeomorph S ℂ} {r : ℝ}
    {U : Set Y} (h : FibreCharts π y F α r U) {y' : Y} (hy' : y' ∈ U) :
    (π ⁻¹' {y'}).Finite ∧ ∑ᶠ z ∈ π ⁻¹' {y'}, mult π z = ∑ x ∈ F, mult π x := by
  -- the solutions of `w ^ e = c`
  have hroots : ∀ {e : ℕ} (_ : e ≠ 0) {c : ℂ} (_ : c ≠ 0), ({w : ℂ | w ^ e = c}).ncard = e := by
    intro e he c hc
    have hζ := Complex.isPrimitiveRoot_exp e he
    have h1 : {w : ℂ | w ^ e = c} =
        ((⟨Polynomial.nthRoots e c, hζ.nthRoots_nodup hc⟩ : Finset ℂ) : Set ℂ) := by
      ext w
      simp [Polynomial.mem_nthRoots (Nat.pos_of_ne_zero he)]
    rw [h1, ncard_coe_finset, Finset.card_mk, hζ.card_nthRoots,
      if_pos ⟨c ^ (e⁻¹ : ℂ), Complex.cpow_nat_inv_pow c he⟩]
  have hy's := h.sub hy'
  -- the fibre inside one coordinate neighbourhood
  let t : S → Set S := fun x => (α x).source ∩ π ⁻¹' {y'}
  have hcov : π ⁻¹' {y'} = ⋃ x ∈ (F : Set S), t x := by
    ext z
    constructor
    · intro hz
      obtain ⟨x, hx, hzx⟩ := h.cover z (by rw [mem_singleton_iff.1 hz]; exact hy')
      exact mem_iUnion₂.2 ⟨x, hx, hzx, hz⟩
    · intro hz
      obtain ⟨x, -, hzx⟩ := mem_iUnion₂.1 hz
      exact hzx.2
  have key : ∀ x ∈ F, (t x).Finite ∧ ∑ᶠ z ∈ t x, mult π z = mult π x := by
    intro x hx
    have he := h.mult_ne x hx
    set c := chartAt ℂ y y' - chartAt ℂ y y
    have ht : t x = (α x).symm '' {w | w ^ mult π x = c} := by
      ext z
      constructor
      · rintro ⟨hz, hzy⟩
        refine ⟨α x z, ?_, (α x).left_inv hz⟩
        rw [mem_setOf_eq, ← h.power x hx z hz, mem_singleton_iff.1 hzy]
      · rintro ⟨w, hw, rfl⟩
        have hwt : w ∈ (α x).target := h.target x hx w (by rw [hw]; exact h.near y' hy')
        have hs := (α x).map_target hwt
        refine ⟨hs, ?_⟩
        have hp := h.power x hx _ hs
        rw [(α x).right_inv hwt, hw] at hp
        exact (chartAt ℂ y).injOn (h.source x hx _ hs) hy's (sub_left_injective hp)
    by_cases hc : c = 0
    · -- the fibre over `y`
      have hyy : y' = y := (chartAt ℂ y).injOn hy's (mem_chart_source ℂ y) (sub_eq_zero.1 hc)
      have hx1 : t x = {x} := by
        rw [ht, hc]
        have : {w : ℂ | w ^ mult π x = 0} = {0} := by ext w; simp [he]
        rw [this, image_singleton, ← h.zero x hx, (α x).left_inv (h.mem x hx)]
      rw [hx1]
      exact ⟨finite_singleton x, finsum_mem_singleton⟩
    · have hinj : InjOn (α x).symm {w | w ^ mult π x = c} := fun w hw w' hw' e =>
        (α x).symm.injOn (h.target x hx w (by rw [hw]; exact h.near y' hy'))
          (h.target x hx w' (by rw [hw']; exact h.near y' hy')) e
      have hcard : (t x).ncard = mult π x := by
        rw [ht, Set.InjOn.ncard_image hinj, hroots he hc]
      have hfin : (t x).Finite := finite_of_ncard_ne_zero (by rwa [hcard])
      refine ⟨hfin, ?_⟩
      have h1 : ∀ z ∈ t x, mult π z = 1 := fun z hz => h.one x hx z hz.1 fun e => hc (by
        have hyy : y' = y :=
          (mem_singleton_iff.1 hz.2).symm.trans ((congrArg π e).trans ((h.fibre x).1 hx))
        change chartAt ℂ y y' - chartAt ℂ y y = 0
        rw [hyy, sub_self])
      rw [finsum_mem_congr rfl h1, finsum_mem_eq_finite_toFinset_sum _ hfin, Finset.sum_const,
        smul_eq_mul, mul_one, ← ncard_eq_toFinset_card _ hfin, hcard]
  have hd : (F : Set S).PairwiseDisjoint t := fun x hx x' hx' hne =>
    (h.disj x hx x' hx' hne).mono inter_subset_left inter_subset_left
  rw [hcov]
  refine ⟨F.finite_toSet.biUnion fun x hx => (key x hx).1, ?_⟩
  refine (finsum_mem_biUnion hd F.finite_toSet fun x hx => (key x hx).1).trans ?_
  exact (finsum_mem_congr rfl fun x hx => (key x hx).2).trans (finsum_mem_coe_finset _ _)

end MathlibExt.RiemannHurwitzHolomorphic
