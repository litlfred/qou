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

## What the core says about the colour action, and N34

- The core gives two volume forms: `Λ³W ≅ 𝟙` (`def:flavoured-quantum-observable-universe`) and
  `Λ²V ≅ 𝟙` (the SU(2) fibre). The colour group acts on `5 = W ⊕ V` as `SL(W) × 1`, and the weak
  group as `1 × SL(V)`. That is the product structure of the gauge datum.
- A Weyl element of `SL(W)` is a class in `N(T)/T`. Its lift to `SL(W)` is a **signed**
  permutation: an odd colour permutation takes the sign −1 on the three colour slots, with
  `sign σ · (−1)³ = 1` (`odd_colour_lift_det_one`). On `V` it is the identity, so
  `det = 1` on `5` and **N34 (`Λ⁵(W ⊕ V) ≅ 𝟙`) holds for these lifts**.
- The signs are torus elements, which do not act on Bring's coordinates (a sign flip of three
  coordinates does not preserve `∑ xᵢ = 0`). So Bring's S₅ sees only the Weyl image. That image
  fixes the weak slots, which is `H₀` (`gen_fix_weak_iff`).
- `H₁` is also the Weyl image of lifts inside `SL(W) × SL(V)`: an odd colour lift paired with
  the weak Weyl element. But it moves a weak slot, so it is not the Weyl group of any subgroup
  acting trivially on `V`.

**So the tension dissolves.** The earlier "plain permutation" reading applied `Λ⁵` to Weyl
images, but `Λ⁵` constrains the lifts, and the signed lifts satisfy it with the point-stabiliser
image. Given the slot assignment (Bring's coordinates are the weights of `5`) and the product
structure (colour acts trivially on `V`), the definitions give `H₀`, and #13467's remaining premise
holds.

What remains a premise: (i) the slot assignment, the framework's conditional definition, and
(ii) that Bring's S₅ acts as the Weyl group `W(SL₅)` on those weights. Neither is new.

## Test against the naming ruling (level 4 = colour)

The level-4 reading gives colour the SU(3)₁ data with `Λ³W ≅ 𝟙`, so colour is `SL(W)`. That is
exactly the input used above. It is consistent with `H₀`.
