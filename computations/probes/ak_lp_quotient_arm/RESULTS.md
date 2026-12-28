# a-K LP, two-row quotient arm: results

Pre-registration: [`PREREGISTRATION.md`](PREREGISTRATION.md), committed alone
(bc6fc8dfdc) before the arm first ran. Owner ruling 2026-12-27 14:45Z,
*"Add a quotient arm, keep both"* (bean qou-kvs7).

Producer: `computations/aK_via_lp_dual_full.py`, solver
`solve_operator_selection_lp` (clarabel-MPFR backend), 80-digit inputs from
`chi-helium-4-h12-at-q0-50dps.witness.json`. Witness:
`a-K-via-lp-dual-full.witness.json`, key `rows_two_row_quotient`;
30 assertions, all pass.

## The full arm did not change

Re-run on `main` and on this branch, every full-arm field (`rows`, `y0_star`,
`y_star`, `active_set`, `primal_obj`, `dual_obj`, `duality_gap`) is identical.
The full LP stays degenerate (`y0* = 0`) for all six atoms, as convention D
forces (qou-fu8c).

## Predictions against outcome

Errors are relative, at the solver's tolerance; no prediction was adjusted.

| atom | rows on Q | P0 all c≠0 | P1 `y0* = m` | P2 primal = n·m | P3 `x* = n e_min` | P4 `u = 1 − m/|c|` | P5 finite |
|---|---|---|---|---|---|---|---|
| proton | 2 | yes | 5.4e-17 | 7.6e-17 | 8.2e-17 | 7.9e-18 | yes |
| neutron | 2 | yes | 2.7e-17 | 5.8e-19 | 1.3e-17 | 4.2e-18 | yes |
| deuteron | 4 | yes | 7.8e-17 | 1.3e-16 | 7.6e-18 | 8.1e-18 | yes |
| tritium | 5 | yes | 6.6e-17 | 9.9e-18 | 1.6e-18 | 2.7e-17 | yes |
| helium-3 | 5 | yes | 4.7e-18 | 9.2e-19 | 2.2e-19 | 4.7e-17 | yes |
| helium-4 | 7 | yes | 3.8e-18 | 1.4e-16 | 1.6e-18 | 1.9e-17 | yes |

All five predictions hold. The minimum `|c_λ|` is attained on a single row
for every atom.

## What the arm gives

| atom | `y0*` on Q | `a_K` on Q |
|---|---|---|
| proton | 0.069390142714 | 13.98 |
| neutron | 0.0919840130711 | 10.108 |
| deuteron | 0.0107975708955 | 188.70 |
| tritium | 0.00314915915154 | 923.60 |
| helium-3 | 0.00619004049584 | 384.77 |
| helium-4 | 0.000295866772104 | 17734.3 |

## Reading

The quotient removes the degeneracy: the shadow price is nonzero for every
atom. But the LP's solution is trivial in a definite way: it puts all weight
on the smallest block, so `y0*` is that block's `|c_λ|` and `a_K` on Q is set
by it. The values are nowhere near the closed forms the corpus compares a_K
with (1, 1.209, 0.956, 0.914), and they grow fast with A because the smallest
block shrinks. This is reported, not used: the pre-registration made no
prediction about closed forms, no arm was chosen by its miss, and the arm
feeds no accuracy row. Scope (a): this LP on this quotient, alone, does not
give a binding scale; nothing here excludes the quotient as an ingredient.
