# Pre-registration: the TL sweep engine in Rust (bean qou-sv7h)

Written before the Rust engine has produced any number. Issue: see the PR.

## What is being changed

`computations/probes/light_nuclei_a2_a3/hecke_tl.py::sweep_trace` (pure Python, dict of
diagrams, python-flint `arb` balls) is ported to Rust as `hecke_engine::tl_sweep_mpfr`
(dense vector per width over the Catalan basis of `tl_cable_mpfr`, MPFR scalars, rayon),
with a batch CLI `tl-sweep-mpfr`. The sweep programs are still built by the Python
`atom_program`, unchanged. No ruling, word, route, convention or binding form changes.

## What is already measured (before the port)

On `main` 6a939ee0a, 8Be sequential capture (over), 768-bit `arb`: the largest coefficient
stays between 10^-1.2 and 10^0.4 over all 672 steps, while the ball radius grows by about
10^33 per 100 letters (10^-204 at step 100, 10^-14.5 at the end). On 9Be sequential capture
(over), the same Python engine run with plain `gmpy2.mpfr` scalars gives the witness ratio to
3.5e-37 at 128 bits and to 2.9e-41 (the witness's last printed digit) at 256 bits, where `arb`
needed 2048 bits to certify 40 digits. So the 2048–3072 bits the probe uses are forced by
ball-radius growth, not by cancellation in the value.

## Predictions

- **R1 (exactness gate).** At q = 3/2 and 1024 bits, the Rust engine reproduces the exact
  `fmpq` value of `hecke_tl.sweep_trace` on every C1 cell of `binding_scale_tl_probe.py`
  (²H, all ³H/³He orders, chain and all-pairs routes, both variants) to at least 250
  significant digits.
- **R2 (reproduces the witness).** At the proton pin, 256 bits, the Rust ratio
  tr_atom / tr_free agrees with `ratio_atom_over_free` in `binding-scale-tl.witness.json`
  for all 34 rows A = 2..12 to within 1e-39 (the witness prints 40 digits).
- **R3 (precision demand).** For every row A ≤ 12, the 256-bit and 512-bit Rust values
  agree to at least 60 significant digits.
- **R4 (speed).** The 12C sequential-capture cell (15,500 s in the witness, 3072-bit `arb`)
  runs at least 10x faster at 256 bits on this 4-core container. Peak memory is reported.

**Amendment A1 (2026-12-03, written after the first R2 run, before any new row).** R2 as
written cannot be met by any engine on two rows: the witness stores the 8Be
sequential-capture ratios (over and under) only to 13 digits, with ball radii 3.7e-13 and
2.9e-13 and the value printed to 12 decimals. The first run matched the other 28 rows
(A ≤ 10) to 1e-40 and missed these two by 1.9e-13 and 3.9e-13. For a witness row whose
stored radius exceeds 1e-39, R2 now requires both (a) agreement with the witness within its
radius plus half a unit in its last printed digit, and (b) agreement to 1e-39 with an
independent recomputation by the Python engine `hecke_tl.sweep_trace` at 256-bit gmpy2 MPFR.
Rows whose witness radius is below 1e-39 keep the original 1e-39 test unchanged.

Falsifiers: R1 or R2 failing means the port is wrong; stop and report, add no rows.
R3 failing means 256 bits is not enough; raise the precision until two precisions agree to
60 digits, and report that precision. R4 failing is reported as measured.

## New rows, only after R1–R3 pass

13C (Z = 6, N = 7) and 14C (Z = 6, N = 8), and if memory allows 14N, both routes
("gg chain"; "sequential capture" over and under), same rulings and same log law as
`binding_scale_tl_probe.py`, order Z protons then N neutrons (production order, not
derived). Prediction, from P1 of `light_nuclei_a2_a3/preregistration.md` (every γγ chain
unbinds at every q > 1): B_log < 0 in every new row. Rows are a probe, adopt nothing; AME
values are comparison fields only. If width 16 does not fit in memory, that is the result.
