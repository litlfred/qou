# Preregistration: inter-alpha contact weight from a handedness-split Dirac operator (2D representation)

Committed before any number is computed. Scope (a) unless a single prespecified candidate passes. Nothing wired. No AME value is an input; AME enters only the final comparison.

## Question
PR 12390: the 16O/20Ne excess is inter-alpha contact weight. Model has 21 and 30 inter-quartet edges against 6 and 8 AME contacts (about 3.5 production edges per contact). Can a contact weight be derived from the corpus (no fit) that makes an inter-alpha contact weigh less than a bonded-block junction?

## Literature (first)
Hafstad-Teller 1938 (constant energy per alpha-alpha contact), Wigner 1937 saturation, Brink / Bloch-Brink-Margenau cluster models (weak inter-alpha force because each alpha is a closed SU(4) singlet), Elhatisari et al. lattice alpha-alpha (held, PR 12225). Corpus: junction trace J(a,b) near b_pair for any blocks, 0.548 b_pair after singlet projection (PR 11840 route 1, quartet_junction_weight); 4He residual 1.78 MeV (PR 12335); edge-share rules (PR 12151, 12136).

## Owner direction (2026-12-06 03:09Z, verbatim)
"Dirac operator should split into handedness, preserving and handedness reversing degree lifting. It should be seen in a two-dimensional representation."

## Setup (stated before running)
Two-dimensional representation: the (2,1) block of H_3(q), seminormal, q = proton-pinned q0, sigma_i with (s-q)(s+1/q)=0 and braid relation. Degree-lifting generators: handedness-preserving D_+ = s_0 + s_1 (positive crossings), handedness-reversing D_- = s_0^-1 + s_1^-1 (negative crossings). D = D_+ + D_-. Identity s - s^-1 = h = q - 1/q gives D_+ - D_- = 2h.

## Candidate contact ratios r (fixed now, all reported, none chosen afterwards)
- R1 = |tr D_-| / |tr D_+|
- R2 = ||D_-||_F / ||D_+||_F
- R3 = spectral radius of D_- / that of D_+
- R4 = ||[D_+, D_-]||_F / (||D_+||_F ||D_-||_F)  (non-commutation of the two parts: the part of a contact that does not factor through either handedness)
- R5 = tr(D_+ D_-) / tr(D_+^2 + D_-^2 + D_+ D_-) (cross share of D^2)
Also tested: does D_-^2 or D_+ D_- map the singlet (trivial/sign) sectors to zero (i.e. do the reversing lifts see only the 2D block)? Reported as exact fact.

## Prediction
P1. D_+ and D_- are not proportional, so the split is non-trivial. P2. None of R1..R5 lies in the target window [0.25, 0.45] that would reduce 3.5 edges per contact to about one; I expect at least four fail. P3. If one passes it is a near-miss to a target and is NOT claimed (selection against the target); it would need an independent derivation of why that functional is the contact.

## Bar
Positive only if a candidate fixed above lies in [0.25, 0.45] AND a derivation (not the number) says contact = that functional. Else negative, scope (a). Also test the 2-edge-per-contact reading (r near 0.5) and report.
