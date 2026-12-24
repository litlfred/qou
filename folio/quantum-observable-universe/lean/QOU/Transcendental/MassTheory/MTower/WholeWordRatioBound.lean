import QOU.Transcendental.MassTheory.MTower.WholeWordRatioBound.TailLe

/-!
# M_tower front F3d — an all-colour bound on the whole-word binding ratio (F10j(c)): the archimedean step

The algebraic part of this module lives in `QOU.Core.WholeWordRatioBound` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `tail_le` (kept with it, because their statements or proofs are analytic or use it: `tail_nonneg`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `WholeWordRatioBound/`, one
archimedean step each (issue #12834).

Archimedean step: T2 tail_nonneg
-/

namespace QOU.MassTheory.MTower.WholeWordRatioBound

/-- The same tail is nonnegative. -/
theorem tail_nonneg (w g : ℕ → ℝ) (K : ℕ) (hw : ∀ k, 0 ≤ w k) (hg0 : ∀ k, 0 ≤ g k) :
    0 ≤ ∑' k, w (k + K + 1) * g (k + K + 1) :=
  tsum_nonneg fun k => mul_nonneg (hw _) (hg0 _)

end QOU.MassTheory.MTower.WholeWordRatioBound
