# Preregistration: `arm_t_t_plus_4_kink`, the SU(4) Casimir `T(T+4)` against `D(D+4)` on production `arm_4` (2026-12-11)

Bean `qou-8d6i`. Owner card 2026-12-11 (verbatim): *"Relabel now + preregistered T(T+4) arm (Recommended)"*.
Committed on its own, before any code. `selected = "none"`. **Not run** in this commit. Production changes
only if the owner later promotes the arm.

## Base

Production `arm_4_strutinsky_2h_table_and_k4_quartet` (`PREREGISTRATION_surface_symmetry_skin_and_alpha_quartet.md`,
#13355). Its symmetry term is

    2 a_kin^FCC / (1 + κ A^{−1/3}) · D(D+2) / A = a_kin^FCC / (1 + κ A^{−1/3}) · [D² + D(D+4)] / A,   D = N − Z.

## The arm (no new parameter)

Replace the linear-kink half `D(D+4) = 4T(T+2)` by four times the SU(4) Casimir of `(T, 0, 0)`:
`4·T(T+4) = D² + 8|D| = |D|(|D| + 8)`. This keeps the quadratic coefficient, so no coefficient is chosen:

    arm_t_t_plus_4_kink:  a_kin^FCC / (1 + κ A^{−1/3}) · [D² + |D|(|D| + 8)] / A.

Everything else in `arm_4` is unchanged: Coulomb, Strutinsky 2h table difference, K₄ quartet, Lipkin–Nogami,
Cottingham `Q_n`, TFS. `arm_4` itself is reported beside it as the control.

## Outputs (fixed now)

The same as `arm_4`: AME2020 bindings `B` (2,548), composite `Q_β⁻` (1,013) with odd-A / ee→oo / oo→ee
medians, `Q_α` (1,051) by the 30-A bands of #13355, signed means. `WORK_DPS = 95`, `OUT_DPS = 85`,
`QOU_WITNESS_STRICT_FLOAT64=1`, two-step SHA witness stamp. Side by side, `selected = "none"`.

## Note

The quadratic coefficient `a_kin^FCC` was fixed for the kinetic and kink halves together. Moving to
`T(T+4)` doubles the linear term at a fixed quadratic term. It is a shape comparison, not a derived
coefficient. The derived coefficient (κ_W, from the spin–isospin channel split of the edge classes) is
separate work (owner card 2026-12-11).
