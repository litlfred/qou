/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.CoverTransport
import BraidKnotOctonion.Topology.ClosedBraidGroup.LoopClass
import QOU.Transcendental.BraidKnotOctonion.ClosedBraidGroup.IsOpenVChart
import Mathlib.Topology.Algebra.Module.LocallyConvex

set_option autoImplicit false

/-!
# The fundamental group of a complement from vertical charts

Let `L ⊂ E × ℝ` be closed, where `E` is a locally convex real space, and let the complement of `L` be covered by
vertical charts over convex sets (`VCover`).  Two charts `i`, `j` overlap over an open set `V i j` of `E`: the points `q`
of `N i ∩ N j` over which the vertical segment between the two heights misses `L`.  A **cocycle**
with values in a group `K` is a family of locally constant functions `t i j : V i j → K` with `t i j * t j k = t i k`.

`VCover.exists_universal` states that the fundamental group of the complement is universal for cocycles: there is a
cocycle with values in it, and every cocycle with values in a group `K` comes from this one by a homomorphism to `K`
(after the normalization at the base point).  This is the theorem of Seifert and van Kampen for such a cover, in a form
in which the overlaps need not be connected.  The homomorphism is the transport of the cocycle along loops.

For a link in general position over a plane this gives Wirtinger's presentation; here it is applied to closed braids.
-/

namespace MathlibExt

open Topology Set unitInterval

variable {E : Type} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]

/-- A cover of the complement of `L ⊂ E × ℝ` by vertical charts. -/
structure VCover (ι : Type*) (L : Set (E × ℝ)) where
  closed : IsClosed L
  N : ι → Set E
  h : ι → ℝ
  isOpen_N : ∀ i, IsOpen (N i)
  convex_N : ∀ i, Convex ℝ (N i)
  free : ∀ i, ∀ q ∈ N i, (q, h i) ∉ L
  cover : ∀ p ∉ L, ∃ i, p ∈ vChart L (N i) (h i)

namespace VCover

variable {ι : Type*} {L : Set (E × ℝ)} (A : VCover ι L)

/-- The chart. -/
def Ch (i : ι) : Set (E × ℝ) := vChart L (A.N i) (A.h i)

/-- The points of `E` over which the charts `i` and `j` meet. -/
def V (i j : ι) : Set E := {q | q ∈ A.N i ∧ q ∈ A.N j ∧ ∀ z ∈ uIcc (A.h i) (A.h j), (q, z) ∉ L}

variable {A}

/-- A point of two charts lies over their overlap. -/
theorem mem_V {i j : ι} {p : E × ℝ} (hi : p ∈ A.Ch i) (hj : p ∈ A.Ch j) : p.1 ∈ A.V i j := by
  have hi := vChart_mem_iff.1 hi
  have hj := vChart_mem_iff.1 hj
  refine ⟨hi.1, hj.1, fun z hz => ?_⟩
  rcases uIcc_subset_uIcc_union_uIcc (b := p.2) hz with h | h
  · exact hi.2 z (uIcc_comm (A.h i) p.2 ▸ h)
  · exact hj.2 z h

/-- Over the overlap of two charts, every point of the one is a point of the other. -/
theorem mem_Ch_of_V {i j : ι} {p : E × ℝ} (hi : p ∈ A.Ch i) (h : p.1 ∈ A.V i j) : p ∈ A.Ch j := by
  have hi := vChart_mem_iff.1 hi
  refine vChart_mem_iff.2 ⟨h.2.1, fun z hz => ?_⟩
  rcases uIcc_subset_uIcc_union_uIcc (b := A.h i) hz with h' | h'
  · exact hi.2 z h'
  · exact h.2.2 z h'

/-- The flat copy of the base lies in the chart. -/
theorem flat_mem {i : ι} {q : E} (hq : q ∈ A.N i) : (q, A.h i) ∈ A.Ch i :=
  vChart_mem_iff.2 ⟨hq, fun z hz => by simp at hz; rw [hz]; exact A.free i q hq⟩

