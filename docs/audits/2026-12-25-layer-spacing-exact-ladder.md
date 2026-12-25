# conj:layer-spacing-law against the exact FCC layer ladder (bean qou-cojh)

Date 2026-12-25. Thread "Derive the missing strong binding" (qou-h1e0). Taken on the Dec 25 restart (coordinator's pick
of the recommended option; Carl's earlier card recommended the flat-length test). Lean
`QOU/Nuclear/LayerSpacingExactLadder.lean` (no sorry).

## Literature
- Bohr and Mottelson, Nuclear Structure I (1969) §2-1 and §2-4: oscillator shells 2, 8, 20, 40, 70; spin–orbit
  shells 28, 50, 82, 126 (Mayer, Phys. Rev. 75 (1949) 1969; Haxel, Jensen, Suess, Phys. Rev. 75 (1949) 1766).
- Corpus: docs/audits/2026-12-23-pauli-ladder-spacing-not-fixed.md (ε free; Fermi and layer laws together only at
  w = 0), docs/audits/2026-12-18-ladder-vs-quartet-wigner.md, RESULTS-layer-quantum-ladder.md, RESULTS-ladder-kink.md.

## Proved
- `foldClosure_eq_four_labels`, `layerSize_eq_four_labels`: the conjecture's fold layers are exactly the four-label FCC
  taxicab layers of the corpus (C(n+2,3) and C(n+1,2) per label).
- `within_layer_transfer_free`: in the exact ladder a transfer within one open layer costs nothing.
- `closed_layer_not_quadratic`: at a closed layer the exact cost is ω·D/2 at D = 4, 8; no d gives d·D²/8 at both.
So the asymmetry coefficient a(A) = A·d/8 of the conjecture exists only for the smoothed ladder (`IsAsymCoeff`).

## Tested (preregistered, commit 8901a48283)
RESULTS-layer-signature.md: at matched |N − Z|, steps where the exact ladder costs a level do not overbind more than
free steps (all three predictions missed). Without production's shell term there is no layer signature (p = 0.25);
with it the sign is reversed, because the shell term's spin–orbit closures fall where the oscillator layers are flat.

## Settlement proposed for qou-cojh
- Keep conj:layer-spacing-law as a statement about the smoothed ladder, and say so in its text: its a(A) is the
  coefficient of the layer-averaged ladder, not of the exact layer filling (the exact filling is piecewise linear and
  its fine structure is not seen in the data).
- Its (c₀, w) stays open: the corpus ħω(A) ∝ A^{−1/3} ladder (RESULTS-layer-quantum-ladder.md) is near the radius
  instance (w = 0) but not exactly in the family, since ħω(A_n)(n+2) is not of the form c₀ + (n+2)w.
- The bean can close with this restatement plus the Lean; the value of (c₀, w), equivalently ε of the Dec 23 audit,
  goes to qou-v0gn. The restatement is a paper edit and needs Carl's tap.
