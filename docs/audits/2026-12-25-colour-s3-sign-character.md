# Which colour S₃ makes colour singlets null-homologous

Date: 2026-12-25. Branch `claude/colour-s3-sign-character-2026-12-25`. Follows #13467
(`ColourSingletNullHomology`). The lead came from the stability epic's character check, which the
generations thread had queued.

## Result (Lean: `QOU/BringsSurface/TwistedColourFixedClasses.lean`)

`H¹(Σ₄; R) ≅ 2·(W ⊗ sgn)` as an S₅-module (`BringH1Standard`, R with 30 a unit). Inside
S₃(colour {2,3,4}) × S₂(weak {0,1}), the subgroups isomorphic to S₃ that project onto colour are
`H₀` (the point stabiliser, ⟨(23),(34)⟩) and `H₁` (twisted, ⟨(23)(01),(34)(01)⟩).

- `H₀`: fixed classes are 0 (#13467).
- `H₁`: the class with model vector (3,3,−2,−2,−2) in one copy is fixed and nonzero
  (`twisted_fixed_class`, `twisted_fixed_ne_zero`). Character count: dimension 2 (cited).
- `nullHomologous_iff_sign_nontrivial`: every `H_ε`-fixed class is 0 ⇔ the generators of `H_ε` are
  odd in S₅ (that is, `H_ε ⊄ A₅`).

Standard axioms only; no sorry.

## Test against the naming ruling (level 4 = colour)

The level-4 reading gives colour the SU(3)₁ data, with `Λ³W ≅ 1`. It says nothing about how the
colour Weyl group S₃ acts on Bring's five coordinates, so it does not choose ε. One related axiom
does point somewhere: N34's unimodularity `Λ⁵(W ⊕ V) ≅ 1` (#19013). If the colour S₃ acts on the
five slots by **plain permutations**, preserving `Λ⁵` forces every element to be even, which is
`H₁`, and then null-homology **fails**. Null-homology needs `H₀`, whose odd elements act on `Λ⁵` by
−1. This is consistent only if a colour transposition acts on the weak slots trivially and the sign
is absorbed elsewhere, for example by the SU(3) lift −P_σ of an odd permutation.

So the remaining premise of #13467 is sharpened to: **the colour S₃ acts on Bring's coordinates as
the point stabiliser, with the sign of S₅ non-trivial on it.** The naming ruling is compatible but
does not decide it, and a plain permutation reading of N34 points the other way. This is an open
question, not a result.
