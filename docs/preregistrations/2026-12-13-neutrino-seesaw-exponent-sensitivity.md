# Preregistration: neutrino seesaw scale, how much rides on a discrete exponent (S7, bean qou-qydm)

Written and committed BEFORE the probe `computations/probes/sm_closure/neutrino_seesaw_exponent_sensitivity_probe.py` first runs.

## Question
The corpus (`bring-a4-seesaw-pmns-comparison`) reports a Type-I seesaw at `M_R^(k) = M_Z (q0^2 - 1)^(-k)` with `k = 14`, plus `m_nu2/m_nu3 = 4 h0^2`. Is the neutrino scale a derived consequence, or does it ride on a discrete choice (the hop number `k`, the integer 4)? This is a diagnostic of selection, not a new derivation. No exponent is chosen here.

## Method (exact, mpmath, 60 dps, proton-pinned q0)
1. Tabulate `M_R^(k)` for every even `k` in 6..20 and the implied `m_nu3 = (sqrt(q0) m_tau)^2 / M_R^(k)`.
2. Tabulate `c h0^2` for integers `c` in 1..8, with `h0 = q0 - 1/q0`.
3. Compare every row to the measured `sqrt(dm31^2)` and `sqrt(dm21^2/dm31^2)` as COMPARISON COLUMNS only. m_tau and the oscillation values are measured inputs to the comparison, never to a proof.

## Predictions (stated before running)
- P1. Adjacent even `k` differ by the fixed factor `(q0^2-1)^-2` (about 18); so at most one even `k` lands within a factor 3 of the measured scale.
- P2. At most one integer `c` lands within 5 % of the measured mass ratio.
- P3. Consequence: the neutrino number is a prediction only if `k = 14` and `c = 4` are fixed independently of neutrino data. The probe cannot test that, so the report names where each is fixed in the corpus and leaves the verdict to the owner.

## Falsifiers
P1 fails if two even `k` land within a factor 3. P2 fails if two integers `c` land within 5 %.

## Scope
Scope-(a) diagnostic. Nothing is wired, nothing is Derived, no Lean (no derivation claimed).
