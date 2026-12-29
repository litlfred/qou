import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Homotopy.Lifting

/-!
# A local system on a simply connected space has a global section through each element

Let `X` be simply connected and locally path connected, and let `U i` be an open cover. On each `U i`
let there be bijections `e i x : F ≃ S x`, for `x` in `U i`, from a fixed set `F` to the stalk `S x`,
such that the transition maps `(e j x)⁻¹ ∘ e i x` are locally constant in `x`. Then for each
element `s₀` of a stalk `S x₀` there is a choice of elements `s x` of all stalks with `s x₀ = s₀`
that is locally constant in the coordinates of the cover (`exists_section_of_localSystem`).

The stalks form a covering space of `X`, and the section is the lift of the identity.

The stalks can be germs of maps: then the theorem extends a germ to a map on the whole space.

Archimedean step: T3 `exists_section_of_localSystem`
-/

open Topology

/-- **A local system on a simply connected space has a global section through each element.** -/
theorem exists_section_of_localSystem {X ι F : Type*} {S : X → Type*} [TopologicalSpace X]
    [SimplyConnectedSpace X] [LocallyPathConnectedSpace X] (U : ι → Set X) (hU : ∀ i, IsOpen (U i))
    (at' : X → ι) (hat : ∀ x, x ∈ U (at' x)) (e : ∀ (_ : ι) (x : X), F ≃ S x)
    (loc : ∀ i j x, x ∈ U i → x ∈ U j → ∀ᶠ y in 𝓝 x, ∀ v,
      (e j y).symm (e i y v) = (e j x).symm (e i x v)) (x₀ : X) (s₀ : S x₀) :
    ∃ s : ∀ x, S x, s x₀ = s₀ ∧ ∀ i x, x ∈ U i →
      ∀ᶠ y in 𝓝 x, (e i y).symm (s y) = (e i x).symm (s x) := by
  letI : TopologicalSpace F := ⊥
  haveI : DiscreteTopology F := ⟨rfl⟩
  let Z : FiberBundleCore ι X F :=
    { baseSet := U
      isOpen_baseSet := hU
      indexAt := at'
      mem_baseSet_at := hat
      coordChange := fun i j y v => (e j y).symm (e i y v)
      coordChange_self := fun i x _ v => (e i x).symm_apply_apply v
      continuousOn_coordChange := by
        rintro i j ⟨x, v⟩ ⟨⟨hi, hj⟩, -⟩
        apply ContinuousAt.continuousWithinAt
        refine (continuousAt_const (y := (e j x).symm (e i x v))).congr ?_
        have h1 : ∀ᶠ p : X × F in 𝓝 (x, v), p.2 = v :=
          continuous_snd.continuousAt.eventually_mem ((isOpen_discrete {v}).mem_nhds (Set.mem_singleton v))
        filter_upwards [h1, continuous_fst.continuousAt.eventually (loc i j x hi hj)]
        rintro ⟨y, w⟩ rfl h
        exact (h _).symm
      coordChange_comp := fun i j k x _ v => by simp }
  have cov : IsCoveringMap (Bundle.TotalSpace.proj : Z.TotalSpace → X) :=
    FiberBundle.isCoveringMap
  obtain ⟨G, ⟨hG0, hG⟩, -⟩ := cov.existsUnique_continuousMap_lifts (ContinuousMap.id X) x₀
    (⟨x₀, (e (at' x₀) x₀).symm s₀⟩ : Z.TotalSpace) rfl
  have hGp : ∀ y, (G y).proj = y := fun y => congrFun hG y
  let v : X → F := fun y => (G y).2
  refine ⟨fun x => e (at' x) x (v x), ?_, fun i x hi => ?_⟩
  · have h1 : v x₀ = (e (at' x₀) x₀).symm s₀ := by
      change (G x₀).2 = _
      rw [hG0]
    change e (at' x₀) x₀ (v x₀) = s₀
    rw [h1, Equiv.apply_symm_apply]
  · have hev : ∀ y, (Z.localTriv i (G y)).2 = (e i y).symm (e (at' y) y (v y)) := fun y => by
      rw [FiberBundleCore.localTriv_apply]
      change (e i (G y).proj).symm (e (at' (G y).proj) (G y).proj (v y)) = _
      rw [hGp]
    have hsrc : G x ∈ (Z.localTriv i).source := by
      rw [FiberBundleCore.mem_localTriv_source, hGp]; exact hi
    have hc : ContinuousAt (fun y => (Z.localTriv i (G y)).2) x :=
      continuous_snd.continuousAt.comp
        (((Z.localTriv i).continuousAt hsrc).comp G.continuous.continuousAt)
    have h1 := hc.eventually_mem ((isOpen_discrete {(Z.localTriv i (G x)).2}).mem_nhds rfl)
    filter_upwards [h1] with y hy
    rw [Set.mem_singleton_iff, hev, hev] at hy
    exact hy
