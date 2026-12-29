import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler
import QOU.Transcendental.MathlibExt.SimplyConnectedCover
import QOU.Transcendental.MathlibExt.NonvanishingPathConnected
import QOU.Transcendental.MathlibExt.ChartSimplyConnected

/-!
# A homogeneous space with a big cell is simply connected

Let a group `G` act transitively on a space `M`, and let `S` be the source of a chart of `M` onto
`ℝ⁶` (`ChartedAction`). Assume that for each `g` the points of the chart that `g` keeps in `S` are
the points where a complex polynomial is not zero. Then `M` is simply connected
(`ChartedAction.simplyConnectedSpace`).

The translates of `S` that contain the base point `o` cover `M`. Each of them is homeomorphic to
`ℝ⁶`, and the intersection of two of them is the set where a complex polynomial is not zero, which
is path connected. So `simplyConnectedSpace_of_cover` applies.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.simplyConnectedSpace`
-/

namespace QOU.Eightfold.ButruilleNK

open Topology Polynomial

/-- **A homogeneous space with a big cell is simply connected**, if the translates of the big cell
are the sets where a complex polynomial is not zero. -/
theorem ChartedAction.simplyConnectedSpace {G M : Type} [Group G] [TopologicalSpace M]
    [MulAction G M] (C : ChartedAction G M) (hT : C.φ.target = Set.univ)
    (sym : ∀ g : G, g • C.o ∈ C.φ.source → g⁻¹ • C.o ∈ C.φ.source)
    {W : Type*} [AddCommGroup W] [Module ℂ W] [TopologicalSpace W] [ContinuousAdd W]
    [ContinuousSMul ℂ W] {e : W → E6} (he : Continuous e) (hs : Function.Surjective e)
    {N : G → W → ℂ} (hN : ∀ g x, g • C.φ.symm (e x) ∈ C.φ.source ↔ N g x ≠ 0)
    (hp : ∀ g u v, ∃ p : ℂ[X], ∀ s : ℂ, N g (u + s • v) = p.eval s)
    (h0 : ∀ g, ∃ x, N g x ≠ 0) : SimplyConnectedSpace M := by
  let mv (g : G) : M ≃ₜ M :=
    { toFun := fun x => g • x
      invFun := fun x => g⁻¹ • x
      left_inv := fun x => inv_smul_smul g x
      right_inv := fun x => smul_inv_smul g x
      continuous_toFun := C.cont g
      continuous_invFun := C.cont g⁻¹ }
  have hc : Continuous fun x => C.φ.symm (e x) :=
    (continuousOn_univ.mp (hT ▸ C.φ.continuousOn_symm)).comp he
  let c (g : {g : G // g • C.o ∈ C.φ.source}) : Set M := {x | g.1 • x ∈ C.φ.source}
  have : Nonempty {g : G // g • C.o ∈ C.φ.source} := ⟨1, by rw [one_smul]; exact C.mem⟩
  refine simplyConnectedSpace_of_cover c (fun g => C.φ.open_source.preimage (C.cont g.1))
    (Set.eq_univ_of_forall fun x => Set.mem_iUnion.mpr ?_) (o := C.o) (fun g => g.2)
    (fun g => ?_) fun g h => ?_
  · obtain ⟨w, hw⟩ := h0 (C.s x)⁻¹
    have h1 := (hN _ w).mpr hw
    let k := C.s (C.φ.symm (e w))
    have hk : k • C.o = C.φ.symm (e w) := C.hs _
    have h2 : k • C.o ∈ C.φ.source := by
      rw [hk]; exact C.φ.map_target (hT ▸ Set.mem_univ _)
    refine ⟨⟨k⁻¹, sym k h2⟩, ?_⟩
    rw [← hk, ← mul_smul] at h1
    have h3 := sym _ h1
    rw [mul_inv_rev, inv_inv, mul_smul, C.hs] at h3
    exact h3
  · have h1 := simplyConnectedSpace_source ((mv g.1).toOpenPartialHomeomorph.trans C.φ)
      (by simp [hT])
    have h2 : ((mv g.1).toOpenPartialHomeomorph.trans C.φ).source = c g := Set.univ_inter _
    rwa [h2] at h1
  · have h1 : c g ∩ c h = (fun x => g.1⁻¹ • C.φ.symm (e x)) '' {x | N (h.1 * g.1⁻¹) x ≠ 0} := by
      ext x
      constructor
      · rintro ⟨k1, k2⟩
        obtain ⟨w, hw⟩ := hs (C.φ (g.1 • x))
        have k3 : C.φ.symm (e w) = g.1 • x := by rw [hw]; exact C.φ.left_inv k1
        refine ⟨w, (hN _ w).mp ?_, ?_⟩
        · rw [k3, mul_smul, inv_smul_smul]; exact k2
        · change g.1⁻¹ • C.φ.symm (e w) = x
          rw [k3, inv_smul_smul]
      · rintro ⟨w, hw, rfl⟩
        have k2 := (hN _ w).mpr hw
        rw [mul_smul] at k2
        refine ⟨?_, k2⟩
        change g.1 • g.1⁻¹ • C.φ.symm (e w) ∈ C.φ.source
        rw [smul_inv_smul]; exact C.φ.map_target (hT ▸ Set.mem_univ _)
    rw [h1]
    exact (isPathConnected_ne_zero (hp _) (h0 _)).image ((C.cont _).comp hc)

end QOU.Eightfold.ButruilleNK
