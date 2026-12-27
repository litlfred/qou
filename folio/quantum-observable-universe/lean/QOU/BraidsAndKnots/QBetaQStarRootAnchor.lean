import Mathlib.Order.Monotone.Basic

/-!
# The S-channel-zero landmark tracks its anchor: the order-theoretic part

`qstarRootStrictAntiInAnchor` and `qstarRootUniqueInAnchor` say that a root of `Φ(q) = R` of a
strictly decreasing `Φ` is a strictly decreasing, single-valued function of the anchor `R`.
Nothing about the reals is used: the statements hold for any `Φ : α → β` from a linear order
to a preorder. At `α = β = ℝ` they are the statements used for the closed-form shape
`qstarShape` of `QOU.Transcendental.BraidsAndKnots.QBetaQStarClosedFormExclusion`.

Moved out of `QOU/Transcendental/BraidsAndKnots/QBetaQStarClosedFormExclusion.lean`
(strangler ratchet `transcendental-per-theorem`), where they were stated for `Φ : ℝ → ℝ`; the
names and namespace are unchanged.
-/

namespace QOU.BraidKnot.QBetaQStarClosedFormExclusion

variable {α β : Type*} [LinearOrder α] [Preorder β]

/-- **Exclusion invariant (scope-(b)).** If the closed-form shape `Φ` is
strictly decreasing on a set `I` containing the roots, then the
S-channel-zero landmark strictly tracks the experimental anchor:
a strictly larger measured anchor `Φ q₂` gives a strictly smaller root
`q₂`. Hence `q*` is a non-constant function of the measured input
`R = Q_codata/m_e`, i.e. NOT an experiment-independent closed-form
mathematical constant. -/
theorem qstarRootStrictAntiInAnchor
    {Φ : α → β} {I : Set α} (hΦ : StrictAntiOn Φ I)
    {q₁ q₂ : α} (h1 : q₁ ∈ I) (h2 : q₂ ∈ I)
    (hanchor : Φ q₁ < Φ q₂) : q₂ < q₁ :=
  not_le.mp fun hle => hanchor.not_ge (hΦ.antitoneOn h1 h2 hle)

/-- Corollary: the landmark is *uniquely* determined by the anchor — two
roots of the same measured anchor coincide (`StrictAntiOn.injOn`), so `q*` is a well-defined
single-valued function of `Q_codata/m_e`, and by `qstarRootStrictAntiInAnchor` a genuinely
varying one. -/
theorem qstarRootUniqueInAnchor
    {Φ : α → β} {I : Set α} (hΦ : StrictAntiOn Φ I)
    {q₁ q₂ : α} (h1 : q₁ ∈ I) (h2 : q₂ ∈ I)
    (he : Φ q₁ = Φ q₂) : q₁ = q₂ :=
  hΦ.injOn h1 h2 he

end QOU.BraidKnot.QBetaQStarClosedFormExclusion
