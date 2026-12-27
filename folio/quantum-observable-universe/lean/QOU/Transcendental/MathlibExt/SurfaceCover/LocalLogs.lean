import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Topology.ShrinkingLemma

/-!
# Every open cover of a compact space has a refinement with logarithms

Let `U` be an open cover of a compact Hausdorff space and `c i j k` nowhere-zero continuous functions
on the triple intersections. There is a finite open cover `W` refining `U`, with members as small as
wanted, such that each function `c`, pulled back to a triple intersection of `W`, has a continuous
logarithm there. No condition on the topology of the intersections is used.

**Why.** Pass to a finite subcover and shrink it to `V` with closures inside `U`. Around `x` take a
neighbourhood that meets only those `V i` whose closure contains `x`, and on which each of the
finitely many `c i j k` defined at `x` varies by less than `|c i j k x|`. There the principal
logarithm of `c / c x` is continuous.

Archimedean step: T3 exists_refinement_with_logs

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Set Filter Topology

namespace MathlibExt.SurfaceCover

/-- **A refinement with logarithms.** -/
theorem exists_refinement_with_logs {M J : Type*} [TopologicalSpace M] [T2Space M] [CompactSpace M]
    {U : J → Set M} (hU : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = univ)
    {c : J → J → J → M → ℂ} (hc : ∀ i j k, ContinuousOn (c i j k) (U i ∩ U j ∩ U k))
    (h0 : ∀ i j k, ∀ x ∈ U i ∩ U j ∩ U k, c i j k x ≠ 0) {N : M → Set M} (hN : ∀ x, N x ∈ 𝓝 x) :
    ∃ (n : ℕ) (r : Fin n → J) (y : Fin n → M) (W : Fin n → Set M), (∀ a, IsOpen (W a)) ∧
      ⋃ a, W a = univ ∧ (∀ a, W a ⊆ U (r a)) ∧ (∀ a, W a ⊆ N (y a)) ∧
      ∀ a b d, ∃ L : M → ℂ, ContinuousOn L (W a ∩ W b ∩ W d) ∧
        ∀ x ∈ W a ∩ W b ∩ W d, Complex.exp (L x) = c (r a) (r b) (r d) x := by
  obtain ⟨S, hS⟩ := isCompact_univ.elim_finite_subcover U hU hcov.ge
  obtain ⟨V, hV, hVo, hVU⟩ := exists_iUnion_eq_closure_subset (u := fun i : S => U i)
    (fun i => hU i) (fun x => Set.toFinite _) (iUnion_eq_univ_iff.2 fun x => by
      obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 (hS (mem_univ x))
      exact ⟨⟨i, hi⟩, hx⟩)
  choose i hi using iUnion_eq_univ_iff.1 hV
  -- the values of `c` near `x`
  let P : M → S × S × S → Set M := fun x s =>
    {y | x ∈ closure (V s.1) ∩ closure (V s.2.1) ∩ closure (V s.2.2) →
      y ∈ U s.1 ∩ U s.2.1 ∩ U s.2.2 ∧
        ‖c s.1 s.2.1 s.2.2 y / c s.1 s.2.1 s.2.2 x - 1‖ < 1}
  have hP : ∀ x s, P x s ∈ 𝓝 x := by
    intro x s
    by_cases hx : x ∈ closure (V s.1) ∩ closure (V s.2.1) ∩ closure (V s.2.2)
    · have hxU : x ∈ U s.1 ∩ U s.2.1 ∩ U s.2.2 := ⟨⟨hVU _ hx.1.1, hVU _ hx.1.2⟩, hVU _ hx.2⟩
      have ho := (((hU s.1).inter (hU s.2.1)).inter (hU s.2.2)).mem_nhds hxU
      have hcx := (hc s.1 s.2.1 s.2.2).continuousAt ho
      have h1 : ContinuousAt (fun y => ‖c s.1 s.2.1 s.2.2 y / c s.1 s.2.1 s.2.2 x - 1‖) x :=
        ((hcx.div_const _).sub continuousAt_const).norm
      have h2 := h1.eventually_lt (continuousAt_const (y := (1 : ℝ)))
        (by simp [div_self (h0 _ _ _ x hxU)])
      filter_upwards [ho, h2] with y hy hy' _ using ⟨hy, hy'⟩
    · exact Filter.mem_of_superset univ_mem fun y _ h => absurd h hx
  let Q : M → S → Set M := fun x j => {y | x ∉ closure (V j) → y ∉ closure (V j)}
  have hQ : ∀ x j, Q x j ∈ 𝓝 x := by
    intro x j
    by_cases hx : x ∈ closure (V j)
    · exact Filter.mem_of_superset univ_mem fun y _ h => absurd hx h
    · filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hx] with y hy _ using hy
  let G : M → Set M := fun x => interior (N x ∩ V (i x) ∩ (⋂ s, P x s) ∩ ⋂ j, Q x j)
  have hG : ∀ x, G x ∈ 𝓝 x := fun x => interior_mem_nhds.2
    (inter_mem (inter_mem (inter_mem (hN x) ((hVo _).mem_nhds (hi x)))
      (iInter_mem.2 fun s => hP x s)) (iInter_mem.2 fun j => hQ x j))
  have hGs : ∀ x, G x ⊆ N x ∩ V (i x) ∩ (⋂ s, P x s) ∩ ⋂ j, Q x j := fun x => interior_subset
  obtain ⟨T, -, hT⟩ := isCompact_univ.elim_nhds_subcover G fun x _ => hG x
  let y : Fin T.card → M := fun a => (T.equivFin.symm a : M)
  refine ⟨T.card, fun a => i (y a), y, fun a => G (y a), fun a => isOpen_interior,
    iUnion_eq_univ_iff.2 fun x => ?_, fun a x hx => hVU _ (subset_closure (hGs _ hx).1.1.2),
    fun a x hx => (hGs _ hx).1.1.1, fun a b d => ?_⟩
  · obtain ⟨z, hz, hx⟩ := mem_iUnion₂.1 (hT (mem_univ x))
    exact ⟨T.equivFin ⟨z, hz⟩, by simpa [y] using hx⟩
  · by_cases hne : (G (y a) ∩ G (y b) ∩ G (y d)).Nonempty
    swap
    · rw [not_nonempty_iff_eq_empty] at hne
      exact ⟨0, by simp [hne], by simp [hne]⟩
    obtain ⟨z, ⟨hza, hzb⟩, hzd⟩ := hne
    have hcl : ∀ j, z ∈ V j → y a ∈ closure (V j) := fun j hj => by
      by_contra h
      exact mem_iInter.1 (hGs _ hza).2 j h (subset_closure hj)
    have hya : y a ∈ closure (V (i (y a))) ∩ closure (V (i (y b))) ∩ closure (V (i (y d))) :=
      ⟨⟨hcl _ (hGs _ hza).1.1.2, hcl _ (hGs _ hzb).1.1.2⟩, hcl _ (hGs _ hzd).1.1.2⟩
    have hyU : y a ∈ U (i (y a)) ∩ U (i (y b)) ∩ U (i (y d)) :=
      ⟨⟨hVU _ hya.1.1, hVU _ hya.1.2⟩, hVU _ hya.2⟩
    let f := c (i (y a)) (i (y b)) (i (y d))
    have hf0 : f (y a) ≠ 0 := h0 _ _ _ _ hyU
    have hsm : ∀ x ∈ G (y a), x ∈ U (i (y a)) ∩ U (i (y b)) ∩ U (i (y d)) ∧
        ‖f x / f (y a) - 1‖ < 1 := fun x hx =>
      mem_iInter.1 (hGs _ hx).1.2 (i (y a), i (y b), i (y d)) hya
    have hslit : ∀ x ∈ G (y a), f x / f (y a) ∈ Complex.slitPlane := fun x hx => by
      have := Complex.mem_slitPlane_of_norm_lt_one (hsm x hx).2
      rwa [add_sub_cancel] at this
    refine ⟨fun x => Complex.log (f x / f (y a)) + Complex.log (f (y a)), ?_, fun x hx => ?_⟩
    · refine ContinuousOn.add (ContinuousOn.clog ?_ fun x hx => hslit x hx.1.1) continuousOn_const
      exact ((hc _ _ _).mono fun x hx => (hsm x hx.1.1).1).div_const _
    · have h1 : f x ≠ 0 := h0 _ _ _ _ (hsm x hx.1.1).1
      rw [Complex.exp_add, Complex.exp_log (div_ne_zero h1 hf0), Complex.exp_log hf0,
        div_mul_cancel₀ _ hf0]

end MathlibExt.SurfaceCover
