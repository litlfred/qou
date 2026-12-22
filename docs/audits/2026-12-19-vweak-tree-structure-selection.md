# v_weak tree structure: selection-hazard count, follow-on to PR 14037 (bean qou-vewd)

Date 2026-12-19. Corpus first: tree T = q[4][6][8] and D = [2]/2 are discharged in `ElectroweakConditionalDischarge.lean`;
this probe only counts how selective the numeric match is. Preregistered in the same directory before running.

## Run
`computations/eightfold_way/vweak_tree_structure/`: T = q^a * product of [k], a in {0,1,2}, 2 to 4 factors from {2,4,6,8,10,12},
D in {1,[2]/2}; sign -1, zero mode 1/pi, Habiro term on. 300 variants, exact sympy (Sturm-sequence root counts, no radicals), proton pin, measured value only at the end.

## Results
- Within 1 sigma (267 ppb): 1 variant, the shipped one (a=1, {4,6,8}, D=[2]/2), deviation -2.767e-8.
- Within 1e-3: 1. Within 1e-2: 3. Within 10%: 11 of 300.
- The prediction (shipped is the only 1 sigma hit, 0 to 2 others at 1e-4) held: 0 others.

## Selection hazard
Variants spread over orders of magnitude in Nv, so a random variant lands inside the 267 ppb window with chance far below 1e-3;
one hit among 300 is a clean count, not a derivation. The grid was my own choice. Combined with PR 14037 (small terms), the
numeric match is selective in both the large structure and the small corrections.

## Status
Selectivity count only. `BringZeroModeScaleIdentification` stays Conditional; `v_weak` stays Conditional; nothing wired.
Bean qou-vewd stays open: the physical coupling law that Nv obeys this additive fixed point is still the missing step.
