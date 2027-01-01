# Pre-registration: the a-K LP on the two-row quotient

Written 2026-12-27, **before** the quotient arm was run. Committed on its own so
the order is checkable from git history. Bean `qou-kvs7` (item 2), after
`qou-fu8c` and `qou-ssf9`.

## Ruling

Owner card, 2026-12-27 14:45Z, bean `qou-kvs7`: *"Add a quotient arm, keep
both"*. The full LP in `computations/aK_via_lp_dual_full.py` stays as it is,
with every number unchanged. A second, labelled arm states the same LP on the
two-row quotient, and the two are reported side by side.

## The LP (unchanged from the full arm)

Per atom, `pyhecke.lp_dual_solver.solve_operator_selection_lp`:

    primal:  min  Σ_j t_j x_j   s.t.  Σ_j x_j = n,   (G x)_i ≥ 0,   x_j ≥ −M
    dual:    max  n·y0 − M Σ_j w_j   s.t.  y0 + Σ_i G_ij u_i + w_j = t_j,
             u_i ≥ 0,  w_j ≥ 0

with `t_λ = |c_λ|`, `G = diag(|c_λ|)`, `c_λ = y_λ·χ^λ`, `n = tr_M(W_atom)`,
`M = 10^6`.

## The quotient arm

Under convention D every weight with `ℓ(λ) ≥ 3` is exactly zero
(`QOU.SchurWeyl.ocneanuWeight_conventionD_eq_zero_of_three_rows`), so those
blocks span the radical and carry `c_λ = 0`. The quotient arm keeps only the
rows with `ℓ(λ) ≤ 2`. Nothing else changes: same `t`, `G`, `n`, `M`, solver.

## Predictions (fixed before computing)

Let `Q = {λ : ℓ(λ) ≤ 2}` and `m = min_{λ∈Q} |c_λ|`.

- **P0.** Every row of `Q` has `c_λ ≠ 0`, for every atom. (If one has
  `c_λ = 0`, it is reported and treated as unidentified, as in the full arm.)
- **P1.** `y0* = m` exactly, for every atom. In particular `y0* ≠ 0`: the
  degeneracy of `qou-fu8c` does not occur on the quotient.
- **P2.** `primal_obj = dual_obj = n·m`.
- **P3.** If the minimum is attained on one row `λ_min`, then `x* = n` on
  `λ_min` and `0` elsewhere.
- **P4.** `w = 0`, and `u_λ = 1 − m/|c_λ|` on every row of `Q`: identified,
  zero on `λ_min`, positive on the others.
- **P5.** `a_K^quot = 1 + Σ u_λ / m`, summed over the active rows of `Q` that
  are not self-conjugate, is finite.

## What will NOT be done with the result

No prediction is made about how close `a_K^quot` is to the closed forms
`(1, 1+h, 1−h², (1−h²)²)`. The distance is reported, not used to choose
between the arms or to tune anything. `a_K^quot` is set by the smallest block
`m`, so it is a property of this LP posed on the quotient, not a derivation of
`a_K`. It is labelled as an arm and feeds no accuracy row.
