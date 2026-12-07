# Q_beta per-state base: the E0 form cannot carry the 17.5 % excess

Scope: (a), scope-limited negative. Probe `computations/probes/qbeta_excess_decomposition/` (preregistered first, commit before the run). Follows PR 12061 (required phase) and bean qou-pdix.

## Literature
No external literature fixes E0 here; the E0 forms are the corpus's own (`computations/qbeta/qbeta_e0.py`: order-zero m_e/(q(q-1)), tower-summed, class-unit m_e/f, canonical = tower-summed/u). Checked against the owner rulings on E0 (2026-09-03 full tower, 2026-12-04 U-1). Nothing new was found to attach.

## Result (proton-pin q0 = 1.10997858275, 60 dps; Q_codata 0.7823336 MeV is a comparison number only)
Base = per_state (2.71049) x eps_flavour (0.0769805) x E0. Canonical base 0.948344 MeV (+21.22 %).

| E0 form | E0 (MeV) | ratio to canonical | base (MeV) | base vs Q_codata |
|---|---|---|---|---|
| order-zero | 4.18598 | 0.9210 | 0.873426 | +11.64 % |
| tower-summed | 4.22748 | 0.9301 | 0.882086 | +12.75 % |
| class-unit | 4.50041 | 0.9902 | 0.939034 | +20.03 % |
| canonical | 4.54503 | 1.0000 | 0.948344 | +21.22 % |

P1 held: the four E0 forms span only 0.921 to 1.000 of canonical. P2 held: no E0 form puts the base within 1 % of Q_codata; the best (order-zero, the documented backup) still leaves +11.64 %, i.e. a residual factor 0.8957 that E0 cannot supply. The factor needed from E0 alone is 0.8249, against at most 0.921 available from switching form.

So the excess is not an E0-tower artefact: at least 0.8957 must come from per_state, eps_flavour, or an assembly factor. This is scope (a): it constrains the E0 swap alone, not the E0 ingredient.

## Disclosed slip
My first draft of the P2 check compared F_required values against each other (wrong metric) and printed a spurious failure on class-unit. The preregistration meant "base lands near Q_codata". The check was corrected before any result was recorded; the corrected form is in the committed probe.

## Consequence for the beta-decay owner thread
Base-normalisation side: the per-state factor (q^2+1)^3/(3q^3) and the flavour polynomial carry the bulk of the open 10 to 17 %. The phase route (PR 12061, required alpha -0.596 rad) and this one agree the u-rungs and E0 form are not enough. No change to production.
