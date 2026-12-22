# Satellite cable on β_Bor: the 4.99× escape is a property of the old word

Date: 2026-12-19. Bean `qou-ih9k`. Scope (a), compute only; no Lean, no content block changed.

## Literature first

The cabling / satellite construction is standard (Schubert; Morton on cables of
braids). Nothing in the held library computes Markov-trace magnitudes of cables
of β_Bor. Corpus prior work: `computations/meson/satellite_cable_escapes_the_bound_probe.py`
and the dated audit `2026-08-25-vol-trm-division-of-labour-is-sound.md`, both on the
grouped intra word.

## What changed

Since `7db032fb48` the default intra word is β_Bor = (σ₀σ₁⁻¹)³. The probe now runs
both words and reads its references live from witnesses instead of literals.

| word | uncabled max | 2-cable max | ratio to requirement |
|---|---:|---:|---:|
| β_Bor (canonical) | 0.2645658712 | 0.2880661545 | **0.193139** |
| grouped (old) | 1.018275083 | 7.448219705 | 4.99378 (reproduces the record) |

14 assertions, all pass. Arithmetic caveat: `block_rep_braid_word` is float64, so
the ratios are good to the limit of that arithmetic, not exact.

## What this does and does not change

- The 2026-08-25 audit's structural conclusion stands: Geom has torus (coupling)
  and hyperbolic (mass) cases and no satellite (binding) case. That never rested
  on the 4.99.
- Its addendum claim that trace magnitude is "no longer the binding constraint on
  the satellite route" **fails on β_Bor**: the 2-parallel cable reaches 0.193 of
  the requirement. The dated doc is left as a record.
- The abstract Lean theorem `larger_index_set_escapes_the_bound` is unaffected.

## Side findings (not fixed here)

`meson/two-remaining-fronts.witness.json` (front2) and
`nucleus-real-sdp-deuteron.witness.json` are still grouped-word records. They are
used here only as labelled grouped controls.

## Open

Whether any satellite of β_Bor (higher cables, other companions) clears the bound
is not tested. Bean `qou-ih9k` stays open.
