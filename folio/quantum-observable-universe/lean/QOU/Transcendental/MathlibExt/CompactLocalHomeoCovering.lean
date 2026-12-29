import Mathlib.Topology.Covering.Basic

/-!
# A local homeomorphism from a compact space to a Hausdorff space is a covering map

Let `E` be compact and Hausdorff, let `X` be Hausdorff, and let `p : E → X` be a local
homeomorphism. Then each fibre is finite, and each point of `X` has a neighbourhood `V` whose
preimage is the product of `V` and the fibre (`isCoveringMap_of_compact`). So `p` is a covering map.

Around a point `x`, take disjoint open sets around the finitely many points of the fibre on which
`p` is injective. Outside their union `p` has a closed image that does not contain `x`.

Archimedean step: T3 `IsLocalHomeomorph.isCoveringMap_of_compact`
-/

open Topology

namespace IsLocalHomeomorph

/-- **A local homeomorphism from a compact Hausdorff space to a Hausdorff space is a covering
map**, with finite fibres. -/
theorem isCoveringMap_of_compact {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]
    [CompactSpace E] [T2Space E] [T2Space X] {p : E → X} (hp : IsLocalHomeomorph p) :
    ∀ x, (p ⁻¹' {x}).Finite ∧ DiscreteTopology (p ⁻¹' {x}) ∧
      ∃ V : Set X, x ∈ V ∧ IsOpen V ∧ IsOpen (p ⁻¹' V) ∧
        ∃ H : p ⁻¹' V ≃ₜ V × (p ⁻¹' {x}), ∀ y, (H y).1.1 = p y := by
  have disc (x : X) : DiscreteTopology (p ⁻¹' {x}) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun e => ?_
    obtain ⟨φ, h1, h2⟩ := hp e.1
    refine ⟨φ.source, φ.open_source, Set.ext fun y => ⟨fun hy => ?_, ?_⟩⟩
    · refine Subtype.ext (φ.injOn hy h1 ?_)
      rw [← h2]
      exact y.2.trans e.2.symm
    · rintro rfl
      exact h1
  have fin (x : X) : (p ⁻¹' {x}).Finite := by
    haveI := disc x
    haveI : CompactSpace (p ⁻¹' {x}) :=
      isCompact_iff_compactSpace.mp (isClosed_singleton.preimage hp.continuous).isCompact
    haveI : Finite (p ⁻¹' {x}) := finite_of_compact_of_discrete
    exact Set.toFinite _
  refine fun x => ⟨fin x, disc x, ?_⟩
  haveI := disc x
  haveI : Finite (p ⁻¹' {x}) := fin x
  choose φ hφ1 hφ2 using hp
  obtain ⟨U, hU, hUd⟩ := (fin x).t2_separation
  let A (e : p ⁻¹' {x}) : Set E := U e ∩ (φ e).source
  have hA (e) : IsOpen (A e) := (hU e).2.inter (φ e).open_source
  have hAe (e) : e.1 ∈ A e := ⟨(hU e).1, hφ1 e⟩
  have hAd {e e' : p ⁻¹' {x}} {y : E} (h : y ∈ A e) (h' : y ∈ A e') : e = e' := by
    by_contra hne
    exact Set.disjoint_left.mp (hUd e.2 e'.2 fun h => hne (Subtype.ext h)) h.1 h'.1
  have hpo : IsOpenMap p := (IsLocalHomeomorph.mk p fun x =>
    ⟨φ x, hφ1 x, fun y _ => congrFun (hφ2 x) y⟩).isOpenMap
  have hpc : Continuous p := (IsLocalHomeomorph.mk p fun x =>
    ⟨φ x, hφ1 x, fun y _ => congrFun (hφ2 x) y⟩).continuous
  let V : Set X := (⋂ e, p '' A e) ∩ (p '' (⋃ e, A e)ᶜ)ᶜ
  have hV : IsOpen V := (isOpen_iInter_of_finite fun e => hpo _ (hA e)).inter
    ((isOpen_iUnion hA).isClosed_compl.isCompact.image hpc).isClosed.isOpen_compl
  have hxV : x ∈ V := by
    refine ⟨Set.mem_iInter.mpr fun e => ⟨e, hAe e, e.2⟩, ?_⟩
    rintro ⟨y, hy, hyx⟩
    exact hy (Set.mem_iUnion.mpr ⟨⟨y, hyx⟩, hAe _⟩)
  have idx (y : p ⁻¹' V) : ∃ e, y.1 ∈ A e := by
    by_contra h
    exact y.2.2 ⟨y, fun h' => h (Set.mem_iUnion.mp h'), rfl⟩
  choose i hi using idx
  have inv (v : V) (e) : ((φ e).symm v ∈ A e) ∧ p ((φ e).symm v) = v ∧ v.1 ∈ (φ e).target := by
    obtain ⟨y, hy, hyv⟩ := Set.mem_iInter.mp v.2.1 e
    rw [hφ2 e] at hyv
    rw [← hyv, (φ e).left_inv hy.2]
    exact ⟨hy, congrFun (hφ2 e) y, (φ e).map_source hy.2⟩
  refine ⟨V, hxV, hV, hV.preimage hpc,
    { toFun := fun y => (⟨p y, y.2⟩, i y)
      invFun := fun v => ⟨(φ v.2).symm v.1, by rw [Set.mem_preimage, (inv _ _).2.1]; exact v.1.2⟩
      left_inv := fun y => Subtype.ext ?_
      right_inv := fun v => ?_
      continuous_toFun := ?_
      continuous_invFun := ?_ }, fun y => rfl⟩
  · change (φ (i y)).symm (p y) = y
    rw [congrFun (hφ2 (i y)) y]
    exact (φ (i y)).left_inv (hi y).2
  · exact Prod.ext (Subtype.ext (inv v.1 v.2).2.1) (hAd (hi _) (inv v.1 v.2).1)
  · refine ((hpc.comp continuous_subtype_val).subtype_mk _).prodMk
      (continuous_discrete_rng.mpr fun e => ?_)
    refine ⟨A e, hA e, Set.ext fun y => ⟨fun h => hAd (hi y) h, ?_⟩⟩
    rintro rfl
    exact hi y
  · refine continuous_iff_continuousAt.mpr fun v => ?_
    rw [ContinuousAt, Topology.IsInducing.subtypeVal.tendsto_nhds_iff]
    have h1 : ContinuousAt (fun w : V × (p ⁻¹' {x}) => (φ v.2).symm w.1.1) v :=
      ContinuousAt.comp (f := fun w : V × (p ⁻¹' {x}) => w.1.1)
        ((φ v.2).symm.continuousAt (inv v.1 v.2).2.2)
        (continuous_subtype_val.comp continuous_fst).continuousAt
    refine h1.congr ?_
    filter_upwards [continuous_snd.continuousAt.preimage_mem_nhds
      ((isOpen_discrete {v.2}).mem_nhds (Set.mem_singleton v.2))] with w hw
    have hw' : w.2 = v.2 := hw
    simp only [Function.comp_apply, hw']

end IsLocalHomeomorph
