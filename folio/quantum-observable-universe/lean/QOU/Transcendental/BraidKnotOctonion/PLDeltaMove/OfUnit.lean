import QOU.Transcendental.BraidKnotOctonion.PLDeltaIsotopy
import QOU.Core.PL.PolygonIndex
import Mathlib.Topology.Algebra.Order.Floor

/-!
# `PLDeltaMove`, step 1 of 12: `ofUnit`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ofUnit
-/

set_option autoImplicit false

/-!
# A Δ-move is an ambient isotopy (issue #8902, stage 2, part 6)

This file turns the body of `PLDeltaIsotopy.lean` into an isotopy, and proves the main result
of stage 2's first half, over any real normed space `E`:

* `DeltaEquiv.ambientIsotopic` — **Δ-equivalent polygonal links are ambient isotopic.**
  The isotopy for one Δ-move is a push of the midpoint of the closing edge to the new vertex,
  supported in a convex body around the triangle (`ambientIsotopic_of_delta`).

## What is a THEOREM here

* `OrientedReparam.ofUnit` — a strictly increasing continuous `ψ` with `ψ 0 = 0`, `ψ 1 = 1`
  gives an orientation-preserving reparametrization `t ↦ ⌊t⌋ + ψ (fract t)`.
* `deltaIso` — the isotopy `s ↦ m + push (s • (c - m)) (· - m)` built from the body, with
  `deltaIso_of_not_mem` (it fixes everything outside the interior of the body) and
  `deltaIso_one_left` / `deltaIso_one_right` (at time `1` it maps `[a, m]` onto `[a, c]` and
  `[m, b]` onto `[c, b]`, affinely).
* `DeltaPushProvider Q a b c` — the data a Δ-move needs from an isotopy (supported in a body
  missing the edge rays and the rest of the link, mapping `[a, b]` onto `[a, c] ∪ [c, b]`),
  together with an extra property `Q` of the isotopy.
* `exists_ambientIsotopy_of_delta` — **a Δ-move is realized by any push provider**, and the
  ambient isotopy inherits `Q`.
* `deltaPushProvider_ball` — the push of the ball hull `deltaBody` is a provider (`Q = True`).
* `ambientIsotopic_of_delta`, `Move.ambientIsotopic`, `DeltaEquiv.ambientIsotopic`.

## What is NOT proved here

* The converse (ambient isotopy implies Δ-equivalence). The PL version of this file's result is
  `PLDeltaPoly.lean`.

The polygon index facts (`next_ne_self`, `last_ne_zero`, `exists_prev_last`) now live in
`QOU.Core.PL.PolygonIndex` over any ordered commutative ring (strangler bean `qou-tnz4`).

Archimedean step: T3 exists_ambientIsotopy_of_delta (a Δ-move is realised by an ambient isotopy
of the real space: the comparison of combinatorial Δ-equivalence with topological isotopy).
-/

namespace QOU.MathlibExt.PL

open Set Metric

namespace OrientedReparam

/-- **Reparametrizations from a map of the unit interval.** -/
theorem ofUnit {ψ : ℝ → ℝ} (hc : Continuous ψ) (hm : StrictMono ψ) (h0 : ψ 0 = 0)
    (h1 : ψ 1 = 1) : OrientedReparam (fun t => t + (ψ (Int.fract t) - Int.fract t)) := by
  have e : ∀ x : ℝ, x + (ψ (Int.fract x) - Int.fract x) = ⌊x⌋ + ψ (Int.fract x) := by
    intro x; have := Int.self_sub_fract x; linarith
  refine ⟨?_, ?_, ?_⟩
  · have : Continuous ((fun s => ψ s - s) ∘ Int.fract) :=
      ContinuousOn.comp_fract'' (hc.sub continuous_id).continuousOn (by simp [h0, h1])
    exact continuous_id.add this
  · intro t t' htt'
    simp only [e]
    rcases (Int.floor_mono htt'.le).lt_or_eq with hlt | heq
    · have hlt' : (⌊t⌋ : ℝ) + 1 ≤ ⌊t'⌋ := by exact_mod_cast hlt
      have h1' : ψ (Int.fract t) < 1 := h1 ▸ hm (Int.fract_lt_one t)
      have h0' : 0 ≤ ψ (Int.fract t') := h0 ▸ hm.monotone (Int.fract_nonneg t')
      linarith
    · have : Int.fract t < Int.fract t' := by
        rw [Int.fract, Int.fract, heq]; linarith
      rw [heq]; linarith [hm this]
  · intro t
    simp only [Int.fract_add_one]
    ring
end OrientedReparam
end QOU.MathlibExt.PL
