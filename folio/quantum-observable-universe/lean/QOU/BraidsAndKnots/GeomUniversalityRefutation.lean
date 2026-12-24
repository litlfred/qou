import QOU.BraidsAndKnots.geom_universality

/-!
# `prop:geom-universality` is inconsistent as stated

Audit of `conj:geom-universality` (2026-11-28). The claim is that `Geom` is the *unique*
functional on knots that is additive under connected sum and normalised by `Geom(○) = 0`,
`Geom(4₁) = Vol(4₁)/ℏ_q²`. Uniqueness fails as soon as there is one more additive knot
invariant vanishing on `○` and `4₁` but not everywhere: adding it to `Geom` gives a second
additive normalised functional.

The knot signature is such an invariant: it is additive under connected sum, `σ(○) = 0`,
`σ(4₁) = 0` (the figure-eight knot is amphichiral), and `σ(3₁) = ±2`
(Rolfsen, *Knots and Links*, §8). Mathlib has no knot signature, so the topological input is
not formalised; the theorem below is the abstract half.

Human-readable statement of `GeomUniversalityContext.false_of_extra_invariant`: *In any
context satisfying the universality field, if `G` is additive and normalised, and `f` is
additive with `f(○) = f(4₁) = 0`, then `f` vanishes on every knot.* So any model in which
such an `f` is nonzero somewhere — the real knots, with `f` the signature — cannot satisfy
the class.
-/

namespace QOU.BraidKnot

/-- In a context satisfying `claim_universality`, every additive invariant vanishing on the
unknot and `4₁` is identically zero (given one additive normalised functional). -/
theorem GeomUniversalityContext.extra_invariant_eq_zero [ctx : GeomUniversalityContext]
    (G : ctx.Knot → ℝ) (hG : ctx.IsAdditive G) (hGn : ctx.IsNormalised G)
    (f : ctx.Knot → ℝ) (hf : ctx.IsAdditive f) (hf0 : f ctx.unknot = 0)
    (hf4 : f ctx.fourOne = 0) (K : ctx.Knot) : f K = 0 := by
  have h1 := ctx.claim_universality G hG hGn
  have h2 := ctx.claim_universality (fun x => G x + f x)
    (by intro K₁ K₂; simp only [hG K₁ K₂, hf K₁ K₂]; ring)
    ⟨by simp [hGn.1, hf0], by simp [hGn.2, hf4]⟩
  have := congrFun (h2.trans h1.symm) K
  simpa using this

/-- Hence a context with such an `f` that is nonzero somewhere is inconsistent. -/
theorem GeomUniversalityContext.false_of_extra_invariant [ctx : GeomUniversalityContext]
    (G : ctx.Knot → ℝ) (hG : ctx.IsAdditive G) (hGn : ctx.IsNormalised G)
    (f : ctx.Knot → ℝ) (hf : ctx.IsAdditive f) (hf0 : f ctx.unknot = 0)
    (hf4 : f ctx.fourOne = 0) (K : ctx.Knot) (hK : f K ≠ 0) : False :=
  hK (ctx.extra_invariant_eq_zero G hG hGn f hf hf0 hf4 K)

end QOU.BraidKnot
