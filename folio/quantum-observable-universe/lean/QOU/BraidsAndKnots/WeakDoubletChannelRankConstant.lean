import Mathlib.LinearAlgebra.Trace

/-!
# Channel ranks are integers (algebraic core of the process explanation of rank-naturality)

Scope (a), conditional.  The trace of an idempotent endomorphism on a free finite module is the
rank of its image, a natural number.  Hence if the trace of a family of channel projectors is
*rigid* along a family (hypothesis `hrigid`), rank-naturality (N) at one point of the family
propagates to all.  Why the trace is rigid along a continuous family on a connected parameter space
is an archimedean (intermediate-value) argument; it is NOT included here, to keep this module
basis-free over `Module.End K M` and generic over any commutative ring.  The verified
field/analytic version, with `trace_idempotent_nat`, is kept at
`docs/audits/attachments/2026-12-06-channel-rank-constant-analytic.lean.txt`.
-/

namespace QOU.BraidsAndKnots.WeakDoublet

/-- Rank-naturality along a family of endomorphisms, given rigidity of the channel traces
(`hrigid`): if at one point `x₀` the channel ranks are `s`, `r` with `s + r = n²` and
`s - r = n`, the same holds at every point. -/
theorem rank_naturality_along_family {X K M : Type*} [CommRing K]
    [AddCommGroup M] [Module K M] {n s r : ℕ}
    (Pp Pm : X → Module.End K M)
    (x₀ : X) (hs : LinearMap.trace K M (Pp x₀) = s) (hr : LinearMap.trace K M (Pm x₀) = r)
    (hrigid_p : ∀ x, LinearMap.trace K M (Pp x) = LinearMap.trace K M (Pp x₀))
    (hrigid_m : ∀ x, LinearMap.trace K M (Pm x) = LinearMap.trace K M (Pm x₀))
    (hspan : s + r = n ^ 2) (hsigned : (s : ℤ) - r = n) (x : X) :
    LinearMap.trace K M (Pp x) = s ∧ LinearMap.trace K M (Pm x) = r ∧
      s + r = n ^ 2 ∧ (s : ℤ) - r = n :=
  ⟨(hrigid_p x).trans hs, (hrigid_m x).trans hr, hspan, hsigned⟩

end QOU.BraidsAndKnots.WeakDoublet
