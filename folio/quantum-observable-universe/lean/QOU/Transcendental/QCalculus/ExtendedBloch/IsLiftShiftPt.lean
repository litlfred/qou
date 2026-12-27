import QOU.Transcendental.QCalculus.ExtendedBloch.Propagate
import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.RogersLPentagon

/-!
# The five-term relation over the upper half plane, and its lifts

`FTplus x y` says that all five arguments lie in the upper half plane. By (the direction we
need of) Neumann's Lemma 2.1 such an `x` is `α + βy` with `α, β > 0` and `α + β < 1`. Moving
`y` down to a point of `(0,1)` with `α, β` fixed keeps the configuration in `FTplus` and ends
at a real configuration `0 < y < x < 1`, where the five-term relation is Abel's. This gives
the relation at the base points `(xᵢ; 0, 0)`, and the lifted relation follows by continuation.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- All five arguments lie in the upper half plane. -/
def FTplus (x y : ℂ) : Prop := Good x y ∧ ∀ i, 0 < (five x y i).im

/-- The point `(z; 0, 0)`, with principal logarithms. -/
noncomputable def zeroPt (z : ℂ) : ℂ × ℂ × ℂ := (z, log z, -log (1 - z))

/-- The 5-tuple `(x₀; 0, 0), …, (x₄; 0, 0)`. -/
noncomputable def zeroLift (x y : ℂ) : Fin 5 → ℂ × ℂ × ℂ := fun i => zeroPt (five x y i)

/-- The covering transformation of the cover by `(p, q)`. -/
noncomputable def shiftPt (p q : ℤ) (w : ℂ × ℂ × ℂ) : ℂ × ℂ × ℂ :=
  (w.1, w.2.1 + p * (Real.pi * I), w.2.2 + q * (Real.pi * I))

/-- The action of `(ℤ × ℤ)⁵` on 5-tuples. -/
noncomputable def shift (p q : Fin 5 → ℤ) (W : Fin 5 → ℂ × ℂ × ℂ) : Fin 5 → ℂ × ℂ × ℂ :=
  fun i => shiftPt (p i) (q i) (W i)

/-- Neumann's subgroup `V ⊂ (ℤ × ℤ)⁵`. -/
def InV (p q : Fin 5 → ℤ) : Prop :=
  p 2 = p 1 - p 0 ∧ p 3 = p 1 - p 0 + q 1 - q 0 ∧ q 3 = q 2 - q 1 ∧ p 4 = q 1 - q 0 ∧
    q 4 = q 2 - q 1 - p 0

theorem isLift_shiftPt {w : ℂ × ℂ × ℂ} (h : IsLift w) (p q : ℤ) : IsLift (shiftPt p q w) := by
  obtain ⟨h0, h1, ⟨m, hm⟩, n, hn⟩ := h
  refine ⟨h0, h1, ⟨m + p, ?_⟩, n + q, ?_⟩
  · simp only [shiftPt, hm]; push_cast; ring
  · simp only [shiftPt, hn]; push_cast; ring

end ExtendedBloch
