# Preregistration addendum: a labelled ⁴He-dropped row beside production (issue #18788)

Written 2026-12-26 and committed before the row's producer first runs. Owner card tap 16:10:03Z
(card `cmsg_01CLiYvjTLE97k3bqmy2GDQMMUbeN1NpfRvcoYWPnZm1Sm`), verbatim option *"Score a He-4-dropped row
beside it"*: "New labelled row with the 2.545 MeV term removed for He-4 only (the one-slot level);
production unchanged until you pick."

## What is scored

The `nopair` variant of `PREREGISTRATION.md` (P3) on production's arm
`arm_4_combined_ln_shared_hf_pauli_y1`: the two `kramers_scale / 2` terms in `b_k4_singlet_*` are set to
zero, which removes `(3/4) w_tet = (3/2) w_tet/√4` from ⁴He only (and so twice that from ⁸Be, the two-α ring).
Every other nucleus keeps production's `3 w_tet/√A` pairing. Production itself is not changed.

## Fixed now

- R1 (reproduction). The baseline run reproduces the committed production witness: arm-4 Q_α (1051)
  median and binding (2548) median, to every printed digit.
- R2 (exact shift). For each of the 1051 emitters, `Q_α(nopair) − Q_α(baseline) = −(3/4) w_tet` exactly
  (to 1e-40 MeV), except emitters whose daughter is ⁴He-built in the same way as the parent (none expected
  besides the ⁸Be → 2α channel, shift 0 if present).
- R3 (row). The witness records, for the variant: Q_α 1051 median, A ≥ 150 median, 150 ≤ A ≤ 209 median,
  Q_α(²¹²Po), Q_α(²⁰⁸Pb), binding 2548 median, and B(⁴He). The row prints these beside production.
  Expectation (from the 2026-12-25 probe): Q_α median about 68 %. No choice is made from the numbers;
  the row is labelled and production stays as is until the owner picks.
