/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.PuncturedLebesgue

/-!
# The small simplices at the vertices

A simplex of a fine barycentric subdivision of `Δⁿ` either contains no vertex of `Δⁿ`, or all its points are near one
vertex.

Archimedean step: T3 exists_corner
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.PuncturedChains

open Finsupp Set Topology MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.LabelledSubdivision
  MathlibExt.SmallSingularChains

/-- The maps to `Δⁿ` that miss the vertices or stay near one vertex. -/
def corner (n : ℕ) (e : ℝ) : Sieve (lab (Δ n)) where
  P {a} σ := (∀ (t : Δ a) (j : Fin (n + 1)), (((show Δ a → Δ n from σ) t).1 j : ℝ) ≠ 1) ∨
    ∃ w : Fin (n + 1), ∀ t : Δ a, 1 - e < (((show Δ a → Δ n from σ) t).1 w : ℝ)
  act_mem w _ h := h.imp (fun h t => h (lin w t)) fun ⟨j, h⟩ => ⟨j, fun t => h (lin w t)⟩

theorem exists_corner (R : Type) [CommRing R] (n : ℕ) {e : ℝ} (he : 0 < e) :
    ∃ r₀, ∀ r ≥ r₀, ∀ v ∈ (((ConeSubdivisionChains.S (k := R) (bΔ n) n) ^ r) (single (vert n) 1)).support,
      (∀ t (j : Fin (n + 1)), ((lin v t).1 j : ℝ) ≠ 1) ∨ ∃ w : Fin (n + 1), ∀ t, 1 - e < ((lin v t).1 w : ℝ) := by
  have hc : ∀ k : Fin (n + 1), Continuous fun s : Δ n => ((s.1 k : NNReal) : ℝ) := fun k =>
    NNReal.continuous_coe.comp ((continuous_apply k).comp continuous_subtype_val)
  have hloc : (loc (corner n e)).P (n := n) (fun t : Δ n => t) := by
    intro t
    by_cases h : ∀ k : Fin (n + 1), (t.1 k : ℝ) ≠ 1
    · refine ⟨{s | ∀ k : Fin (n + 1), (s.1 k : ℝ) ≠ 1}, ?_, fun a w hw => .inl fun s => hw ⟨s, rfl⟩⟩
      have : {s : Δ n | ∀ k : Fin (n + 1), (s.1 k : ℝ) ≠ 1} = ⋂ k : Fin (n + 1), {s | (s.1 k : ℝ) ≠ 1} := by ext; simp
      rw [this]
      exact (isOpen_iInter_of_finite fun k => isOpen_ne_fun (hc k) continuous_const).mem_nhds (mem_iInter.2 h)
    · push_neg at h
      obtain ⟨v, hv⟩ := h
      exact ⟨{s | 1 - e < (s.1 v : ℝ)},
        (isOpen_lt continuous_const (hc v)).mem_nhds (by show 1 - e < _; rw [hv]; linarith),
        fun a w hw => .inr ⟨v, fun s => hw ⟨s, rfl⟩⟩⟩
  obtain ⟨r₀, h⟩ := exists_leb _ hloc
  exact ⟨r₀, fun r hr v hv => (h.mono hr) n v (diam_le_of_mem_support n r hv)⟩

end MathlibExt.PuncturedChains

end
