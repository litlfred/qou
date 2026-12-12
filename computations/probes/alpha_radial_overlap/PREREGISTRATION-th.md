# Preregistration: out-of-sample Th test of the quasi-spin N = 126 → 128 ratio

Written 2026-12-11, before any code for this test exists or runs.

## Why

The quasi-spin pair count predicts the formation-factor ratio S(N=128)/S(N=126) = 5
with no free parameter (κ cancels). On three elements, the residual
dex = log10(5 / empirical) is:

| Element | ratio | dex |
|---|---|---|
| Po (Z = 84), 212Po/210Po | 8.09 | −0.209 |
| Rn (Z = 86), 214Rn/212Rn | 6.53 | −0.116 |
| Ra (Z = 88), 216Ra/214Ra | 5.37 | −0.031 |

Thorium (Z = 90) is the next untouched pair: ²¹⁸Th (N = 128) over ²¹⁶Th (N = 126).

## Inputs (comparison only, never in a proof)

NNDC ENSDF adopted levels:
- ²¹⁶Th: T½ = 26.3 ms, %α = 100 (C. Morse, NDS 209, 409 (2026)).
- ²¹⁸Th: T½ = 122 ns, %α = 100 (B. Singh, ENSDF evaluation 10-Jun-2021).

Q values come from AME2020 in the repo, as in the Rn/Ra test. Same Gamow WKB,
same α radius r₀ = c_fcc·λ̄_π, same code path as `rn_ra_probe.py`.

## Checks (fixed now)

- **T1 (quasi-spin generalises):** |dex| ≤ 0.21 for ²¹⁸Th/²¹⁶Th.
- **T2 (the Z trend continues):** dex(Th) ≥ dex(Ra) = −0.031, so the residual keeps
  shrinking (or changes sign) as protons fill h9/2.
- **T3 (report only):** the touching-radius variant 5ρ, for the record; it already
  failed out of sample (N2), so no pass/fail is attached.

No parameter is adjusted after the run. A failure is recorded as a scope-(a) negative.
