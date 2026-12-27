# Preregistration: c1bP Selected scorecard rows at the LN fixed point

Written 2026-12-26, before any new score was computed. It follows Carl's tap of 07:43Z, "Fixed point, and derive the
window" (card cmsg_01CLiYvjTLE97k3bqmy2GDQML8P64UNfrmcs4Q2agzx5LU), which moves production's LN to its fixed point
(PR #19636; this branch is stacked on it). The c1bP rows beside production still use the fixed 10/8 damped steps:
binding_deformed_level_pairing, q_alpha_deformed_level_pairing and q_beta_deformed_level_pairing. The coordinator
asked (11:38Z) for them to follow, with old and new values shown to Carl on a card before any row changes. Bean
qou-11j1.

## What changes

The only change is the LN iteration: fixed 10/8 damped steps become the same steps run to the fixed point. The
tolerance is 1e-40 Δ̄ with a cap of 20 000 on production's 95-digit table, as in #19636, and 1e-12 Δ̄ on c1bP's
binary64 tables, as in stage 20. It applies on both sides of each row, production arm_4 and c1bP. The window stays
±10, the reference stays the uniform ladder, and every other input stays as it is.

## Light-M handling (fixed now)

Nothing needs handling. Every particle number in both c1bP tables is at least 48: the stage-8 table (binding, Q_α)
has M = 48…160, and the stage-19 table (Q_β⁻, amendment A1) has Z, N ≥ 49. So at mw = 10 the window never reaches
the bottom of the spectrum, and stage 21's clipping branch is never entered. The builder asserts this. Production's
own table is unchanged from #19636.

## Producers

- Binding and Q_α: `dn2m_stage8_species_d_scored_probe.py` with DN2M_LN_FP=1. Its arm_4 copy iterates to the fixed
  point, as in #19636. It reads a Thomas table rebuilt at the fixed point by `dn2m_stage20_ln_tables.py` from the
  stage-8 source. The output is the new witness `dn2m-stage8-species-d-scored-thomas-rescore-fp`. The probe's
  existing check that its arm_4 reproduces production must now hold against #19636's witness.
- Q_β⁻: the stage-20 fixed-point witness `dn2m-stage20-ln-fp` already on main. It is the stage-19 scorer at the
  fixed point, and its P10 arm reproduced stage 19 exactly.

## Reporting

Old and new values of the three rows go side by side on a card to Carl. No row changes before his tap. The new values
are reported whichever way they move; their miss against data plays no part in the choice, which is about method,
not score.
