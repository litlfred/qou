# Preregistration: which factor of the per-state Q_beta base carries the 17.5 % excess?

Written and committed before the probe runs. Issue/PR carry the result.

Base (master_atlas_jacobian_80dps._qbeta_base_mev_at) = per_state * eps_flavour * E0.
Needed reduction F_required = Q_codata/base = 0.8249468667 (PR 12061). Comparison number only, never a fit target.

Question: can swapping the E0 form (order-zero, tower-summed, class-unit, canonical) alone supply F_required, or does the flavour/per-state factor have to carry it?

Preregistered predictions:
- P1: all four E0 forms at q0 differ by <= 1.1 e-1 relative (canonical/order_zero = 1.0857 expected), so the best E0 swap gives F >= 0.89, short of 0.8249.
- P2: no E0 form reaches F_required to within 1 %.
- P3: the remaining factor needed after the best E0 form is reported as a pure number, with no closed-form search.
Pass = P1 and P2 hold (negative scope (a): E0 alone cannot carry the excess). Fail = some form within 1 %.
No fitting, no target-hunting, proton-pin q0, mpmath 60 dps.
