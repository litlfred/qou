import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleCrossing.FalseOfTouch
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Tactic.Group
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Components.ExistsCover

/-!
# Components of an open set that is invariant under a reflection group

Archimedean step: T3 `component_eq`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} {cs : CoxeterSystem M W}
variable {X : Type*} [MetricSpace X] [MulAction W X] {l : B → X → ℝ} {c : B → B → ℝ}

namespace IsReflectionAction

/-- If all points of `Ω` in the chamber are joined to each other there, and they touch every wall,
then `Ω` is connected. -/
theorem component_eq (h : IsReflectionAction cs l c)
    [Finite B] [ProperSpace X] {o : X}
    (ho : ∀ i, 0 < l i o) {Ω : Set X} (hinv : ∀ (w : W) (x : X), w • x ∈ Ω ↔ x ∈ Ω)
    (hjoin : ∀ x ∈ Ω ∩ chamber l, ∀ y ∈ Ω ∩ chamber l, JoinedIn (Ω ∩ chamber l) x y)
    (htouch : ∀ i, ∃ t ∈ Ω ∩ chamber l, l i t = 0) {x y : X} (hx : x ∈ Ω) (hy : y ∈ Ω) :
    connectedComponentIn Ω x = connectedComponentIn Ω y := by
  have hc : ∀ w : W, Continuous (fun x : X => w • x) := fun w =>
    (Isometry.of_dist_eq (h.isometry w)).continuous
  have hmap : ∀ (w : W) {x y : X}, JoinedIn Ω x y → JoinedIn Ω (w • x) (w • y) := by
    intro w x y hxy
    refine (hxy.map (hc w).continuousOn).mono ?_
    rintro _ ⟨z, hz, rfl⟩
    exact (hinv w z).2 hz
  have h1 : ∀ w : W, ∀ t ∈ Ω ∩ chamber l, JoinedIn Ω t (w • t) := by
    intro w
    have hw : w ∈ Subgroup.closure (range cs.simple) := by
      rw [cs.subgroup_closure_range_simple]; trivial
    induction hw using Subgroup.closure_induction with
    | mem _ hs =>
      obtain ⟨i, rfl⟩ := hs
      intro t ht
      obtain ⟨t', ht', h2⟩ := htouch i
      have h3 := (hjoin t ht t' ht').mono inter_subset_left
      have h4 := hmap (cs.simple i) h3
      rw [h.fix i t' h2] at h4
      exact h3.trans h4.symm
    | one => intro t ht; rw [one_smul]; exact JoinedIn.refl ht.1
    | mul u v _ _ hu hv =>
      intro t ht
      rw [mul_smul]
      exact (hu t ht).trans (hmap u (hv t ht))
    | inv u _ hu =>
      intro t ht
      have := hmap u⁻¹ (hu t ht)
      rw [inv_smul_smul] at this
      exact this.symm
  obtain ⟨v, hv⟩ := h.exists_smul_mem ho x
  obtain ⟨w, hw⟩ := h.exists_smul_mem ho y
  have hv' : v • x ∈ Ω ∩ chamber l := ⟨(hinv _ _).2 hx, hv⟩
  have hw' : w • y ∈ Ω ∩ chamber l := ⟨(hinv _ _).2 hy, hw⟩
  have h2 := h1 v⁻¹ _ hv'
  have h3 := h1 w⁻¹ _ hw'
  rw [inv_smul_smul] at h2 h3
  have h4 := (h2.symm.trans ((hjoin _ hv' _ hw').mono inter_subset_left)).trans h3
  refine connectedComponentIn_eq ?_
  exact ((isPathConnected_pathComponentIn hx).isConnected.isPreconnected.subset_connectedComponentIn
    (mem_pathComponentIn_self hx) pathComponentIn_subset) h4

end IsReflectionAction

end MathlibExt.CoxeterChamber
