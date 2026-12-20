# Is a bond-dependent Morse range derivable from the corpus? Narrowing note (bean qou-zf3c), 2026-12-19

Written before running anything. Scope (a). Nothing is wired and nothing is run.

## Literature first (corpus)
- `QOU/Nuclear/CrossingStrandBondRange.lean`, `StrandPairBondRange.lean` (PRs 11336, 11342): under the owner-ruled **named hypothesis**
  `CrossingStrandBondRangeHypothesis`, each crossing strand decays as e^(-r/lam); k strands at one separation compose to range lam/k.
  Everything is Conditional on that class, with `lam = lambda-bar_pi` (the nuclear pion length) as an identification, not a derivation.
- `2026-12-05-bond-length-d-not-derived.md`, `2026-12-06-bond-length-strand-yukawa-rs.md`: d = (1 + 1/k) lambda-bar is consistent, not derived;
  the 1/2 in the half-amplitude reading has no derivation; the nucleon-to-pion mass ratio is not derived (absolute mass excised, 2026-08-11).
- Morse series (2026-12-12 to 14 findings) and the Kratzer RESULT (zf3c): omega_e x_e/B_e = (a r_e)^2 observed 2 to 13; any single shape number fails.

## What the corpus gives
1. A **shape class**: an exponential amplitude e^(-r/lam) multiplicative in separation, i.e. a Morse-type (exponential) bond. That matches the
   form the diatomic probes already assume. It gives no value for lam at atomic scale.
2. A **ratio**: contact plus range, r_e = lam(1 + 1/k) with range lam/k, so Morse a = k/lam and a r_e = k + 1 (3 for the pair, k = 2), hence
   omega_e x_e/B_e = (a r_e)^2 = 9, again one number for every bond. Observed 2 to 13: the same defect as Kratzer (3), with a larger constant.

## What it cannot give
- The nuclear class is posed at lam = lambda-bar_pi (fm). The molecular range is of order the Bohr radius a0 = lambda_C/alpha (Angstrom). The corpus has no
  derived link between the two lengths (that is the underived mass ratio), so the class does not fix the molecular range.
- Any bond-dependent range must vary with the atoms (period p-bar, open-shell state; the series showed Si2 and the first p-shell as the outliers). The class has one
  free length and one integer k; it has no slot for the atoms.

## Verdict: gap, written down
**No bond-dependent molecular range is derivable from the corpus today.** The strand-decay class supplies the exponential form and the k-strand rule,
neither of which carries a period or electronic-state dependence. Missing object: a derived link between lam (nuclear) and a0 (atomic), plus an
atom-dependent contact term.

## One post-hoc observation, recorded and not adopted
The q-spiral step per period is U/r with r = sqrt(q+1+1/q) = 1.735. If the range were that step, a r_e would be r + p-bar - 1, giving
(a r_e)^2 of 3.0, 7.5, 14.0 at p-bar 1, 2, 3, which lies near the observed ratios (about 2, 7 to 13, 11) in the Kratzer table. I formed this after reading that table,
it has no derivation (why the range equals the period step is the same unexplained 1/r), and it is one reading among several, so it is a lead
only. Any test needs fresh preregistration on molecules not yet used and must not be built from the table above.

Stopping here as instructed; qou-zf3c stays open on the gap.
