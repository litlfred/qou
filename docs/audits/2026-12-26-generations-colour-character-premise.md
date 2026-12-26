# Generations: is the colour-S₃ premise forced?

Date 2026-12-26. Thread "Derive generations, chirality and mixing". Beans `qou-xtcl`, `qou-x4qm`.
Preregistration: `computations/probes/generations_colour_character/PREREGISTRATION.md` (written
before the Lean ran). No measured value enters.

## Question
`prop:three-generations-even-ladder` needs each lepton component to be null-homologous on Σ₄.
On main that premise reduces to two items: (1) the colour S₃ is the point stabiliser
H₀ = ⟨(23),(34)⟩, and (2) a lepton component's class is H₀-fixed with the trivial character.
See #13467 `ColourSingletNullHomology`, #13720 `ColourSingletSignTwisted`, the audit of
2026-12-12, and #19405 `TwistedColourFixedClasses`.

## Literature
- The character table of S₅: W and W⊗sgn are non-isomorphic 4-dimensional irreducibles. They
  differ on a transposition (trace 2 vs −2), so Hom_{S₅}(W, W⊗sgn) = 0 by Schur. This is standard,
  e.g. Fulton–Harris, *Representation Theory*, §3.1.
- Farb–Margalit, *Primer on Mapping Class Groups*, §1.3: a simple closed curve on a closed
  surface separates if and only if it is null-homologous. A primitive class is represented by a
  simple closed curve (§6.2). Both are cited, not formalised.

## Results
**Item 1 is forced** (prediction P1 held, with no new Lean). The N34 row on main carries the
Bring–Weyl clause: S₅ acts on Bring's coordinates as W(SL₅) on the weights of 5 = W ⊕ V. Colour
acts as SL(W) × 1. Under these, the colour Weyl image fixes the weak slots, which is exactly H₀
(`gen_fix_weak_iff`, #19405). The twisted H₁ is the image of lifts in SL(W) × SL(V), so it is not
colour alone.

**Item 2 is not supplied by the colour data** (P2 and P3 held). Lean:
`QOU/BringsSurface/ColourWeightToH1NoGo.lean`, standard axioms only, no sorry.
- `no_equivariant_weight_map`: suppose an R-linear map from the sum-zero vectors of R⁵ (the
  weight space under the Bring–Weyl clause) turns the permutation action into the sign-twisted
  one (the action on H¹(Σ₄) ≅ 2·(W⊗sgn)). Then it is zero once 2 is a unit. It is checked on
  transpositions, which generate S₅. So no colour statement about weights reaches homology
  S₅-equivariantly.
- `singlet_weight_sign`, `singlet_ne_zero`: the colour-singlet weight ε₂+ε₃+ε₄ =
  (−3,−3,2,2,2) is H₀-fixed under permutation. Under the action that H¹ carries, both generators
  negate it. It is a sign-character vector, and the sign character is exactly the case where
  nonzero H₀-classes exist (#13720).

**Item 2 is free.** None of the colour clauses on main (N34's volume form, Bring–Weyl,
chirality, non-self-duality, clause 4 of the flavoured universe) mentions H₁(Σ₄). So both of the
following satisfy every one of them:
- (a) the lepton classes are 0, which gives the trivial character and three generations;
- (b) a lepton class is a nonzero H₀-sign vector. Such vectors exist by #13720, and a primitive
  one is a simple closed curve. In that case k = 4 is not excluded.
Item 2 is therefore an independent premise. It is equivalent to the statement "an odd colour
permutation maps each lepton component to itself with its orientation preserved".

## Consequence
The generation theorem's premise is now exactly one statement: item 2, the orientation
(trivial-character) clause. Item 1 is derived. No content change is made without Carl's card.
