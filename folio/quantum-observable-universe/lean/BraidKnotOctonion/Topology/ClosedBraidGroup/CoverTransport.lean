/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.ClosedBraidGroup.ContinuousMulLeft
import QOU.Transcendental.BraidKnotOctonion.ClosedBraidGroup.ContinuousPt
import QOU.Transcendental.MathlibExt.PathGeneration.PathClosedAll

set_option autoImplicit false

/-!
# Transport of a cocycle along paths

A path from the chart `i` to the chart `j` transports a cocycle `t` to an element of the group: lift the path to the
covering space of `t`, starting with the coordinate `1`, and read the coordinate of the end point
(`CoverCocycle.Transports`).  A path inside one chart transports to `1`, a change of the last chart multiplies by the
transition function, and a composition of paths gives the product.  Homotopic paths have the same transport, because
covering spaces lift homotopies.  Every path has a transport (`CoverCocycle.exists_transports`): it is a composition of
paths that stay in one chart.
-/

namespace MathlibExt

open Topology Set unitInterval Bundle

namespace CoverCocycle

variable {ι X G : Type*} [TopologicalSpace X] [Group G] (C : CoverCocycle ι X G)

/-- `C.Transports i j γ g`: the lift of `γ` from the coordinate `1` in the chart `i` ends at the coordinate
`g` in the chart `j`. -/
def Transports (i j : ι) {x y : X} (γ : Path x y) (g : G) : Prop :=
  ∃ Γ : Path (C.pt i x 1) (C.pt j y g), ∀ t, (Γ t).proj = γ t

variable {C}

/-- A path inside a chart transports to `1`. -/
theorem Transports.of_subset {i : ι} {x y : X} {γ : Path x y} (h : ∀ t, γ t ∈ C.U i) : C.Transports i i γ 1 :=
  ⟨⟨⟨fun t => C.pt i (γ t) 1, C.continuous_pt i 1 γ.continuous h⟩, by simp, by simp⟩, fun _ => rfl⟩

/-- A change of the last chart multiplies the transport by the transition function. -/
theorem Transports.change {i j k : ι} {x y : X} {γ : Path x y} {g : G} (h : C.Transports i j γ g)
    (hj : y ∈ C.U j) (hk : y ∈ C.U k) : C.Transports i k γ (g * C.t j k y) := by
  obtain ⟨Γ, hΓ⟩ := h
  exact ⟨Γ.cast rfl (C.pt_eq hj hk g).symm, hΓ⟩

/-- The transport of a composition is the product of the transports. -/
theorem Transports.trans {i j k : ι} {x y z : X} {γ : Path x y} {δ : Path y z} {g h : G}
    (h1 : C.Transports i j γ g) (h2 : C.Transports j k δ h) : C.Transports i k (γ.trans δ) (g * h) := by
  obtain ⟨Γ, hΓ⟩ := h1
  obtain ⟨Δ, hΔ⟩ := h2
  refine ⟨Γ.trans ((Δ.map (C.continuous_mulLeft g)).cast (by rw [mulLeft_pt, mul_one])
    (by rw [mulLeft_pt])), fun t => ?_⟩
  rw [Path.trans_apply, Path.trans_apply]
  split_ifs
  · exact hΓ _
  · exact hΔ _

/-- The transport of the reversed path is the inverse. -/
theorem Transports.symm {i j : ι} {x y : X} {γ : Path x y} {g : G} (h : C.Transports i j γ g) :
    C.Transports j i γ.symm g⁻¹ := by
  obtain ⟨Γ, hΓ⟩ := h
  exact ⟨(Γ.symm.map (C.continuous_mulLeft g⁻¹)).cast (by rw [mulLeft_pt, inv_mul_cancel])
    (by rw [mulLeft_pt, mul_one]), fun t => hΓ _⟩

