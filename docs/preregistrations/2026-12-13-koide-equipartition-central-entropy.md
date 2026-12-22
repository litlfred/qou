# Preregistration: Koide K-b as maximum entropy on the sector centre (2026-12-13)

Written before the Lean below was compiled and before any quark triple was evaluated.

Context: `docs/audits/2026-12-13-muon-and-koide-premises-definition-or-choice.md` splits the Koide
balance into K-a (the generation weight is the open-strand trace; candidate term definition) and K-b
(the root-mass vector u splits its norm evenly between the S₃ singlet and doublet sectors;
conditional premise). Literature: Koide 1983; Foot 1994 (the 45° reading); Sumino 2009 (family gauge
mechanism); Rodejohann–Zhang 2011 (Koide-type ratios for quarks and neutrinos). The corpus has no
derivation of K-b.

## Candidate principle (C-ent)

Let p = ‖P₁u‖²/‖u‖² be the weight that the pure generation state u puts on the singlet sector, so the
doublet gets 1 − p. C-ent says that this two-point distribution on the Schur–Weyl centre has
maximal Shannon entropy.

## Predictions

- **P1 (Lean, ring-first).** K-b, written as 3‖u‖² = 2S², is equivalent to ‖P₁u‖² = ‖P_std u‖², and
  to p = 1/2.
- **P2 (Lean, transcendental).** C-ent is equivalent to p = 1/2 (Mathlib `binEntropy_eq_log_two`),
  so C-ent ⇔ K-b ⇔ Q = 2/3.
- **P3 (comparison only, no fit).** If C-ent applied to every charged triple of the same shape, it
  would give Q = 2/3 for the up-type and down-type quarks too. I predict this fails: Q is above 0.7
  for both quark triples at any common scheme in PDG 2024. If so, C-ent cannot be a universal
  principle. It would need a reason that singles out leptons, and K-b stays a conditional premise.

## What would count against P3

Both quark Q values within 2 % of 2/3 in a common scheme.

## Not tested

Whether a lepton-specific reason exists. Neutrinos (no absolute masses).
