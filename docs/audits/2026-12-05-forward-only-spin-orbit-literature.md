# Literature pass: does spin-orbit coupling act in one direction only, and is the 1/2 the Thomas half? (2026-12-05)

Scope (a) literature note. Nothing wired. Issue 12124, PR 12145. Companion to docs/audits/2026-12-05-forward-only-ilp.md and ...-forward-only-h4-h5-and-cost-sign.md.
Method: web search plus fetch of the pages named below; the corpus library has no ingested paper on Thomas precession (grep of library/*/sections found none; audit docs mention Thomas only in unrelated Stokes contexts). "Read" below means the fetched page text; where a fetch covered only part of a paper, that is stated.

## The Thomas half, first
Thomas precession is the classical origin of the factor 1/2 in the hydrogen spin-orbit term, E = (g/4m^2c^2)(1/r)(dV/dr) s.L. The naive magnetic-moment coupling gives twice that; the Thomas rotation of the rest frame halves it. Dirac's equation yields the halved coefficient directly in its nonrelativistic reduction, with no separate Thomas input (Hnizdo-type derivations and arXiv:1909.07333 reduce the Dirac equation to -(e/2m^2c^2) S.(E x p), the 1/2 already inside the coefficient; that page treats the Darwin term as separate and notes the Thomas explanation is the traditional one, which it questions). arXiv:1506.07239 (Origin of the Spin-Orbit Interaction) argues the 1/2 is explained by Dirac's equation and by a radial-force argument in the nucleus rest frame, not by Thomas precession; it treats only a point Coulomb nucleus and says nothing about nuclear scalar or vector potentials.

**Does it apply to our 1/2? Not as a new factor, on what I can show.** The Thomas half is part of the exact Dirac reduction, so it multiplies the whole spin-orbit term and is already inside the exact Dirac algebra we computed (l.s / hbar Omega = -2, q independent). Our factor is a ratio between two Dirac-reduced numbers, the premise (q0-1)/2 and the corpus two-field coupling q-1, so applying a Thomas half again would double count. One possible exception is untested: if the corpus two-field coupling is the naive (no frame rotation) coefficient and the premise is the Thomas-corrected one, the ratio would be exactly 1/2. I did not find that in the sources, and the two-field operator was derived from the exact Dirac algebra, so I do not claim it. Testing it needs the minimal V,S Dirac reduction compared with the tensor-coupled Dirac oscillator in one derivation; not done.

## What the other sources fix
| Source | What it gives | What it does not |
|---|---|---|
| Liang, Meng, Zhou, "Hidden pseudospin and spin symmetries..." arXiv:1411.6774 (read, first 100k chars) | RMF spin-orbit term V_SO = (1/M_+^2)(dM_+/dr)(kappa/r) with M_+ = M - (V-S) + eps; driven by d(V-S)/dr, vanishes when d(V-S)/dr = 0; pseudospin counterpart driven by d(V+S)/dr | No factor 1/2 isolated, no one-sided orientation, no Thomas discussion |
| "The Dirac oscillator: an alternative basis for nuclear structure calculations" arXiv:2005.03134 (read, first 100k chars) | Nonrelativistic reduction contains -omega sigma.L, strength tied to omega, no free parameter; kappa<0 levels degenerate | Does not mention Nilsson strength, Thomas, or chirality |
| Mandal et al., arXiv:1509.07500 (abstract page read) | PT-symmetric non-Hermitian Rashba coupling on a Dirac oscillator background, PT phase transition | A condensed-matter 2+1-d setting; says nothing about nuclear l.s or one-sided Reeb coupling |
| Moshinsky-Szczepaniak origin, Dirac oscillator reviews (arXiv:quant-ph/9903073, 1101.3011, found by search, not read) | Listed for the next pass | Unread |
| Pseudospin and the relativistic harmonic oscillator, arXiv:nucl-th/0310071; Relativistic QM arXiv:quant-ph/9908069 (found, not read) | Listed for the next pass | Unread |

## Direct answer to "forward only"
Nothing I read says spin-orbit coupling acts in one time or orientation direction only. In the Dirac framework the coupling is Hermitian and symmetric: the standard spin-orbit term comes from the gradient of V - S with both signs of kappa (j = l +/- 1/2) treated by one operator. One-sided or non-Hermitian couplings appear only in PT-symmetric Rashba-type models, a different setting. I found no source for retarded versus advanced spin-orbit and did not find a nuclear one-sided Reeb term. This is "not found in the surfaces searched", not "does not exist": three searches and four fetches, partial text for two.

## Consequence for the 1/2
The literature supports no forward-only mechanism. The 1/2 stays a reading choice, consistent with the ILP results (backward letters not excluded).
