# Coulomb radius endpoints as a bracket on the per-quartet residual (preregistration)

Date 2026-12-18. Carl tapped "Preregister a c(A) diagnostic" at 15:39Z. Committed before the statistic is computed.
Diagnostic only: production's c = q₀² is untouched, no crossover is chosen, and nothing is fitted.

## Corpus input (PR #11341, coulomb-radius-alpha-preformation)
Two corpus lengths on λ̄_π:
- the Coulomb cell c = q₀² (production);
- the FCC packing c_fcc = (3/(4π√2))^{1/3}·(3/2) = 0.829.

The coefficient the data need runs from about q₀² at A = 3 to about c_fcc at heavy A. The crossover c(A) is NOT derived,
so this test uses the two endpoints only. Production's E_C ∝ 1/c (`coulomb_energy_mev`), so c_fcc multiplies E_C by
q₀²/c_fcc.

## Arms (A ≥ 21, n_q > 0, rows cache as before)
- P: production, c = q₀². The residual is R_P = B_AME − B_prod.
- F: c = c_fcc everywhere. The residual is R_F = R_P + Cc·(q₀²/c_fcc − 1).

Since c(A) is monotone between the endpoints, each nucleus's residual under any such c(A) lies between R_P and R_F.

## Statistic
Medians of R/n_q per band (21–40, 41–60, 61–100, 101–150, 151–300) for P and for F.

## Predictions (before the run)
1. Under F the per-quartet residual rises with A: the F median in 151–300 is above the F median in 41–60. That is, the FCC endpoint over-corrects the fall-off.
2. The bracket admits a flat level: max over bands of the P medians ≤ min over bands of the F medians. If this holds, some monotone c(A) between the endpoints could leave the per-quartet residual flat across A. If it fails, no c(A) between the endpoints can.

## Interpretation
- If 2 holds, deriving c(A) (owner: the Coulomb radius work) becomes a candidate route for the A-dependence. The level it would leave is not chosen here.
- If 2 fails, Coulomb radius running cannot be the whole story.
