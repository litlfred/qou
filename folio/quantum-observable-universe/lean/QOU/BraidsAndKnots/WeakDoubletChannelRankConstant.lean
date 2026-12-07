import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# Channel ranks are integers (algebraic core of the process explanation of rank-naturality)

Scope (a), conditional.  The trace of an idempotent matrix is the rank of its image, a natural
number.  Hence if the trace of a family of channel projectors is *rigid* along a family
(hypothesis `hrigid`), rank-naturality (N) at one point of the family propagates to all.
Why the trace is rigid along a continuous family on a connected parameter space is an
archimedean (intermediate-value) argument; it is NOT included here, to keep this module
generic over any commutative ring.  The verified field/analytic version, with
`trace_idempotent_nat`, is kept at
`docs/audits/attachments/2026-12-06-channel-rank-constant-analytic.lean.txt`.
-/

namespace QOU.BraidsAndKnots.WeakDoublet

/-- Rank-naturality along a family, given rigidity of the channel traces (`hrigid`): if at one
point `x₀` the channel ranks are `s`, `r` with `s + r = n²` and `s - r = n`, the same holds at
every point. -/
theorem rank_naturality_along_family {X K : Type*} [CommRing K] {n s r : ℕ}
    (Pp Pm : X → Matrix (Fin (n ^ 2)) (Fin (n ^ 2)) K)
    (x₀ : X) (hs : Matrix.trace (Pp x₀) = s) (hr : Matrix.trace (Pm x₀) = r)
    (hrigid_p : ∀ x, Matrix.trace (Pp x) = Matrix.trace (Pp x₀))
    (hrigid_m : ∀ x, Matrix.trace (Pm x) = Matrix.trace (Pm x₀))
    (hspan : s + r = n ^ 2) (hsigned : (s : ℤ) - r = n) (x : X) :
    Matrix.trace (Pp x) = s ∧ Matrix.trace (Pm x) = r ∧ s + r = n ^ 2 ∧ (s : ℤ) - r = n :=
  ⟨(hrigid_p x).trans hs, (hrigid_m x).trans hr, hspan, hsigned⟩

end QOU.BraidsAndKnots.WeakDoublet
