# A start value of the strength at the short end

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no comparison with the measured value.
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
- For a start value of order 1 the short end is close to the weak length: if all of x₀ = 1.3392 is weak, l_Z/l₀ < 14.3; for 0.9334 it is < 6.4. A smaller weak share makes the room smaller. The two values are the periods Im τ₁ = 1.3392 and Im τ₅ = 0.9334 on the page `folio/meqou-empirics/predicted-spectra/generic-aether-hilbert-bring-genus-and-loop-koszul-comparison.md`, item 3. Their use as a start value is the question of the session that studies the surface of the strands (#22926). They were not checked here.

**A bound without a length.** Put the condition into the formula. Then, for l₀ shorter than l_Z,

  **1/alpha(λ_e) < (41/19) x₀ + R.**

The ratio of lengths has dropped out (Lean, `whole_bounded`). So with the full Standard Model, a start value of order 1 cannot be made up for by many ticks.

*Scope:* leading order; three generations, one Higgs doublet; both parts not negative at the start; the coefficients are from memory. That the two periods of the surface are values of x₀ is a premise of the other session.

Lean: `QOU/Electromagnetism/StartValue.lean`, one exact step, no `sorry`.
