# A start value of the strength at the short end

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text. 1/alpha at the electron is not compared with its measured value; R below uses measured inputs.
Addition to `2027-01-02-strength-at-a-length.md`. Asked for by the swarm manager. Not preregistered: it is an inequality and nothing is selected.

Let x₀ = 1/alpha at the short end l₀, with a weak part w₀ and a hypercharge part y₀: x₀ = w₀ + y₀, both ≥ 0.

**General formula.**
- Charged fermions only: 1/alpha(λ_e) = x₀ + (2/(3π))(8 ln Λ − S), so ln Λ = (3π/16)(1/alpha − x₀) + S/8. A start value x₀ lowers ln Λ by (3π/16) x₀ = 0.59 x₀.
- Full Standard Model, l₀ shorter than the weak length l_Z: 1/alpha(λ_e) = x₀ + (11/(6π)) ln(l_Z/l₀) + R, where R is the part between l_Z and λ_e (matter and measured masses).

**Condition on the start value.** The weak part falls by 19/(12π) per unit of ln(length). It must still be positive at l_Z:

  **w₀ > (19/(12π)) ln(l_Z/l₀)**, or l_Z/l₀ < exp((12π/19) w₀) = exp(1.98 w₀).

- Since w₀ ≤ x₀, the same inequality is necessary for x₀.
- The hypercharge part rises with length (41/(12π) per unit), so it needs only y₀ ≥ 0.
- K₀ = 0 is the case w₀ = 0. It leaves no room at all.
- Example, **corrected**. The first version took the two periods 1.3392 and 0.9334 of Bring's surface for start values. The two generators of the loops that belong to the line meet 6 times, not once. With the premise of section 5 of `2027-01-02-surface-of-the-strands.md`, and one of these generators as the unit of charge, the start is x₀ = 4.48 or 9.16 (section 7 there, not recomputed here). If all of x₀ is weak, l_Z/l₀ < exp(1.98 x₀), about 7·10³ or 8·10⁷. A smaller weak share makes the room smaller.

**A bound without a length.** Put the condition into the formula. Then, for l₀ shorter than l_Z,

  **1/alpha(λ_e) < (41/19) x₀ + R.**

The ratio of lengths has dropped out (Lean, `whole_bounded`). So with the full Standard Model, a small start value cannot be made up for by many ticks.

For the two start values above this gives at most about 19 and about 29 for 1/alpha(λ_e), with R about 9. R is not derived: it uses measured masses and the measured strength at the Z. No page says which loop is the unit of charge. Longer loops give larger start values without a limit, and taking one for its size would be a fit.

*Scope:* leading order; three generations, one Higgs doublet; both parts not negative at the start; the coefficients are from memory. That the surface gives a value of x₀ at all is a premise, named in section 5 of the surface note.

Lean: `QOU/Electromagnetism/StartValue.lean`, one exact step, no `sorry`.
