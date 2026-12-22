# Result: the q-beta single-x tower test on the current braid word (2026-12-20)

Preregistration: [`docs/preregistrations/2026-12-20-qbeta-21-current-word-retest.md`](../preregistrations/2026-12-20-qbeta-21-current-word-retest.md),
committed (449d489d06) before the probe existed. Probe:
`computations/probes/qbeta_21_current_word_retest_probe.py`; witness
`computations/probes/qbeta-21-current-word-retest.witness.json`. EXPLORATORY; nothing wired.

## Outcome

All three predictions held. Both preregistered readings fail the 1 % gate by a wide margin.

| reading | anchor | root x (isolating interval, 8 digits) | residual k=5 (lower bound) | k=7 | k=9 |
|---|---|---:|---:|---:|---:|
| R1 classical Bessel | proton | 5.27025204 | 255.6 % | 42.1 % | 123.8 % |
| R1 classical Bessel | muon | 5.27025204 | 255.6 % | 42.1 % | 123.8 % |
| R2 Hahn–Exton, p = q₀⁻² | proton | 0.48920950 | 350.1 % | 124.7 % | 411.9 % |
| R2 Hahn–Exton, p = q₀⁻² | muon | 0.48920954 | 350.1 % | 124.7 % | 411.9 % |

- The recomputed bar-odd table equals the preregistered one exactly.
- The roots agree across anchors (swing 7·10⁻¹¹ for R1, 1·10⁻⁷ for R2), so the failure is not an
  anchor effect: the tower is simply not one Bessel row.
- `W_1, …, W_9` alternate in sign at both anchors (P3).

## Reading

On the current word, the single-x Jacobi–Anger reading of the bar-odd tower is refuted for both
the classical and the Hahn–Exton function at the preregistered base. The grouped-word 6.84 %
agreement does not survive the word ruling. Readings not tested here (modified Bessel `I_k`, little
q-Jacobi polynomials, other bases, levels n > 3) remain untested, not refuted.

## Exactness

Every number is exact or a proved enclosure. The anchors enter as the rationals given by their
decimal digits; `W_k` are exact rationals (convention-D weights with `exact=True`). Bessel and
Hahn–Exton values are rational intervals: a partial sum plus a proved tail bound, which applies
once the term ratio is at most 1/2. For Hahn–Exton the infinite prefactor reduces exactly to
`1/(p; p)_n`. The root `x` is a rational interval of width below `10⁻⁴⁰`. It comes from the
preregistered scan with every sign certified, then repeated halving. The residuals in the table
are certified lower bounds. No floating-point root finder is used.

## Corrections during the run

The probe's first run stopped at its own guard: the recomputed (1,1,1) row came back empty because
the order set was built from positive exponents only, and that row has only negative ones. The
order set now uses `|k|` over all nonzero exponents. This fixed a bug in reading the table; it did
not change any reading, input or threshold.
