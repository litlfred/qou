import QOU.Transcendental.MathlibExt.Rado.Punctured
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Order.LeftRightNhds

/-!
# A face is the closure of the face minus its corners

Bean `qou-gu23`, gluing step of the Riemann–Hurwitz bridge over Radó (owner card
2026-12-27).

Every point of a face with at least two corners is a limit of points of the face minus its
corners (`simplex_subset_closure_punctured`): a corner `e_v` is the limit, as `ε → 0⁺`, of the
points `(1 - ε) e_v + ε b` on the segment toward the barycentre `b`, which lie in the face
minus its corners (`segment_mem_punctured`). So a lift of the face minus its corners has at
most one continuous extension to the closed face.

Archimedean step: T3 MathlibExt.Rado.simplex_subset_closure_punctured

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set Filter Topology

/-- **A face is the closure of the face minus its corners.** -/
theorem simplex_subset_closure_punctured {V : Type*} [Fintype V] [DecidableEq V] (s : Finset V)
    (hs : 2 ≤ s.card) : simplex s ⊆ closure (punctured s) := by
  intro x hx
  by_cases hp : x ∈ punctured s
  · exact subset_closure hp
  obtain ⟨v, hv, rfl⟩ : x ∈ vertexVec '' (s : Set V) := by
    by_contra h; exact hp ⟨hx, h⟩
  let γ : ℝ → V → ℝ := fun ε => (1 - ε) • vertexVec v + ε • bary s
  have hγ : Continuous γ := by fun_prop
  have hlim : Tendsto γ (𝓝[>] 0) (𝓝 (vertexVec v)) := by
    have := hγ.tendsto 0
    simp only [γ, sub_zero, one_smul, zero_smul, add_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  refine mem_closure_of_tendsto hlim ?_
  filter_upwards [Ioc_mem_nhdsGT (zero_lt_one' ℝ)] with ε hε
  exact segment_mem_punctured s hs hv hε.1 hε.2

end MathlibExt.Rado
