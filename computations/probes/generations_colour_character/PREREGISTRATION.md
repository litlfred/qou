# Preregistration: is the colour-S₃ premise of the generation theorem forced?

Date 2026-12-26, written before any Lean in this directory is run. Thread "Derive generations,
chirality and mixing". Beans `qou-xtcl`, `qou-x4qm`. No measured value enters.

## Question
`prop:three-generations-even-ladder` needs each lepton link component to be null-homologous on
Σ₄. On main this reduces (#13467, #13720, #19405) to:
1. the colour S₃ acts on Bring's coordinates as the point stabiliser H₀ = ⟨(23),(34)⟩, not the
   twisted H₁ = ⟨(23)(01),(34)(01)⟩;
2. a lepton component's class in H¹(Σ₄; R) ≅ 2·(W⊗sgn) is fixed by H₀ with the trivial character
   (orientation preserved), not the sign character.
Are 1 and 2 forced by the colour data on main, or free?

## Predictions, fixed now
- P1. Item 1 is forced by the N34 Bring–Weyl clause (coordinates = weights of 5 = W ⊕ V) plus
  the product structure (colour acts trivially on V). That is already #19405 `gen_fix_weak_iff`.
  We expect no new Lean is needed for it.
- P2. Item 2 is not forced by the Bring–Weyl clause. The weight space is the S₅-module W,
  while H¹ is W⊗sgn. We predict that every S₅-equivariant R-linear map W → W⊗sgn is zero once 2 is a
  unit, so no colour datum on the weights reaches H¹ equivariantly.
- P3. The colour-singlet weight ε₂+ε₃+ε₄, in sum-zero coordinates proportional to
  (−3,−3,2,2,2), is H₀-fixed in W and transforms by the sign character of H₀ in W⊗sgn.

## Outcomes and what each means
- P2 and P3 hold: record a no-go. The Bring–Weyl clause cannot supply the trivial character, and
  the natural transport of the singlet carries the sign character. Item 2 stays a named premise.
- P2 fails, so a nonzero equivariant map exists: then item 2 may be derivable. Follow up.
Neither outcome changes a content block without Carl's card.
