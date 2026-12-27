# Generations: the weak-label premise

Date 2026-12-26. Thread "Derive generations, chirality and mixing". This follows
`docs/audits/2026-12-26-generations-colour-character-premise.md` (PR #19871). No measured value enters.
Owner tap 2026-12-26 16:26:15Z: "Yes, name it; audit-note PR".

## Literature
The S₅ character table (Fulton–Harris, *Representation Theory*, §3.1) and Farb–Margalit, *Primer on Mapping
Class Groups*, §1.3 (a separating curve is null-homologous), as in the earlier audit.

## Setting
`prop:three-generations-even-ladder` needs each component Kᵢ of the lepton link T(2,2k) to be
null-homologous on Σ₄. PR #19871 reduced this to the trivial-character clause: an odd colour permutation
fixes the class [Kᵢ]. Colour data cannot supply that clause (`no_equivariant_weight_map`).

## Weak labels
Label K₀, K₁ by the two weak Bring slots 0, 1. Colour H₀ = ⟨(23),(34)⟩ fixes both slots
(`gen_fix_weak_iff`, #19405). Axiom 5's isomorphism ε : Λ²V ≅ 𝟙 pairs the two strands as e₀ ∧ e₁. So in
the antisymmetric channel the strands carry different weak weights, and as a representation of the
weak-pair stabiliser S₃ × S₂ the channel is 1 ⊠ sgn₂.

## Result (exact character computation)
With H₁(Σ₄) ≅ 2·(W⊗sgn):
- W⊗sgn restricted to S₃ × S₂ is (sgn⊠sgn) ⊕ (std⊠sgn) ⊕ (sgn⊠1). The multiplicity of 1 ⊠ sgn₂ is 0,
  and so is the colour-fixed part (that is #13467).
- So **every S₃ × S₂-equivariant map from the Λ²V channel to H₁(Σ₄) is zero.** If the class of each
  lepton component is an equivariant function of its weak label, the classes vanish and k ≤ 3. The
  Seifert-surface invariance premise of the earlier analysis is not needed.
- For contrast, in the untwisted action (W) the multiplicity is 1. The sign twist on H₁ is what forces
  the zero.
- The Bring coordinates do not tie the labels to loops: the loci x₀ = x₁ and xᵢ = 0 meet the curve Σ₄
  in points, so they give no canonical S₃ × S₂-invariant pair of loops.

## Named premise
**Colour acts on the lepton components through their weak labels.** This is the premise of the generation
theorem, recorded as a status author note on the block. The statement does not change.
