# Preregistration: half-amplitude rule consistency check on the strand-pair range (bean qou-mbfv)
Committed before code. Scope (a), selection-hazard check only. Nothing wired; d = 1.4935 is NOT proposed. Follows PR 12372 (Yukawa r_s).

## Literature first
Half-value (half-density) radius of an exponential profile is r_1/2 = tau ln 2 (Bohr-Mottelson Fermi shape; any e-folding profile). The corpus bond is e^{-r/a} with a = lambda/2 and the single strand e^{-r/lambda}. Held-paper audits: no source for a half rule on a strand.

## Check
The rule "a length equals the half-value radius of a corpus profile" gives r_s = a ln2 for the pair bond. Apply the SAME rule to the other corpus exponential ranges: single strand (tau = 1), pair bond (tau = 1/2), triple-strand bond (tau = 1/3, k'=3), quad (1/4), and the unit-Yukawa fold range a = 1/2. Compare each resulting half-value length x tau ln2 with the corpus-ruled lengths in lambda-bar units: a = 1/2, contact 1, d = 3/2, R_N = 3/4, c_fcc = 0.829 (cell at d=3/2), 1/2 R_cell.

## Predictions (fixed now)
- H1: by construction one match (bond half-value = r_s).
- H2: none of the other half-value lengths (ln2, ln2/3, ln2/4) lands within 3 % of any corpus-ruled length in the list.
- H3: e^{-2a} = 1/e, so the rule is not self-consistent as "a is the half-value of the bond" (a ln2 != a): stated exactly, no number needed beyond ln 2 != 1.
- H4: count of (rule length, corpus length) pairs within 3 % over the full grid is reported against the chance rate from random log-uniform lengths in [0.2, 2].

## Disposition
Expected: the half-amplitude hit is isolated, not supported by any independent corpus length; remains a selection-hazard observation. Not proposed for adoption.
