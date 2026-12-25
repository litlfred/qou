# v_weak Bring zero-mode premise: selection-hazard count (bean qou-vewd)

Date 2026-12-13. Labels: Selected / Conditional / Derived; negatives scope (a) unless an invariant is cited.

## Literature and corpus first
`docs/audits/2026-11-28-vewd-and-mk-mpi-scorecard-audit.md` records the shipped value (Nv = 262.418169, 246.219644 GeV, -29 ppb)
and that `BringZeroModeScaleIdentification` stays Conditional. The cubic is `ewFixedPoint_iff_cubic`. Outside literature
was not opened (arxiv blocked here); this probe does not need it.

## What was run
`computations/eightfold_way/vweak_bring_zero_mode/` (preregistered first, commit before the probe).
300 variants of the same fixed-point equation: sign s in {-1,+1}, carriers n in {1,2,3,4,6}, genus g in {2..6},
dressing D in {1, [2]/2, [2]}, Habiro term on/off. Exact rationals at the proton-pinned q0 (pi through a certified Machin bracket), every positive cubic root kept as a certified rational cut (width 1e-40; the 60-digit mpmath polyroots run of the preregistration gives identical printed output).
The measured v_weak/m_p enters only at the final comparison.

## Results
- Every variant has a positive root (300 of 300). The shipped variant has exactly one: Nv = 262.418168819231.
- Within 1 sigma (267 ppb): 2 variants, but they are the same number. (n=2,g=2) and (n=3,g=4) give the same zero mode 1/pi
  because n*g/(4(g-1)) = 1 for both. So one distinct variant passes.
- Within 1e-6: 1 distinct. Within 1e-4: 12 variants (about 4 distinct values). Within 1e-3: 80.
- The sign matters at the 9 sigma level: s=+1 misses by +2.3e-6, s=-1 hits at -2.8e-8. Dropping the Habiro term misses by 1.1e-6.
- g=5 (the next integer genus) misses by 7.6e-5.

## Selection hazard
The 300 variants span a window of roughly 2e-3 in relative Nv (80 land inside 1e-3), so a random variant lands inside the 267 ppb
window with probability about 0.02 per variant-value, and one distinct hit among about 60 distinct values is mildly better than
chance, not decisive. The variant grid was my own choice, so this is a count, not a significance level.

## Preregistered prediction
I predicted several variants would pass at 1 sigma because the small terms barely move Nv. That was wrong: the sign and the Habiro term
each move Nv by 1e-6, above the 267 ppb window. The premise is more selective than predicted on the small terms, but the large structure
(T, D, 1/pi) is not tested by this grid, since only D and the zero mode were varied.

## Status
Negative (a) for deriving the premise: this shows selectivity, not derivation. `BringZeroModeScaleIdentification` stays Conditional;
`v_weak` stays Conditional; nothing wired. Bean qou-vewd stays open (reopened under Rule 13a). The open mathematical step remains the
physical coupling law that Nv satisfies this additive fixed point (`su2_coupling_not_selfConsistent`).

## Backups run (standing rule)
Sign flip, other genus, other dressing, no Habiro term: all fail at 1 sigma, listed above.
