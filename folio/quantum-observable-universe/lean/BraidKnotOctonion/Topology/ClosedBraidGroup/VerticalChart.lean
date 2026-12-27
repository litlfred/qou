/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Convex.Topology
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

set_option autoImplicit false

/-!
# Vertical charts of a complement

Let `L` be a subset of `E × ℝ`, let `N ⊂ E` be convex, and let `h` be a height at which no point over `N` is in `L`.
The vertical chart `vChart L N h` consists of the points over `N` whose vertical way to the height `h` does not meet `L`.
It is contractible: move every point vertically to the height `h`, and then contract the flat copy of `N`.  Hence two
paths in it with the same ends are homotopic in the complement of `L`, and any two of its points are joined.
-/

namespace MathlibExt

open Topology Set unitInterval

variable {E : Type} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E] [ContinuousAdd E] [ContinuousSMul ℝ E]
  (L : Set (E × ℝ)) (N : Set E) (h : ℝ)

/-- The points over `N` from which the vertical way to the height `h` does not meet `L`. -/
def vChart : Set (E × ℝ) := {p | p.1 ∈ N ∧ ∀ s ∈ Icc (0 : ℝ) 1, (p.1, (1 - s) * p.2 + s * h) ∉ L}

variable {L N h}

omit [TopologicalSpace E] [AddCommGroup E] [Module ℝ E] [ContinuousAdd E] [ContinuousSMul ℝ E] in
/-- Membership in a vertical chart, with the vertical way written as an interval of heights. -/
theorem vChart_mem_iff {p : E × ℝ} : p ∈ vChart L N h ↔ p.1 ∈ N ∧ ∀ z ∈ uIcc p.2 h, (p.1, z) ∉ L := by
  refine and_congr_right fun _ => ⟨fun H z hz => ?_, fun H s hs => H _ ?_⟩
  · rw [← segment_eq_uIcc, segment_eq_image] at hz
    obtain ⟨s, hs, rfl⟩ := hz
    simpa using H s hs
  · rw [← segment_eq_uIcc, segment_eq_image]
    exact ⟨s, hs, by simp⟩

/-- Vertical charts over convex sets are contractible. -/
theorem contractible_vChart (hN : Convex ℝ N) (hne : N.Nonempty) (hf : ∀ q ∈ N, (q, h) ∉ L) :
    ContractibleSpace (vChart L N h) := by
  obtain ⟨c, hc⟩ := hne
  rw [contractible_iff_id_nullhomotopic]
  have flat : ∀ q ∈ N, (q, h) ∈ vChart L N h := fun q hq =>
    vChart_mem_iff.2 ⟨hq, fun z hz => by simp at hz; rw [hz]; exact hf q hq⟩
  let f1 : C(vChart L N h, vChart L N h) := ⟨fun p => ⟨(p.1.1, h), flat _ p.2.1⟩, by fun_prop⟩
  have m1 : ∀ z : I × vChart L N h, (z.2.1.1, (1 - z.1.1) * z.2.1.2 + z.1.1 * h) ∈ vChart L N h := fun z => by
    have hz := vChart_mem_iff.1 z.2.2
    refine vChart_mem_iff.2 ⟨hz.1, fun y hy => hz.2 y (uIcc_subset_uIcc_right ?_ hy)⟩
    rw [← segment_eq_uIcc, segment_eq_image]
    exact ⟨z.1.1, z.1.2, by simp⟩
  have m2 : ∀ z : I × vChart L N h, ((1 - z.1.1) • z.2.1.1 + z.1.1 • c, h) ∈ vChart L N h := fun z =>
    flat _ (hN z.2.2.1 hc (by linarith [z.1.2.2]) z.1.2.1 (by ring))
  refine ⟨⟨(c, h), flat c hc⟩, ContinuousMap.Homotopic.trans (g := f1)
    ⟨⟨⟨fun z => ⟨_, m1 z⟩, .subtype_mk (by fun_prop) _⟩, ?_, ?_⟩⟩
    ⟨⟨⟨fun z => ⟨_, m2 z⟩, .subtype_mk (by fun_prop) _⟩, ?_, ?_⟩⟩⟩
  · intro p; ext <;> simp
  · intro p; ext <;> simp [f1]
  · intro p; ext <;> simp [f1]
  · intro p; ext <;> simp

/-- Two paths in a vertical chart with the same ends are homotopic outside `L`. -/
theorem homotopic_of_vChart (hN : Convex ℝ N) (hf : ∀ q ∈ N, (q, h) ∉ L) {x y : {p : E × ℝ // p ∉ L}}
    {γ δ : Path x y} (h1 : ∀ t, (γ t).1 ∈ vChart L N h) (h2 : ∀ t, (δ t).1 ∈ vChart L N h) : γ.Homotopic δ := by
  have hx : x.1 ∈ vChart L N h := by simpa using h1 0
  have hy : y.1 ∈ vChart L N h := by simpa using h1 1
  haveI := contractible_vChart hN ⟨_, hx.1⟩ hf
  let j : C(vChart L N h, {p : E × ℝ // p ∉ L}) :=
    ⟨fun p => ⟨p.1, by have := (vChart_mem_iff.1 p.2).2 p.1.2 left_mem_uIcc; exact this⟩, by fun_prop⟩
  let γ' : Path (⟨x.1, hx⟩ : vChart L N h) ⟨y.1, hy⟩ := ⟨⟨fun t => ⟨(γ t).1, h1 t⟩, by fun_prop⟩, by simp, by simp⟩
  let δ' : Path (⟨x.1, hx⟩ : vChart L N h) ⟨y.1, hy⟩ := ⟨⟨fun t => ⟨(δ t).1, h2 t⟩, by fun_prop⟩, by simp, by simp⟩
  exact (SimplyConnectedSpace.paths_homotopic γ' δ').map j

/-- Two points of a vertical chart are joined in it. -/
theorem exists_path_vChart (hN : Convex ℝ N) (hf : ∀ q ∈ N, (q, h) ∉ L) {x y : {p : E × ℝ // p ∉ L}}
    (hx : x.1 ∈ vChart L N h) (hy : y.1 ∈ vChart L N h) : ∃ γ : Path x y, ∀ t, (γ t).1 ∈ vChart L N h := by
  haveI := contractible_vChart hN ⟨_, hx.1⟩ hf
  let j : C(vChart L N h, {p : E × ℝ // p ∉ L}) :=
    ⟨fun p => ⟨p.1, by have := (vChart_mem_iff.1 p.2).2 p.1.2 left_mem_uIcc; exact this⟩, by fun_prop⟩
  obtain ⟨γ⟩ := PathConnectedSpace.joined (⟨x.1, hx⟩ : vChart L N h) ⟨y.1, hy⟩
  exact ⟨γ.map j.continuous, fun t => (γ t).2⟩

end MathlibExt