/-- A chart does not meet `L`. -/
theorem not_mem_of_Ch {i : ι} {p : E × ℝ} (hp : p ∈ A.Ch i) : p ∉ L := (vChart_mem_iff.1 hp).2 _ left_mem_uIcc

/-- The overlaps are open, as preimages of open charts under a flat section. -/
theorem isOpen_V (i j : ι) : IsOpen (A.V i j) := by
  have h : A.V i j = A.N i ∩ (fun q => (q, A.h i)) ⁻¹' vChart L (A.N j) (A.h j) := by
    ext q; simp only [mem_inter_iff, mem_preimage, vChart_mem_iff]; rfl
  rw [h]
  exact (A.isOpen_N i).inter ((isOpen_vChart A.closed (A.isOpen_N j)).preimage (by fun_prop))

variable (A) in
/-- Transition functions with values in a group `K` for the charts. -/
structure Cocycle (K : Type*) [Group K] where
  t : ι → ι → E → K
  t_self : ∀ i, ∀ q ∈ A.N i, t i i q = 1
  t_mul : ∀ i j k, ∀ q ∈ A.V i j, q ∈ A.V j k → q ∈ A.V i k → t i j q * t j k q = t i k q
  t_const : ∀ i j, ∀ q ∈ A.V i j, ∀ᶠ y in 𝓝 q, t i j y = t i j q

