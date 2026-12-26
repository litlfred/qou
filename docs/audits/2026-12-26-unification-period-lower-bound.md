# The electroweak thresholds are outputs, and all four candidate periods fail (bean qou-mr0u)
Date 2026-12-26. Owner card 2026-12-26 16:39Z, option "Yes, also update the paper". Nothing is wired or selected, and no accuracy row changes.

- Lean: `QOU/StandardModel/ThresholdPeriodBound.lean` (0 `sorry`).
- Section 1 numbers: `computations/standard_model/unification_period_lower_bound_probe.py` and its witness.
- Sections 2 and 3 and the two-loop check come from a scratch solver outside the repository, so they are recorded here and used nowhere.
  Its rules were written before the first run. The bound of section 1 was found after that run, so it is post hoc.
- Earlier work: `2026-12-12-weinberg-threshold-inversion.md` (inversion with alpha_U), `2026-12-13-weinberg-period-family-reduction.md` (the four periods).

## 1. All four candidate periods fail (one loop, post hoc idea, proved in Lean)
With one common coupling at M_U, any chain of stages satisfies 3/alpha_EM - 8/alpha_s = sum C_s L_s, with C = 66 + N_H (SM) or
44 + 2N_Phi + 2N_chi + 10N_Delta (left-right). Every content on main has C <= 68, so
    ln(M_U/M_Z)/2pi >= (3/alpha_EM - 8/alpha_s)/68 >= 4.618
at main's own alpha_EM arms and alpha_s bracket 0.1150-0.1167.

| candidate | period | largest alpha_s it allows |
|---|---|---|
| Sweedler | 0.930 | 0.025 |
| genus 4 | 4 | 0.072 |
| [2]^2 | 4.044 | 0.074 |
| [4] (premise P-gen) | 4.110 | 0.077 |

- Two-loop check, single stage only, for [4]: alpha_s = 0.075-0.080. Still far outside.
- Needs neither sin2, nor alpha_U, nor premise U-fam (Sweedler falls without it).
- Escape routes: drop the premise that colour joins at M_U (P-col), or add matter: [4] would need at least 11 light Higgs doublets.
- Without P-col the electroweak-only one-loop period from the W/Z sin2 is 4.043-4.081 (N_H=1, contains [2]^2) or 4.080-4.119
  (N_H=2, contains [4]). That is too coarse to decide, and it is not a selection.

- Scope: one loop; stages are the SM or the left-right model; every coupling of the top stage meets at M_U; continuous matching.
  An SU(4)_C stage (the corpus uses a scale M_4C elsewhere) is not covered. N_chi and N_Delta count D-parity pairs.
- The ceiling 68 is a check over the five listed contents (67, 68, 46, 48, 56), made in the witness, not a Lean theorem.

## 2. M_R and M_U as outputs
Inputs alpha_EM, alpha_s, and s2 = 0.2312497 (Conditional on conj:wz-carrier-fibre-surface-mass). Three linear equations, three unknowns.
Main already did this with alpha_U in place of s2 (audit 2026-12-12); this is the second, independent inversion.

| content | N_H | M_R 1 loop (GeV) | M_R 2 loop | M_U 1 loop | M_U 2 loop | 1/alpha_U needed, 2 loop |
|---|---|---|---|---|---|---|
| bidoublet | 1 | 4.9-6.8e10 | 1.1-1.5e11 | 3.6-6.5e16 | 1.2-2.1e16 | 45.3-45.9 |
| bidoublet | 2 | 1.1-1.6e11 | 2.7-3.7e11 | 1.5-2.8e16 | 4.9-8.8e15 | 44.3-44.9 |
| doublet | 1 | 4.7-6.5e10 | 1.0-1.4e11 | 2.1-3.7e16 | 7.5e15-1.3e16 | 44.8-45.3 |
| doublet | 2 | 1.1-1.5e11 | 2.6-3.6e11 | 9.6e15-1.7e16 | 3.3-5.8e15 | 43.9-44.4 |
| triplet | 1 | 1.3-1.9e10 | 3.5-5.0e10 | 4.3-6.9e15 | 1.8-2.8e15 | 43.2-43.6 |
| triplet | 2 | 3.4-4.9e10 | 1.0-1.4e11 | 2.5-4.0e15 | 1.0-1.6e15 | 42.6-43.0 |

- All six give M_Z < M_R < M_U. So the scales are determined per content; the content (and F18, N_H) is still a choice.
- k = 14 for the headline content (triplet, N_H=2): output k_R = 13.51-13.76 (one loop), 14.23-14.48 (two loops). By the
  preregistered rule it is excluded at each order, but the two orders straddle 14, so that exclusion is weak.

## 3. Four-input consistency (preregistered rule 8): all six contents fail
Main's 1/alpha_U is 42.276 (Kashaev) or 41.765 (T_ew). The outputs need at least 42.55 (two loops) or 43.16 (one loop).
So {3/8 boundary, these contents, alpha_U arm, W/Z conjecture, alpha_s row} cannot all hold at the computed orders.
Caveat: for triplet N_H=2 the margin is 0.27 while the one-to-two-loop shift is 0.6. Three loops or matching at M_R, M_U could close it.
For the other five the margin is 0.9 or more.

## 4. What less information cannot do (Lean)
`intermediate_scale_free`: alpha_EM and alpha_s leave M_R arbitrary. `two_stage_thresholds_unique`: a third coupling fixes it.

## Rests on
alpha_s row is Selected (dressed anchor); two-loop coefficients are main's; N_g = 3.
The s2 witness itself takes one measured input, the hadronic vacuum polarisation (effect about 6e-7 per sigma).

## Next
Matching corrections at M_R and M_U for triplet N_H=2: they decide section 3.
