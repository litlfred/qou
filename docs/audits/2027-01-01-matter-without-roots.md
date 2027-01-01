# Matter crossings without roots of q, and a smaller N71

1 January 2027. No measured value is used. Carl's tap is in `docs/coordination/owner-rulings.md` (21:58 UTC).

## Literature

- On main: `thm:volume-form-root-of-q` (a volume form of degree k gives r^k q = 1), `prop:coherent-strands`, `prop:sm-charge`. None of them says what happens to the roots on the charged strands.
- A web search for the cancellation in this form, two strands of degrees two and three with one q and a line of charge (−2, 3), found no page with it. The mechanism is known in general: the braiding of U_q(sl_n) needs an n-th root of q and that of U_q(gl_n) does not, because the determinant line absorbs it. The classical counterpart is that the matter of the Standard Model sees only the quotient of U(1) × SU(2) × SU(3) by a group of order six. The paper already cites Tong (arXiv 1705.01853) for that group of order six in `rem:sm-gauge-truncation`. The fact on U_q(gl_n) is quoted from general knowledge, and no source was read for it here.

## Matter without roots

**Lean**, over any commutative ring, standard axioms: `QOU/StandardModel/MatterWithoutRoots.lean`.

| Statement | Lean |
|---|---|
| The crossings of W_x and V_y and the full turn between them, in q and κ | `matter_without_roots` |
| The same in the explicit universes, with every hypothesis checked | `matter_without_roots_of_datum` |
| V and W do not see each other, from S0 | `split_transparent` |
| The two scales give back κ and q | `scales_determine` |
| One scale exactly when κ⁵ = q | `one_scale_iff` |
| The line undoes every change of the sixth root exactly for x = ±2, y = 3 modulo 6 | `charges_mod_six` |

What it does not give: κ⁵ = q is not derived, so the premise behind sin²θ = 3/8 stays a premise. The condition modulo 6 is weaker than S1, because (2, 3) passes it.

## N71

| | Before | Now |
|---|---|---|
| F is a doublet of its own | assumed | assumed |
| The q of F | "at q", with its tie to the weak q left open on one page | the q of S0, by coherence with W |
| The direction of F relative to W | open | that of W |

- Coherent means the same crossing ratio t = q². The mirror has 1/t, which differs from t unless t² = 1 (**Lean** `mirror_ratio`).
- The reason is the one for V and W: an antisymmetric pair of W ⊗ F has one exchange factor exactly when the ratios agree (**Lean** `quark_one_phase_iff`, stated for two strands, so F may stand for V).
- This is a choice and not a derivation. N71 stays counted, and the count stays 12.

Pages changed: the N71 row, nuclear isospin, hadron braids, the labelled mass, and the remark on the colour stabiliser. No number changes.
