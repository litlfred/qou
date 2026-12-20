import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.CornerNe
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 9 of 12: `corner_not_sameRay`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 corner_not_sameRay
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Corner
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ} (V : Fin (N + 3) → E)
variable {V}

/-- **The edges at the moving vertex are not parallel.** -/
theorem corner_not_sameRay (hP : (polyOf V).IsSimple) :
    ¬ SameRay ℝ (V (iA N) - V (Fin.last (N + 2))) (V 0 - V (Fin.last (N + 2))) := by
  set a := V (iA N); set v := V (Fin.last (N + 2)); set b := V 0
  have hav : a ≠ v := corner_ne hP iA_ne_last
  have hbv : b ≠ v := corner_ne hP last_ne_zero'.symm
  have hab : a ≠ b := corner_ne hP iA_ne_zero
  intro hs
  obtain ⟨r₁, r₂, h1, h2, he⟩ := hs.exists_pos (sub_ne_zero.mpr hav) (sub_ne_zero.mpr hbv)
  have hadj := corner_adj hP
  rcases le_total r₂ r₁ with h | h
  · -- `a` lies on `[v, b]`
    have ha : a ∈ segment ℝ v b := by
      rw [segment_eq_image']
      refine ⟨r₂ / r₁, ⟨by positivity, (div_le_one h1).mpr h⟩, ?_⟩
      have : a - v = (r₂ / r₁) • (b - v) := by
        rw [div_eq_inv_mul, mul_smul, ← he, smul_smul, inv_mul_cancel₀ h1.ne', one_smul]
      simp only; rw [← this]; abel
    have : a ∈ ({v} : Set E) := hadj ▸ ⟨left_mem_segment ℝ _ _, ha⟩
    exact hav this
  · -- `b` lies on `[a, v]`
    have hb : b ∈ segment ℝ a v := by
      rw [segment_symm, segment_eq_image']
      refine ⟨r₁ / r₂, ⟨by positivity, (div_le_one h2).mpr h⟩, ?_⟩
      have : b - v = (r₁ / r₂) • (a - v) := by
        rw [div_eq_inv_mul, mul_smul, he, smul_smul, inv_mul_cancel₀ h2.ne', one_smul]
      simp only; rw [← this]; abel
    have : b ∈ ({v} : Set E) := hadj ▸ ⟨hb, right_mem_segment ℝ _ _⟩
    exact hbv this

end Corner

/-! ## The conditions near a simple configuration -/

section Near

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The pointwise conditions of `PolygonalLink.reaches_moveLast`, with `RR` the path `b … a`
together with the other components. -/
structure MoveConds (RR : Set E) (a b v w p q : E) : Prop where
  hp : p ∈ openSegment ℝ v b
  hq : q ∈ openSegment ℝ a v
  hcut : convexHull ℝ {q, p, v} ∩ (RR ∪ segment ℝ a q ∪ segment ℝ p b) ⊆ {q, p}
  hwq : w ≠ q
  hwp : w ≠ p
  hwseg : segment ℝ q w ∩ segment ℝ w p ⊆ {w}
  hins : convexHull ℝ {q, p, w} ∩ (RR ∪ segment ℝ a q ∪ segment ℝ p b) ⊆ {q, p}
  hdq : convexHull ℝ {a, w, q} ∩ (RR ∪ segment ℝ w p ∪ segment ℝ p b) ⊆ {a, w}
  hdp : convexHull ℝ {w, b, p} ∩ (RR ∪ segment ℝ a w) ⊆ {w, b}

variable {X : Type*} [TopologicalSpace X] {x₀ : X}

end Near
end QOU.MathlibExt.PL
