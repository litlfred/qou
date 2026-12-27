import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.EdgeSignPiece

/-!
# Pieces of a curve and their crossings: `MCross.piece`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 MCross.piece
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section pieces

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The crossings of a piece. -/
theorem MCross.piece {μ : ThreeForm I M} {G : ℂ → M} {b : ℝ → M} {X : Finset (ℂ × ℝ)}
    (h : MCross μ G b 1 X) {u v : ℝ} (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1)
    (hu' : ∀ p ∈ X, p.2 ≠ u) (hv' : ∀ p ∈ X, p.2 ≠ v) :
    ∃ Y, MCross μ G (piece b u v) 1 Y ∧ mSum μ G (piece b u v) Y =
      ∑ p ∈ X with u < p.2 ∧ p.2 < v, (edgeSign μ G b p.1 p.2 : ℤ) := by
  have hvu : 0 < v - u := sub_pos.2 huv
  let f : ℂ × ℝ → ℂ × ℝ := fun p => (p.1, (p.2 - u) / (v - u))
  have hback : ∀ t, u + (t - u) / (v - u) * (v - u) = t := fun t => by
    rw [div_mul_cancel₀ _ hvu.ne']; ring
  have hf : Function.Injective f := fun p q hpq => by
    have h1 := congrArg Prod.fst hpq
    have h2 := congrArg Prod.snd hpq
    refine Prod.ext h1 ?_
    rw [← hback p.2, ← hback q.2]
    exact congrArg (fun r => u + r * (v - u)) h2
  let X' := X.filter fun p => u < p.2 ∧ p.2 < v
  have hX' : ∀ p ∈ X', p ∈ X ∧ u < p.2 ∧ p.2 < v := fun p hp => Finset.mem_filter.1 hp
  refine ⟨X'.map ⟨f, hf⟩, ⟨fun w hw t ht => ?_, fun p hp => ?_, fun p hp => ?_, fun p hp => ?_⟩, ?_⟩
  · have h1 := piece_mem huv.le ht
    have h2 := h.mem w hw (u + t * (v - u)) ⟨hu.trans h1.1, h1.2.trans hv⟩
    refine h2.trans ⟨fun h3 => ?_, fun h3 => ?_⟩
    · refine Finset.mem_map.2 ⟨_, Finset.mem_filter.2 ⟨h3, lt_of_le_of_ne h1.1 (hu' _ h3).symm,
        lt_of_le_of_ne h1.2 (hv' _ h3)⟩, ?_⟩
      refine Prod.ext rfl ?_
      change (u + t * (v - u) - u) / (v - u) = t
      field_simp; ring
    · obtain ⟨p, hp, h4⟩ := Finset.mem_map.1 h3
      have h5 : p.1 = w := congrArg Prod.fst h4
      have h6 : (p.2 - u) / (v - u) = t := congrArg Prod.snd h4
      have h7 : p = (w, u + t * (v - u)) := Prod.ext h5 (by rw [← h6, hback])
      exact h7 ▸ (hX' p hp).1
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_map.1 hp
    obtain ⟨h1, h2, h3⟩ := hX' q hq
    exact ⟨(h.inner q h1).1, div_pos (sub_pos.2 h2) hvu, (div_lt_one hvu).2 (by linarith)⟩
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_map.1 hp
    refine (mdiff_piece ?_).1
    change MDifferentiableAt 𝓘(ℝ, ℝ) I b (u + (q.2 - u) / (v - u) * (v - u))
    rw [hback]; exact h.diff q (hX' q hq).1
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_map.1 hp
    have h1 := h.diff q (hX' q hq).1
    rw [← hback q.2] at h1
    change edgeSign μ G (KhesinClosed.piece b u v) q.1 ((q.2 - u) / (v - u)) ≠ 0
    rw [edgeSign_piece huv h1, hback]
    exact h.sign q (hX' q hq).1
  · rw [mSum, Finset.sum_map]
    refine Finset.sum_congr rfl fun q hq => ?_
    have h1 := h.diff q (hX' q hq).1
    rw [← hback q.2] at h1
    change (edgeSign μ G (KhesinClosed.piece b u v) q.1 ((q.2 - u) / (v - u)) : ℤ) = _
    rw [edgeSign_piece huv h1, hback]

end pieces

end MathlibExt.KhesinClosed
