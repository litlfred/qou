import QOU.Transcendental.MathlibExt.LocalSystemSection
import Mathlib.Order.Filter.Germ.Basic
import Mathlib.SetTheory.Cardinal.Basic
import Mathlib.Topology.LocallyConstant.Basic

/-!
# Germs of rigid maps extend over a simply connected space

Let `Y` be simply connected and locally path connected, and let `adm y f` be a property of maps
`f : Y → X` near the point `y`, which depends only on the germ of `f`. Assume two things.

* Uniform extension: each `y` has an open neighbourhood `W y` such that a map that is admissible
  near a point `z` of `W y` agrees near `z` with a map that is admissible at all points of `W y`.
* Unique continuation: two maps that are admissible on a connected open set and agree near one of
  its points agree on the set.

Then each map that is admissible near a point `y₀` agrees near `y₀` with a map `Y → X` that is
admissible everywhere (`exists_admissible_extension`). The example is the local isometries between
homogeneous spaces: the first condition follows from the group action.

Archimedean step: T3 `exists_admissible_extension`
-/

open Topology Filter

/-- **Germs of rigid maps extend over a simply connected space.** -/
theorem exists_admissible_extension {X Y : Type*} [TopologicalSpace Y] [SimplyConnectedSpace Y]
    [LocallyPathConnectedSpace Y] {adm : Y → (Y → X) → Prop}
    (germ : ∀ y f f', f =ᶠ[𝓝 y] f' → adm y f → adm y f')
    (W : Y → Set Y) (hW : ∀ y, IsOpen (W y)) (hy : ∀ y, y ∈ W y)
    (ext : ∀ y, ∀ z ∈ W y, ∀ f, adm z f → ∃ f', (∀ w ∈ W y, adm w f') ∧ f' =ᶠ[𝓝 z] f)
    (hWc : ∀ y, IsPreconnected (W y))
    (uniq : ∀ N : Set Y, IsOpen N → IsPreconnected N → ∀ f f', (∀ w ∈ N, adm w f) →
      (∀ w ∈ N, adm w f') → ∀ z ∈ N, f =ᶠ[𝓝 z] f' → Set.EqOn f f' N)
    (y₀ : Y) (f₀ : Y → X) (h₀ : adm y₀ f₀) :
    ∃ F : Y → X, (∀ y, adm y F) ∧ F =ᶠ[𝓝 y₀] f₀ := by
  let S (y : Y) : Type _ := {g : Germ (𝓝 y) X // ∃ f, adm y f ∧ (f : Germ (𝓝 y) X) = g}
  -- the maps that are admissible on `W i` give a bijection of the stalks at `i` and `x`
  have rep (i x : Y) (hx : x ∈ W i) (s : S x) : ∃ f, (∀ w ∈ W i, adm w f) ∧
      (f : Germ (𝓝 x) X) = s.1 := by
    obtain ⟨-, f, hf, rfl⟩ := s
    obtain ⟨f', h1, h2⟩ := ext i x hx f hf
    exact ⟨f', h1, Germ.coe_eq.mpr h2⟩
  have move (i x z : Y) (hx : x ∈ W i) (hz : z ∈ W i) (f f' : Y → X) (hf : ∀ w ∈ W i, adm w f)
      (hf' : ∀ w ∈ W i, adm w f') (h : (f : Germ (𝓝 x) X) = f') : (f : Germ (𝓝 z) X) = f' :=
    Germ.coe_eq.mpr <| Set.EqOn.eventuallyEq_of_mem
      (uniq _ (hW i) (hWc i) f f' hf hf' x hx (Germ.coe_eq.mp h)) ((hW i).mem_nhds hz)
  have bij (i x : Y) (hx : x ∈ W i) : ∃ φ : S i ≃ S x, ∀ f, (∀ w ∈ W i, adm w f) → ∀ s : S i,
      (f : Germ (𝓝 i) X) = s.1 → (f : Germ (𝓝 x) X) = (φ s).1 := by
    choose r hr hr' using rep i i (hy i)
    let φ (s : S i) : S x := ⟨r s, r s, hr s x hx, rfl⟩
    have hφ : Function.Bijective φ := by
      constructor
      · intro s t h
        have h1 := move i x i hx (hy i) _ _ (hr s) (hr t) (congrArg Subtype.val h)
        exact Subtype.ext ((hr' s).symm.trans (h1.trans (hr' t)))
      · intro t
        obtain ⟨f, h1, h2⟩ := rep i x hx t
        let s : S i := ⟨f, f, h1 i (hy i), rfl⟩
        exact ⟨s, Subtype.ext ((move i i x (hy i) hx _ _ (hr s) h1 (hr' s)).trans h2)⟩
    exact ⟨Equiv.ofBijective φ hφ, fun f hf s hs =>
      move i i x (hy i) hx _ _ hf (hr s) (hs.trans (hr' s).symm)⟩
  -- so all stalks have the same cardinality
  have card (y : Y) : Nonempty (S y₀ ≃ S y) := by
    have h1 : IsLocallyConstant fun y => Cardinal.mk (S y) :=
      (IsLocallyConstant.iff_eventually_eq _).mpr fun i => by
        filter_upwards [(hW i).mem_nhds (hy i)] with x hx
        obtain ⟨φ, -⟩ := bij i x hx
        exact (Cardinal.mk_congr φ).symm
    exact Cardinal.eq.mp (h1.apply_eq_of_preconnectedSpace y₀ y)
  have triv (i x : Y) : ∃ ψ : S y₀ ≃ S x, x ∈ W i → ∀ f, (∀ w ∈ W i, adm w f) → ∀ v,
      (f : Germ (𝓝 i) X) = ((card i).some v).1 → (f : Germ (𝓝 x) X) = (ψ v).1 := by
    by_cases hx : x ∈ W i
    · obtain ⟨φ, hφ⟩ := bij i x hx
      exact ⟨(card i).some.trans φ, fun _ f hf v hv => hφ f hf _ hv⟩
    · exact ⟨(card x).some, fun h => absurd h hx⟩
  choose e he using triv
  -- the transition maps are locally constant, by unique continuation
  have loc (i j x : Y) (hi : x ∈ W i) (hj : x ∈ W j) : ∀ᶠ y in 𝓝 x, ∀ v,
      (e j y).symm (e i y v) = (e j x).symm (e i x v) := by
    obtain ⟨N, hN, hNo, hxN, hNc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      inferInstance x (W i ∩ W j) (((hW i).inter (hW j)).mem_nhds ⟨hi, hj⟩)
    filter_upwards [hNo.mem_nhds hxN] with y hyN v
    rw [Equiv.symm_apply_eq]
    obtain ⟨f, hf, hf'⟩ := rep i i (hy i) ((card i).some v)
    obtain ⟨g, hg, hg'⟩ := rep j j (hy j) ((card j).some ((e j x).symm (e i x v)))
    have h1 := he i x hi f hf v hf'
    have h2 := he j x hj g hg _ hg'
    rw [Equiv.apply_symm_apply, ← h1] at h2
    have h3 := uniq N hNo hNc.isPreconnected f g (fun w hw => hf w (hN hw).1)
      (fun w hw => hg w (hN hw).2) x hxN (Germ.coe_eq.mp h2.symm)
    apply Subtype.ext
    rw [← he i y (hN hyN).1 f hf v hf', ← he j y (hN hyN).2 g hg _ hg']
    exact Germ.coe_eq.mpr (h3.eventuallyEq_of_mem (hNo.mem_nhds hyN))
  obtain ⟨s, hs₀, hs⟩ := exists_section_of_localSystem W hW id hy e loc y₀
    ⟨(f₀ : Germ (𝓝 y₀) X), f₀, h₀, rfl⟩
  -- the map takes at each point the value of the chosen germ
  choose g hg using fun y => rep y y (hy y) (s y)
  have key (i : Y) : ∃ f, adm i f ∧ (f : Germ (𝓝 i) X) = (s i).1 ∧
      (fun y => g y y) =ᶠ[𝓝 i] f := by
    obtain ⟨f, hf, hf'⟩ := rep i i (hy i) ((card i).some ((e i i).symm (s i)))
    refine ⟨f, hf i (hy i), ?_, ?_⟩
    · rw [he i i (hy i) f hf _ hf', Equiv.apply_symm_apply]
    · filter_upwards [hs i i (hy i), (hW i).mem_nhds (hy i)] with y h1 h2
      have h3 := he i y h2 f hf _ hf'
      rw [← h1, Equiv.apply_symm_apply] at h3
      exact (Germ.coe_eq.mp ((hg y).2.trans h3.symm)).eq_of_nhds
  refine ⟨fun y => g y y, fun y => ?_, ?_⟩
  · obtain ⟨f, h1, -, h2⟩ := key y
    exact germ y f _ h2.symm h1
  · obtain ⟨f, -, h1, h2⟩ := key y₀
    rw [hs₀] at h1
    exact h2.trans (Germ.coe_eq.mp h1)