/-- The cocycle on the complement. -/
def Cocycle.toCover {K : Type*} [Group K] (c : A.Cocycle K) (idx : {p : E × ℝ // p ∉ L} → ι)
    (hidx : ∀ p, p.1 ∈ A.Ch (idx p)) : CoverCocycle ι {p : E × ℝ // p ∉ L} K where
  U i := {p | p.1 ∈ A.Ch i}
  isOpen_U i := (isOpen_vChart A.closed (A.isOpen_N i)).preimage continuous_subtype_val
  idx := idx
  mem_idx := hidx
  t i j p := c.t i j p.1.1
  t_self i p hp := c.t_self i _ (vChart_mem_iff.1 hp).1
  t_mul i j k p hi hj hk := c.t_mul i j k _ (mem_V hi hj) (mem_V hj hk) (mem_V hi hk)
  t_const i j p hi hj := (continuous_fst.comp continuous_subtype_val).continuousAt.eventually
    (c.t_const i j _ (mem_V hi hj))

variable [ContinuousAdd E] [ContinuousSMul ℝ E]

/-- Paths from the base point to all points of a chart, unique up to homotopy in the chart. -/
theorem exists_tail (i : ι) {x₀ y : {p : E × ℝ // p ∉ L}} (hy : y.1 ∈ A.Ch i) (ρ : Path x₀ y) :
    ∃ τ : ∀ p : {p : E × ℝ // p ∉ L}, p.1 ∈ A.Ch i → Path x₀ p,
      (∀ p p' (hp : p.1 ∈ A.Ch i) (hp' : p'.1 ∈ A.Ch i) (γ : Path p p'), (∀ t, (γ t).1 ∈ A.Ch i) →
        ((τ p hp).trans γ).Homotopic (τ p' hp')) ∧ (τ y hy).Homotopic ρ := by
  have key := fun (p : {p : E × ℝ // p ∉ L}) (hp : p.1 ∈ A.Ch i) =>
    exists_path_vChart (A.convex_N i) (A.free i) hy hp
  choose γ hγ using key
  refine ⟨fun p hp => ρ.trans (γ p hp), fun p p' hp hp' δ hδ => ?_, ?_⟩
  · refine (Path.Homotopic.trans ⟨Path.Homotopy.transAssoc _ _ _⟩ ?_)
    refine (Path.Homotopic.refl ρ).hcomp (homotopic_of_vChart (A.convex_N i) (A.free i) (fun t => ?_) (hγ _ _))
    rw [Path.trans_apply]; split_ifs
    · exact hγ _ _ _
    · exact hδ _
  · refine ((Path.Homotopic.refl ρ).hcomp (homotopic_of_vChart (A.convex_N i) (A.free i) (hγ _ _)
      (δ := Path.refl y) fun t => hy)).trans ⟨Path.Homotopy.transRefl ρ⟩

variable [LocallyConvexSpace ℝ E]

/-- **The group of the complement, by vertical charts.** -/
theorem exists_universal (A : VCover ι L) (i₀ : ι) (x₀ : {p : E × ℝ // p ∉ L}) (h₀ : x₀.1 ∈ A.Ch i₀)
    (hρ : ∀ i, ∃ y : {p : E × ℝ // p ∉ L}, y.1 ∈ A.Ch i ∧ Joined x₀ y) :
    ∃ T : A.Cocycle (FundamentalGroup {p : E × ℝ // p ∉ L} x₀),
      (∀ a : ι → FundamentalGroup {p : E × ℝ // p ∉ L} x₀, a i₀ = 1 → ∀ H : Subgroup (FundamentalGroup {p : E × ℝ // p ∉ L} x₀),
        (∀ i j, ∀ q ∈ A.V i j, a i * T.t i j q * (a j)⁻¹ ∈ H) → H = ⊤) ∧
      ∀ (K : Type*) [Group K] (c : A.Cocycle K), ∃ (F : FundamentalGroup {p : E × ℝ // p ∉ L} x₀ →* K) (g : ι → K),
        g i₀ = 1 ∧ ∀ i j, ∀ q ∈ A.V i j, F (T.t i j q) = g i * c.t i j q * (g j)⁻¹ := by
  have htail : ∀ i, ∃ τ : ∀ p : {p : E × ℝ // p ∉ L}, p.1 ∈ A.Ch i → Path x₀ p,
      (∀ p p' (hp : p.1 ∈ A.Ch i) (hp' : p'.1 ∈ A.Ch i) (γ : Path p p'), (∀ t, (γ t).1 ∈ A.Ch i) →
        ((τ p hp).trans γ).Homotopic (τ p' hp')) ∧ (i = i₀ → ∀ hx, (τ x₀ hx).Homotopic (Path.refl x₀)) := by
    intro i
    by_cases hi : i = i₀
    · subst hi
      obtain ⟨τ, h1, h2⟩ := exists_tail i h₀ (Path.refl x₀)
      exact ⟨τ, h1, fun _ _ => h2⟩
    · obtain ⟨y, hy, ⟨ρ⟩⟩ := hρ i
      obtain ⟨τ, h1, h2⟩ := exists_tail i hy ρ
      exact ⟨τ, h1, fun h => absurd h hi⟩
  choose τ coh base using htail
  -- the difference of two tails is constant over convex sets
  have hW : ∀ i j (U : Set E), Convex ℝ U → U ⊆ A.V i j → ∀ p p' (hi : p.1 ∈ A.Ch i) (hj : p.1 ∈ A.Ch j)
      (hi' : p'.1 ∈ A.Ch i) (hj' : p'.1 ∈ A.Ch j), p.1.1 ∈ U → p'.1.1 ∈ U →
      diffCls (τ i p hi) (τ j p hj) = diffCls (τ i p' hi') (τ j p' hj') := by
    intro i j U hU hUV p p' hi hj hi' hj' hp hp'
    obtain ⟨γ, hγ⟩ := exists_path_vChart (L := L) (h := A.h i) hU (fun q hq => A.free i q (hUV hq).1)
      (vChart_mem_iff.2 ⟨hp, (vChart_mem_iff.1 hi).2⟩) (vChart_mem_iff.2 ⟨hp', (vChart_mem_iff.1 hi').2⟩)
    have g1 : ∀ t, (γ t).1 ∈ A.Ch i := fun t =>
      vChart_mem_iff.2 ⟨(hUV (hγ t).1).1, (vChart_mem_iff.1 (hγ t)).2⟩
    have g2 : ∀ t, (γ t).1 ∈ A.Ch j := fun t => mem_Ch_of_V (g1 t) (hUV (hγ t).1)
    rw [← diffCls_trans_right _ _ γ]
    exact diffCls_congr (coh i _ _ _ _ γ g1) (coh j _ _ _ _ γ g2)
  have hex : ∀ i j q, ∃ v, ∀ p (hi : p.1 ∈ A.Ch i) (hj : p.1 ∈ A.Ch j), p.1.1 = q → v = diffCls (τ i p hi) (τ j p hj) := by
    intro i j q
    by_cases h : ∃ p : {p : E × ℝ // p ∉ L}, p.1 ∈ A.Ch i ∧ p.1 ∈ A.Ch j ∧ p.1.1 = q
    · obtain ⟨p, hi, hj, rfl⟩ := h
      exact ⟨diffCls (τ i p hi) (τ j p hj), fun p' hi' hj' e =>
        hW i j {p.1.1} (convex_singleton _) (singleton_subset_iff.2 (mem_V hi hj)) _ _ _ _ _ _ rfl e⟩
    · exact ⟨1, fun p hi hj e => absurd ⟨p, hi, hj, e⟩ h⟩
  choose T hT' using hex
  have hT : ∀ i j p (hi : p.1 ∈ A.Ch i) (hj : p.1 ∈ A.Ch j), T i j p.1.1 = diffCls (τ i p hi) (τ j p hj) :=
    fun i j p hi hj => hT' i j _ p hi hj rfl
  refine ⟨⟨T, ?_, ?_, ?_⟩, ?_, ?_⟩
  · intro i q hq
    rw [hT i i ⟨(q, A.h i), A.free i q hq⟩ (flat_mem hq) (flat_mem hq), diffCls_self]
  · intro i j k q hij hjk hik
    have hi := flat_mem hij.1
    rw [hT i j ⟨(q, A.h i), A.free i q hij.1⟩ hi (mem_Ch_of_V hi hij),
      hT j k ⟨(q, A.h i), A.free i q hij.1⟩ (mem_Ch_of_V hi hij) (mem_Ch_of_V hi hik),
      hT i k ⟨(q, A.h i), A.free i q hij.1⟩ hi (mem_Ch_of_V hi hik), diffCls_mul]
  · intro i j q hq
    obtain ⟨U, ⟨hU, hc⟩, hs⟩ := (LocallyConvexSpace.convex_basis (𝕜 := ℝ) q).mem_iff.1 ((isOpen_V i j).mem_nhds hq)
    filter_upwards [hU] with y hy
    have hi := flat_mem hq.1
    have hi' := flat_mem (hs hy).1
    rw [hT i j ⟨(q, A.h i), A.free i q hq.1⟩ hi (mem_Ch_of_V hi hq),
      hT i j ⟨(y, A.h i), A.free i y (hs hy).1⟩ hi' (mem_Ch_of_V hi' (hs hy))]
    exact hW i j U hc hs _ _ _ _ _ _ hy (mem_of_mem_nhds hU)
  · intro a ha H hH
    have hP : PathClosed fun p p' (γ : Path p p') => ∀ i j (hi : p.1 ∈ A.Ch i) (hj : p'.1 ∈ A.Ch j),
        a i * diffCls ((τ i p hi).trans γ) (τ j p' hj) * (a j)⁻¹ ∈ H := by
      constructor
      · intro p p' γ γ' hh h i j hi hj
        rw [← diffCls_congr ((Path.Homotopic.refl _).hcomp hh) (Path.Homotopic.refl _)]
        exact h i j hi hj
      · intro p p' p'' γ γ' h h' i j hi hj
        obtain ⟨k, hk⟩ := A.cover p'.1 p'.2
        have e : diffCls ((τ i p hi).trans (γ.trans γ')) (τ j p'' hj) =
            diffCls ((τ i p hi).trans γ) (τ k p' hk) * diffCls ((τ k p' hk).trans γ') (τ j p'' hj) := by
          rw [← diffCls_trans_right _ (τ k p' hk) γ', diffCls_mul]
          exact diffCls_congr (Path.Homotopic.symm ⟨Path.Homotopy.transAssoc _ _ _⟩) (Path.Homotopic.refl _)
        have := H.mul_mem (h i k hi hk) (h' k j hk hj)
        rw [e]
        convert this using 1
        group
    have hall := fun p p' γ => hP.all (fun i => {p : {p : E × ℝ // p ∉ L} | p.1 ∈ A.Ch i})
      (fun i => (isOpen_vChart A.closed (A.isOpen_N i)).preimage continuous_subtype_val)
      (eq_univ_of_forall fun p => mem_iUnion.2 (A.cover p.1 p.2)) (by
        intro k p p' γ hk i j hi hj
        have hk' : ∀ t, (γ t).1 ∈ A.Ch k := fun t => hk ⟨t, rfl⟩
        have hp : p.1 ∈ A.Ch k := by simpa using hk' 0
        have hp' : p'.1 ∈ A.Ch k := by simpa using hk' 1
        have e : diffCls ((τ i p hi).trans γ) (τ j p' hj) = T i k p.1.1 * T k j p'.1.1 := by
          rw [hT i k p hi hp, hT k j p' hp' hj, ← diffCls_trans_right (τ i p hi) _ γ,
            diffCls_congr (Path.Homotopic.refl _) (coh k p p' hp hp' γ hk'), diffCls_mul]
        have := H.mul_mem (hH i k _ (mem_V hi hp)) (hH k j _ (mem_V hp' hj))
        rw [e]
        convert this using 1
        group) p p' γ
    refine (Subgroup.eq_top_iff' H).2 fun g => ?_
    obtain ⟨γ, rfl⟩ := loopCls_surjective g
    have := hall x₀ x₀ γ i₀ i₀ h₀ h₀
    rw [ha, one_mul, inv_one, mul_one, diffCls_congr ((base i₀ rfl h₀).hcomp (Path.Homotopic.refl γ)) (base i₀ rfl h₀)] at this
    convert this using 1
    refine loopCls_eq (Path.Homotopic.symm ?_)
    rw [Path.refl_symm]
    exact Path.Homotopic.trans ⟨Path.Homotopy.transRefl _⟩ ⟨Path.Homotopy.reflTrans _⟩
  · intro K _ c
    choose idx hidx using fun p : {p : E × ℝ // p ∉ L} => A.cover p.1 p.2
    let C := c.toCover idx hidx
    have hex := fun γ : Path x₀ x₀ => C.exists_transports i₀ i₀ h₀ h₀ γ
    choose f hf using hex
    have hcl := fun g : FundamentalGroup {p : E × ℝ // p ∉ L} x₀ => loopCls_surjective g
    choose r hr using hcl
    have f1 : ∀ γ k, C.Transports i₀ i₀ γ k → f (r (loopCls γ)) = k := fun γ k hk =>
      (hf _).eq hk h₀ (loopCls_eq_iff.1 (hr _))
    let F : FundamentalGroup {p : E × ℝ // p ∉ L} x₀ →* K := MonoidHom.mk' (fun g => f (r g)) fun g g' => by
      conv_lhs => rw [← hr g, ← hr g', ← loopCls_trans]
      exact f1 _ _ ((hf _).trans (hf _))
    have hg : ∀ i, ∃ g : K, ∀ p (hp : p.1 ∈ A.Ch i), C.Transports i₀ i (τ i p hp) g := by
      intro i
      obtain ⟨y, hy, -⟩ := hρ i
      obtain ⟨g, hg⟩ := C.exists_transports i₀ i h₀ hy (τ i y hy)
      refine ⟨g, fun p hp => ?_⟩
      obtain ⟨γ, hγ⟩ := exists_path_vChart (A.convex_N i) (A.free i) hy hp
      have := (hg.trans (CoverCocycle.Transports.of_subset (C := C) (i := i) hγ)).homotopic (coh i _ _ hy hp γ hγ)
      rwa [mul_one] at this
    choose g hg using hg
    refine ⟨F, g, ?_, fun i j q hq => ?_⟩
    · exact (hg i₀ x₀ h₀).eq (CoverCocycle.Transports.of_subset (C := C) (γ := Path.refl x₀) fun _ => h₀) h₀ (base i₀ rfl h₀)
    · have hi := flat_mem hq.1
      show F (T i j q) = _
      rw [hT i j ⟨(q, A.h i), A.free i q hq.1⟩ hi (mem_Ch_of_V hi hq)]
      exact f1 _ _ (((hg i _ hi).change hi (mem_Ch_of_V hi hq)).trans (hg j _ (mem_Ch_of_V hi hq)).symm)

end VCover
end MathlibExt