/-- Homotopic paths have at most one transport. -/
theorem Transports.eq {i j : ι} {x y : X} {γ γ' : Path x y} {g h : G} (h1 : C.Transports i j γ g)
    (h2 : C.Transports i j γ' h) (hy : y ∈ C.U j) (hh : γ.Homotopic γ') : g = h := by
  obtain ⟨Γ, hΓ⟩ := h1
  obtain ⟨Δ, hΔ⟩ := h2
  have key := C.isCoveringMap.liftPath_apply_one_eq_of_homotopicRel hh (C.pt i x 1) γ.source γ'.source
  have a := (C.isCoveringMap.eq_liftPath_iff (Γ := Γ) (γ := γ.toContinuousMap) (e := C.pt i x 1)
    γ.source).mpr ⟨Γ.continuous, funext hΓ, Γ.source⟩
  have b := (C.isCoveringMap.eq_liftPath_iff (Γ := Δ) (γ := γ'.toContinuousMap) (e := C.pt i x 1)
    γ'.source).mpr ⟨Δ.continuous, funext hΔ, Δ.source⟩
  have e : C.pt j y g = C.pt j y h := by
    rw [← Γ.target, ← Δ.target]
    exact (congrFun a 1).trans (key.trans (congrFun b 1).symm)
  have := congrArg (C.fib j) e
  rwa [C.fib_pt hy, C.fib_pt hy] at this

/-- The transport depends only on the homotopy class of the path. -/
theorem Transports.homotopic {i j : ι} {x y : X} {γ γ' : Path x y} {g : G} (h : C.Transports i j γ g)
    (hh : γ.Homotopic γ') : C.Transports i j γ' g := by
  obtain ⟨Γ, hΓ⟩ := h
  have a := (C.isCoveringMap.eq_liftPath_iff (Γ := Γ) (γ := γ.toContinuousMap) (e := C.pt i x 1)
    γ.source).mpr ⟨Γ.continuous, funext hΓ, Γ.source⟩
  have key := C.isCoveringMap.liftPath_apply_one_eq_of_homotopicRel hh (C.pt i x 1) γ.source γ'.source
  let L := C.isCoveringMap.liftPath γ'.toContinuousMap (C.pt i x 1) γ'.source
  refine ⟨⟨L, C.isCoveringMap.liftPath_zero _ _ _, ?_⟩, fun t =>
    congrFun (C.isCoveringMap.liftPath_lifts γ'.toContinuousMap (C.pt i x 1) γ'.source) t⟩
  rw [← Γ.target]
  exact key.symm.trans (congrFun a 1).symm

variable (C) in
/-- Every path has a transport: it is homotopic to a composition of paths that stay in one chart. -/
theorem exists_transports (i j : ι) {x y : X} (hx : x ∈ C.U i) (hy : y ∈ C.U j) (γ : Path x y) :
    ∃ g, C.Transports i j γ g := by
  have hP : PathClosed fun x y (γ : Path x y) => ∀ i j, x ∈ C.U i → y ∈ C.U j → ∃ g, C.Transports i j γ g := by
    constructor
    · rintro x y γ γ' hh h i j hi hj
      obtain ⟨g, hg⟩ := h i j hi hj
      exact ⟨g, hg.homotopic hh⟩
    · rintro x y z γ γ' h h' i j hi hj
      obtain ⟨g, hg⟩ := h i (C.idx y) hi (C.mem_idx y)
      obtain ⟨g', hg'⟩ := h' (C.idx y) j (C.mem_idx y) hj
      exact ⟨_, hg.trans hg'⟩
  refine hP.all C.U C.isOpen_U (eq_univ_of_forall fun x => mem_iUnion.2 ⟨_, C.mem_idx x⟩) ?_ x y γ i j hx hy
  intro k x y γ hk i j hi hj
  have hk' : ∀ t, γ t ∈ C.U k := fun t => hk ⟨t, rfl⟩
  have hx : x ∈ C.U k := by simpa using hk' 0
  have hy : y ∈ C.U k := by simpa using hk' 1
  have h0 := (Transports.of_subset (C := C) (i := i) (γ := Path.refl x) fun _ => hi).change hi hx
  exact ⟨_, ((h0.trans (Transports.of_subset hk')).homotopic ⟨Path.Homotopy.reflTrans γ⟩).change hy hj⟩

end CoverCocycle
end MathlibExt
