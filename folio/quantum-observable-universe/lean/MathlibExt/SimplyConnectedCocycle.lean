/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group

/-!
# Transition elements of a tiling of a simply connected space come from labels of the tiles

Let a simply connected, locally path connected space `X` be covered by preconnected sets `τ j`,
the tiles, such that the tiles through a point near `x` all pass through `x`. Suppose that at
every point `x` two tiles `j`, `k` through `x` have a transition element `lab x j k` in a group
`H`, with `lab x i j * lab x j k = lab x i k`, and that transition elements at nearby points
agree. Then they are differences of labels: there is `L : J → H` with `L k = L j * lab x j k`
whenever `x` lies in both tiles (`exists_label_of_cocycle`).

The transition elements glue `X × H` to a fibre bundle with discrete fibre, which is a covering
of `X`. Since `X` is simply connected the covering has a section, and in the coordinates of a tile
the section is constant.

-- Ref: [ratcliffe] §11.2 (the presentation of the group of a polyhedron with side pairings)
-/

open Topology

/-- **On a simply connected space, a locally constant cocycle of transition elements between the
tiles of a locally finite tiling is a coboundary.** -/
theorem exists_label_of_cocycle {X J H : Type*} [TopologicalSpace X] [SimplyConnectedSpace X]
    [LocallyPathConnectedSpace X] [Group H] (τ : J → Set X) (hτ : ∀ j, IsPreconnected (τ j))
    (hcov : ∀ x, ∃ j, x ∈ τ j) (lab : X → J → J → H)
    (hlab : ∀ x i j k, x ∈ τ i → x ∈ τ j → x ∈ τ k → lab x i j * lab x j k = lab x i k)
    (star : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, ∀ k, y ∈ τ k → x ∈ τ k ∧
      ∀ k', y ∈ τ k' → lab y k k' = lab x k k') :
    ∃ L : J → H, ∀ x j k, x ∈ τ j → x ∈ τ k → L k = L j * lab x j k := by
  choose t ht using hcov
  choose U hUo hxU hU using star
  letI : TopologicalSpace H := ⊥
  haveI : DiscreteTopology H := ⟨rfl⟩
  have lab1 : ∀ x j, x ∈ τ j → lab x j j = 1 := fun x j h =>
    mul_left_cancel ((hlab x j j j h h h).trans (mul_one _).symm)
  -- the tiles through a point of `U i` pass through `i`
  have key : ∀ i y₀ y, y₀ ∈ U i → y ∈ U y₀ →
      lab i (t i) (t y) = lab i (t i) (t y₀) * lab y₀ (t y₀) (t y) := by
    intro i y₀ y h h'
    have h1 := (hU y₀ y h' _ (ht y)).1
    rw [(hU i y₀ h _ (ht y₀)).2 _ h1]
    exact (hlab i _ _ _ (ht i) (hU i y₀ h _ (ht y₀)).1 (hU i y₀ h _ h1).1).symm
  let Z : FiberBundleCore X X H :=
    { baseSet := U
      isOpen_baseSet := hUo
      indexAt := id
      mem_baseSet_at := hxU
      coordChange := fun i j y v => v * lab i (t i) (t y) * (lab j (t j) (t y))⁻¹
      coordChange_self := fun i x _ v => mul_inv_cancel_right _ _
      continuousOn_coordChange := by
        rintro i j ⟨y₀, v₀⟩ ⟨⟨hi, hj⟩, -⟩
        apply ContinuousAt.continuousWithinAt
        apply continuousAt_const (y := v₀ * lab i (t i) (t y₀) * (lab j (t j) (t y₀))⁻¹) |>.congr
        have hN : U y₀ ×ˢ {v₀} ∈ 𝓝 (y₀, v₀) :=
          ((hUo y₀).prod (isOpen_discrete _)).mem_nhds ⟨hxU y₀, rfl⟩
        filter_upwards [hN]
        rintro ⟨y, v⟩ ⟨hy, rfl⟩
        change _ = v * lab i (t i) (t y) * (lab j (t j) (t y))⁻¹
        rw [key i y₀ y hi hy, key j y₀ y hj hy]
        group
      coordChange_comp := fun i j k x _ v => by group }
  have cov : IsCoveringMap (Bundle.TotalSpace.proj : Z.TotalSpace → X) :=
    FiberBundle.isCoveringMap
  -- a section, from the lift of the identity
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  obtain ⟨F, ⟨-, hF⟩, -⟩ := cov.existsUnique_continuousMap_lifts (ContinuousMap.id X) x₀
    (⟨x₀, (1 : H)⟩ : Z.TotalSpace) rfl
  have hFp : ∀ y, (F y).proj = y := fun y => congrFun hF y
  let v : X → H := fun y => (F y).2
  -- in the coordinates of `U y₀` the section is constant near `y₀`
  have hloc : ∀ y₀, ∀ᶠ y in 𝓝 y₀, v y = v y₀ * lab y₀ (t y₀) (t y) := by
    intro y₀
    have hsrc : F y₀ ∈ (Z.localTriv y₀).source := by
      rw [FiberBundleCore.mem_localTriv_source, hFp]; exact hxU y₀
    have hc : ContinuousAt (fun y => (Z.localTriv y₀ (F y)).2) y₀ :=
      continuous_snd.continuousAt.comp
        (((Z.localTriv y₀).continuousAt hsrc).comp F.continuous.continuousAt)
    have hev : ∀ y, (Z.localTriv y₀ (F y)).2 = v y * (lab y₀ (t y₀) (t y))⁻¹ := by
      intro y
      rw [FiberBundleCore.localTriv_apply]
      change v y * lab (F y).proj (t (F y).proj) (t (F y).proj) *
        (lab y₀ (t y₀) (t (F y).proj))⁻¹ = _
      rw [hFp, lab1 y _ (ht y), mul_one]
    have h1 := hc.eventually_mem ((isOpen_discrete {(Z.localTriv y₀ (F y₀)).2}).mem_nhds rfl)
    filter_upwards [h1] with y hy
    rw [Set.mem_singleton_iff, hev, hev, lab1 y₀ _ (ht y₀), inv_one, mul_one] at hy
    exact mul_inv_eq_iff_eq_mul.1 hy
  -- so the label of a tile does not depend on the point used to read it
  have hconst : ∀ k, ∃ l : H, ∀ y ∈ τ k, v y * lab y (t y) k = l := by
    intro k
    rcases (τ k).eq_empty_or_nonempty with h | ⟨y₁, h₁⟩
    · exact ⟨1, fun y hy => absurd hy (by rw [h]; exact Set.notMem_empty y)⟩
    refine ⟨v y₁ * lab y₁ (t y₁) k, fun y hy => ?_⟩
    refine (hτ k).constant (f := fun y => v y * lab y (t y) k) ?_ hy h₁
    intro y₀ hy₀
    have hc : ContinuousWithinAt (fun _ : X => v y₀ * lab y₀ (t y₀) k) (τ k) y₀ :=
      continuousWithinAt_const
    refine hc.congr_of_eventuallyEq ?_ rfl
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (hloc y₀),
      nhdsWithin_le_nhds ((hUo y₀).mem_nhds (hxU y₀))] with y hyk hv hyU
    have h1 := hU y₀ y hyU _ (ht y)
    rw [hv, h1.2 k hyk, mul_assoc, hlab y₀ _ _ _ (ht y₀) h1.1 hy₀]
  choose L hL using hconst
  refine ⟨L, fun x j k hj hk => ?_⟩
  rw [← hL k x hk, ← hL j x hj, mul_assoc, hlab x _ _ _ (ht x) hj hk]
