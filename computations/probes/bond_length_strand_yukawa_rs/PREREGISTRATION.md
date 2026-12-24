# Preregistration: does the single-strand Yukawa profile give r_s? (bean qou-mbfv)
Committed before code. Scope (a), probe only, nothing wired, nothing Derived. Follows PR 12372. Comparison values are labelled.

## Disclosure
Before writing this file I computed by hand that the bond half-amplitude reading (strand-pair bond e^{-2r} = 1/2, i.e. r_s = ln2/2 lambda-bar) gives d = 1.493, -0.44 % from 3/2. Y2 below is therefore NOT a blind prediction; the blind part is Y3-Y5.

## Literature first
Yukawa potential e^{-mr}/r with range hbar/(mc) (pion exchange). The corpus bond: strand-pair amplitude e^{-2r/lambda} (a = lambda/2, StrandPairBondRange). Half-value radius of a Yukawa/exponential profile is a standard definition of a "size" (nuclear half-density radius c in the Fermi/Woods-Saxon shape; Bohr-Mottelson). Lindemann: ln 2 is transcendental. Held-paper audits: no source gives a strand tube radius from the Yukawa profile.

## Question
Is there a corpus-natural normalisation N such that r_s is the radius at which a single-strand (or strand-pair) amplitude equals N, and does it give d = 2 r_s/(2 sqrt3 - 3) = 3/2?

## Predictions (fixed now)
- Y1: table over N in {1/2, 1/sqrt2, 1/e, 1/q0, 1/[2]_q0, 1/q0^2, 1/(1+q0), z_D...} for strand amplitude e^{-r} and bond amplitude e^{-2r}, plus the Yukawa form e^{-r}/r = 1 and = 1/2.
- Y2 (disclosed, not blind): bond half-amplitude gives d = 1.4934, within 1 % of 3/2.
- Y3: at that d, the ruled-cell consistency c_eff(3) (fold a = 1/2, proton pin) is within 1.5 % of q0^2, i.e. no worse than d = 3/2 itself (+0.83 %).
- Y4: at most 2 of the table entries land within 1 % of 3/2; the half-amplitude normalisation has no corpus derivation (the factor 1/2 is a convention), so the hit is a selection hazard.
- Y5 (exact): r_s = (ln 2)/2 and d = 2 r_s/(2 sqrt3 - 3) is then a ratio of ln 2 to an algebraic number, hence never exactly 3/2 (Lindemann); so even the best reading replaces d = 3/2 by 1.4934, it does not derive it.

## Disposition
Expected: the Yukawa reading closes numerically at the 0.4 % level for one convention-dependent normalisation, is not derived, and is not exactly 3/2. Report as a candidate reading with its selection hazard.
