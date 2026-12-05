# Preregistration: input-alignment averaging (committed before any number)

Owner idea (2026-12-05): outbound ports were averaged over potential outputs, which gave a needed scalar; the same
should be done on the INPUT side where two nucleons' input strands can align in more than one way. Each alignment is a
channel; weights are divided/averaged. Scope (a)/(b). Nothing wired. No Lean. No measured value in any rule; AME and
PR numbers appear only in a comparison column. Exact arithmetic (sympy over Q(q), Fractions); numerals mpmath at the
proton pin q0 = 1.1099785827513808 (string). Zero fitted parameters.

## Geometry (stated before counting; from the corpus, not chosen to hit a target)
Nucleon = 3 strands (Borromean V^3), valence 3 out / 3 in (PR 12113 face-port classes). A bond joins X's three
output ends to Y's three input ends. An alignment is a bijection of the 3 input ends onto the 3 partner ends.

Allowed alignment sets (derived from the geometry, fixed now):
- LONE EDGE (no cell): all bijections S3, N = 6 (rotations 3 + reversals 3 = dihedral D3).
- EDGE IN AN ORIENTED CELL (face): the cell fixes cyclic orientation, so only orientation-preserving: C3, N = 3.
- With orientation reversal of the whole bond (time-reversed partner), counts double: N = 12 (lone), 6 (cell).
Weighting rules (the only two, both fixed now):
- W-uniform: each alignment weight 1/N.
- W-braid: alignment sigma weight q^(2 l(sigma)) / [3]_{q^2}! with l = Coxeter length (crossings to realise it),
  the weight already used in the relabelling average (PR 11852).
Channel classes by closure of sigma: identity (3 loops), transposition (2 components), 3-cycle (1 component, the
full-support / connected channel P_conn).

## Quantities computed (all exact, no search)
Q1 share of each class under each (set, rule): 3 sets x 2 rules x classes {id, transp, 3-cycle, even, odd}.
Q2 cell/lone ratio of each share.
Q3 a "divided" multiplier = 1/N and N (counts) for lone and cell.

## Targets and criterion, fixed before scoring
T1 bond share s: bulk edge 1/2 (PR 12115 rule); lone-edge value implied by 2H unbudgeted = AME + 2.4 % => ~1;
   Stokes lone-edge z_D = 0.6127; candidate min(1, 2/t) (PR 12136); nucleon-thread reading 3/12, 6/12.
T2 pairing size short by ~30 (PR 12123/12132). T3 asymmetry scale (PR 12127) ratio c2*A/b_pair ~ -31.
T4 Q_beta factor 0.8957.
A candidate "hits" a target if within 5 % (relative) of it. Count all (set, rule, class) values and simple ratios
among them (cell/lone, products of two shares) as the trial population N_trials; report hit counts and a null
(random draws from the same value set against random targets of the same magnitudes) so that a hit is not read as
evidence unless it beats the null. Integer counts (3, 6, 12, 27, 64) are tested against T2/T3 the same way.
No parameter, no sweep over N. The derived answer for each target is whatever the fixed geometry gives, including
"none".

## Predictions stated in advance
P1 uniform rotation share of the lone set = 1/2 exactly (3 of 6); cell set = 1 (3 of 3); so cell/lone = 2.
P2 W-braid shares differ from 1/2 by O(q^2-1) and do not land exactly on 1/2 or 1/4.
P3 no count or share in the set reaches ~30 or 0.8957 beyond null level.
Failure of P1 or an unexpected hit is reported as found.

## Addendum A (committed before any number; prompted by PR 12136 data point)
Observed (not mine, comparison only): best edge share ~0.98 lone, ~0.90 in one triangle, ~0.61 bulk (z_D), no single constant.
Question: does the number of allowed alignments change with the number t of cells around an edge, in an order that
matches 0.98 > 0.90 > 0.61? Two fixed rules for N(t), t = 0, 1, 2 (t=2 stands for bulk; FCC edge sits in 2 triangles of a tetra):
- R-orient: t=0 -> S3 (6); t>=1 -> C3 (3). (a cell fixes orientation once.)
- R-pin: each cell pins one strand pair (one fundamental port per bond, PR 11863 valence rule): N(t) = bijections of 3
  fixing t given pairs consistent with a cyclic order: N(0)=6, N(1)=2, N(2)=1.
Share candidates per rule: N(t)/N(0), and 1 - (1 - N(t)/N(0))/2 style is NOT allowed (no free mixing). Only the
ratios N(t)/N(0), and their W-braid analogues (sum of q^(2 l) over allowed set / [3]_{q^2}!), are computed.
Criterion: report whether the sequence over t=0,1,2 is strictly decreasing, and the ratio of consecutive steps; a hit
on the three levels needs each within 5 % of 0.98/0.90/0.61 (scaled so t=0 is 0.98). Prediction: neither rule matches
the levels (pure counts give 1, 1/2, 1/2 or 1, 1/3, 1/6); ordering is monotone for R-pin only.
