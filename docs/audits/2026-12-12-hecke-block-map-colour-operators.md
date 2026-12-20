# A Hecke-block map for the colour part of operators (T1 of the SM-36 completeness argument), 2026-12-12

Scope (a). Conditional only; nothing wired; no measured value enters. Follows `2026-12-12-sm36-completeness-argument.md` section 10 (PR 13829), which found no corpus map from an operator to a Hecke block. Owner, 2026-12-12: "2 1", i.e. first derive the map from the tower alone (option 2), then the N34-premise version (option 1) as backup. Preregistration (committed first): `computations/probes/sm36_hecke_block_map/PREREGISTRATION.md`.

## Literature first
- Schur-Weyl-Jimbo duality: on V^{(x)n} the commutant of U_q(gl_N) is H_n(q); only shapes with at most N rows occur (Jimbo, Lett. Math. Phys. 11 (1986) 247). So "rank N" and "shapes with at most N rows" are the same statement, and an SU(N) singlet in V^{(x)n} lies in the rectangle block ((n/N)^N).
- Convention D is the Markov trace of the rank-2 twist (Wenzl, Invent. Math. 92 (1988)); corpus `qcd_colour_full_tower/RESULT.md`: D on a colour module is a singular twist with stabiliser U_q(gl_2) x U(1); the U_q(gl_3)-invariant twist is the rank-3 one (z_3).
- Counts of d=6 operators: Henning-Lu-Melia-Murayama arXiv:1512.03433 (84 for one generation, h.c. included), already used in PR 13829.

## Option 2: the map from the tower alone
For an operator with n3 colour triplets and n3b antitriplets, the tower fixes the block with no free choice once W is the fundamental of rank 3 with Lambda^3 W = 1 (N34 clause 2): then antitriplet = Lambda^2 W, two strands. A colour-neutral operator has n = n3 + 2 n3b = 3k strands and lies in the block (k,k,k) (corpus T1/T4, exact at n = 3). That is map M1. Weak doublet lines: two-row blocks only, so no block restriction (section 10, item 1).

**What the tower does not supply** is the step "a block with D-weight zero removes the operator". The corpus states the vanishing for Markov trace weights (`ocneanuWeight_conventionD_eq_zero_of_three_rows`), a property of the trace functional. It states the opposite use for colour: the colour trace is the rank-3 one, `tr_singlet = 1/[3]^3` (N30/N34 audit), and the corpus records that D "puts every colour singlet in its radical" and cannot see colour.

**Result (M1 scored with that inference as a stated premise).** Of the 45 no-derivative operators up to 2d=12, M1 excludes 39: every operator with a coloured field. At d<=4 it excludes the four quark Yukawa terms, which the catalogue itself contains. So M1 contradicts the catalogue it was supposed to select. Negative: with colour in the tower, the D-weight cannot be an operator selector. This is a reductio of the inference, not of the block map.

## Option 1: map conditional on N34 as a premise
Premise N34, antitriplet as the dual line (M2). Then a three-row block is needed only for the epsilon contraction, |n3 - n3b| = 3. Result: M2 excludes exactly the 8 baryon-violating d=6 operators (n3=3 or n3b=3, four each), so 76 of 84 remain. Same as T2. Neither map selects the catalogue's single d=6 class.

## Free data, stated
Whether the antitriplet is two strands (M1, forced by the tower given Lambda^3 W = 1) or a dual line (M2, needs the extra rule that duals do not add strands). And whether zero D-weight excludes an operator at all (no corpus statement). Neither is chosen by what makes the catalogue come out.

## Status
"Convention D selects the catalogue" via T1: not supported in the weak sector (vacuous), and in the colour sector the tower-derived map excludes the Standard Model's own quark terms, while the dual-line map reduces to baryon number. Nothing retired, nothing wired. Probe: `computations/probes/sm36_hecke_block_map/hecke_block_map.py` (adapted from `sm36_completeness/molien_nod.py`; counts are exact integers; the 4+13+14 quark classes by (n3,n3b) are in the output).
