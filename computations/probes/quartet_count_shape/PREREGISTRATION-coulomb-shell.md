# Does the per-quartet residual track the Coulomb or shell term? (preregistration)

Date 2026-12-18. Carl tapped "Both" at 15:25Z. Follows RESULTS-surface.md. Committed before the statistic is computed.
Correlation only: no coefficient is fitted and nothing is wired.

## Quantities (rows cache, as before)
- R/n_q with n_q = min(⌊Z/2⌋, ⌊N/2⌋) > 0.
- c = Cc/A, the corpus Coulomb per nucleon that production subtracts.
- s = shell/A, the production shell term per nucleon.
- A itself, as a control.

## Statistic
Spearman rank correlation, computed in two ways:
- across all nuclei with A ≥ 21: ρ(R/n_q, x) for x ∈ {A, c, s};
- within each band 21–40, 41–60, 61–100, 101–150, 151–300: ρ(R/n_q, c) and ρ(R/n_q, s). At fixed A band, c varies through Z, so this separates Coulomb from size.

## Predictions (before the run)
1. Over A ≥ 21, |ρ(R/n_q, A)| ≥ 0.5. This only restates the fall-off.
2. Within bands, |ρ(R/n_q, c)| < 0.3 in at least 3 of 5 bands: Coulomb does not track the residual at fixed size.
3. Within bands, |ρ(R/n_q, s)| ≥ 0.3 in at least 3 of 5 bands: the shell term does track it.

## Interpretation
- A term is flagged as tracking the residual if its within-band |ρ| ≥ 0.3 in at least 3 bands.
- A flag points to where the next derivation looks. It is not a correction and is not used to choose a value.
