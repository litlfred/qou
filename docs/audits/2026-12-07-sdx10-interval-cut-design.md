# Fixed precision to certified cuts on the scored pipeline (bean qou-sdx10): design and preregistration

Bean qou-sdx10 (milestone qou-sdx0). Issue #12609. Written and committed before any compute in
the scored pipeline is changed.

## Literature

- F. Johansson, "Arb: efficient arbitrary-precision midpoint-radius interval arithmetic",
  IEEE Trans. Computers 66(8) (2017) 1281–1292. Ball arithmetic: every operation returns a
  midpoint and a radius that provably contains the true result. Used here through python-flint.
- W. Tucker, *Validated Numerics: A Short Introduction to Rigorous Computations*, Princeton
  University Press (2011), ch. 1–3: interval enclosures and certified decisions (sign, order).
- Corpus precedent: `qou_substrate.exact` (`_certified`, `ball_to_mpf`, `q0_ball`,
  `certified_poly_root`) and `solve_form_b_alpha` (Form-B cubic as a certified Arb cut).

## Problem

The scored pipeline sets a global `mp.dps` and computes in fixed-precision floating point. A value
is then known to N digits by assumption, not by proof. The non-exact compute ratchet counts each
`mp.dps` / `mp.prec` assignment (cluster `precision`).

## Design

1. **Rational inputs are exact.** Witness strings, AME keV values, corpus constants (an `mpf` is
   read as the binary rational it is, `to_fraction`) and the proton-pinned q0 (its 50-digit
   string) become `Fraction`s. Arithmetic that stays in Q is exact.
2. **Transcendental steps are Arb balls.** π, roots, logs and powers with non-integer exponents
   are evaluated as balls from exact rational arguments. The working precision rises until the
   ball meets the requested relative width (`_certified`).
3. **Decisions are certified.** Every comparison (sign, ordering for a median, threshold) is
   decided only when the balls are disjoint; otherwise the run stops with an error.
4. **One rounding, at the output.** A printed value at n significant digits is emitted only when
   both ends of its ball round to the same n-digit string. Output is then the same `nstr`
   string the fixed-precision code printed.
5. **No global precision.** The module no longer assigns `mp.dps`; conversion to `mpf` happens
   inside `workdps` at the output boundary (`ball_to_mpf`), which also satisfies
   `never_raises_dps_audit.py`.

## Preregistered pass criteria (per converted file)

- P1. Every value in the witness `data` and `assertions`, and every line of stdout, is
  byte-identical to the fixed-precision run on the same main commit (only run metadata may
  differ: timestamps, commit sha, script hash, duration, engine label).
- P2. Every comparison and every printed digit is certified (the run raises otherwise).
- P3. `scripts/nonexact-compute-audit.py --check` green with the file's `precision` count lower;
  `scripts/strangler-ratchet-diff.py` exit 0; `never_raises_dps_audit.py` does not flag the file.

A failure of P1 is reported as a finding (the fixed-precision output was wrong in a printed
digit), never patched by tuning precision until the strings agree.

## Order

Pilot `computations/pauli_ladder_conditional.py` (Pauli-ladder Conditional rows and composite
Q_beta: inputs are witness rationals, transcendentals are π, √2, cube roots, ln μ₊ at q0). Then
`canonical_mass.py`, `binding_canonical.py`, `mass_table_comprehensive.py`,
`deuteron_from_scratch_ledger.py`, as their helpers (F_Bor, q_beta_scored_mev, the Wenzl trace)
gain ball versions.

## Addendum 2026-12-07: trace engines (preregistered before the engine edits)

Owner direction 2026-12-07 03:12Z, "Keep closing gaps". The χ engines (`chi_general_word`,
window transfer, block kernel) belong to the threads "Compute chi exactly at A equals 4" and
"Batch the chi computations"; this work does not edit them.

Engines taken here, in order: the nucleon H₃ trace `compute_tau_M_nucleon_H3` and its
`closed_form_tau_M` neighbours (`markov_z`, `hecke_h`), then the Borromean binding and the
Li₂^q deuteron tower.

Method: an exact `Fraction` q takes an exact path; an `mpf` q keeps the existing path untouched.
For the nucleon trace the exact path is the H₃ Hecke-algebra trace over Q(q)
(`probes/he4_closed_form/hecke_exact.Ring`, whose `proton()`/`neutron()` words are the
production `atom_braid_word_3A` blocks), evaluated at the rational q.

Pass criteria: E1 every current `mpf` caller unchanged (same code path); E2 the exact value
agrees with the 50-digit χ pipeline to at least 45 significant digits for both nucleons, and the
exact Q(q) form is recorded; E3 strangler diff exit 0, non-exact ratchet not grown.
