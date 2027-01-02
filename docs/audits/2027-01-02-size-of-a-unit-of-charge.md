# How large is one unit of charge?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Question of the swarm manager, after the owner's "keep pushing FSC": the charges stand in front of a neutral operator, so alpha is the normalisation of the charge. Does a quantum observable universe supply that normalisation?

## 1. Rules, fixed before the checks

The list of forms on the charges, for letters with charges Q_1, ..., Q_n (n = d + e), is fixed now:

- **F-a.** tr(Q_a Q_b) over one generation, that is the exterior object, or its even part.
- **F-b.** The same with the category's own trace.
- **F-c.** The form of a full turn: the exponent of the line factor when two charged bodies turn around each other.
- **F-d.** The coefficient of the square of the curvature in tr D^4 of the twisted Dirac operator.
- **F-e.** F-d with the clock weight q^(2k) on the states.

Rules: I compute each for general d and e, and then for the Standard Model.
- **N1.** At least one form is supplied without a choice.
- **N2.** It is the coefficient in front of the photon's term in the book's own action.
- **N3.** The book fixes the number in front of tr D^4.
- **N4.** The geometric factor is fixed (length, area or volume on which the curvature is integrated).

If N3 fails, the verdict is: *alpha is an input of the model and cannot be derived from this action*.
No form is compared with 1/alpha. The numbers 9 and 10 play no role.
Known before: the sum of squares 4/3 for the charges of the five letters.

## 2. Answer in short

**The size is not supplied. With the book's own action, alpha is an input of the model.**

- The state space supplies the *ratios* between charges, and a natural sum of squares (Q,Q).
- The size needs one more number: the coefficient in front of the photon's own term. The book's action has no such term, and nothing in the book fixes its coefficient if it is added.

## 3. The list

Charges: 1/(d−1) on d − 1 letters of V, 0 on the last one, −1/e on the letters of W. n = d + e ≥ 3.

| Form | General d, e | Standard Model | Supplied without a choice? |
|---|---|---|---|
| The letters alone, (Q,Q) | 1/(d−1) + 1/e | 4/3 | Up to an overall factor |
| F-a, all states | 2^(n−2) (Q,Q) | 32/3 | Up to an overall factor: which states are counted |
| F-a, even part (one generation) | 2^(n−3) (Q,Q) | 16/3; three generations 16 | The same |
| F-b, category trace, all states | one value, the same for both sides of the trace | (q+1)²(5q⁴+14q²+5)/(9q³) | **No**: which states, the direction in V, the overall factor |
| F-b, one half of the states | the same for both sides if n is even; two values if n is odd | (q+1)²(4q⁴−3q³+7q²+3q+1)/(9q³), and its image under q → 1/q | **No**, for the same reasons |
| F-c, full turn | exponent 2ab/(Q,Q) | 3ab/2 | Only with the premise that all charged strands cross with one scale (#22840) |
| F-d, curvature squared in tr D⁴ | c₄ q⁻⁴ times a trace of Q² | the same | **No**, c₄ is free, see section 4 |
| F-e, weights q^(2k) on g generations | F-a times q^(g−1)[g] | factor q²[3] | Only with that weight as a premise |

- **About F-b.** The electric charge contains the difference between the two letters of V. This is not a process of the category, so F-b is not a trace of the category: it depends on the direction chosen in V. The complement of a set of letters has the opposite charge and the inverse weight. So changing the side of the trace is the same as taking complements. For odd n this exchanges the two halves, and only then does one half have two values.
- **F-a is the same for all charges up to one factor.** So it gives ratios, such as the weak share 3/8 already in the book, and not a size.
- **On D itself.** The book's operator acts on the object A and not on one generation. Taking the trace over a generation in F-d is one more premise.

Exact check: `docs/audits/scripts/unit_of_charge_check.py`. The general formulas are checked for d = 2, 3, 4 and e = 1 to 4. By hand: in the sum over all subsets each letter occurs in half of them and each pair in a quarter, so the sum of squares is 2^(n−2) [(Q,Q) + (sum of Q)²], and the sum of Q is 0.

## 4. Is the coefficient fixed by the book?

- **N2 fails.** The canonical action contains tr D², which is linear in the curvature. The first term quadratic in it is q⁻⁴ tr(X⁴) in tr D⁴, and tr D⁴ is not part of the action (`prop:qou-canonical-action`, `rem:dirac-power-expansion-action-terms`).
- **N3 fails.** If tr D⁴ is added, with the coefficient of tr D² kept at 1, its coefficient c₄ is a new free number. That proposal (`2027-01-02-quartic-canonical-action-proposal.md`, section 0) leaves both coefficients free; only c₄ matters here. What is free is c₄ relative to the source term, which has coefficient 1. No overall factor removes it, because the action is not unique up to a factor (`qou-canonical-action-scale`). The weight q⁻⁴ comes with the operator and is fixed; c₄ is not.
- **c₄ cannot be hidden in the field,** if the field is the connection of the charge line. The line is carried a whole number of times, so the charges are fixed numbers and the field cannot be rescaled. With kinetic coefficient c and norm N, two sources exchange j²/(cN). Every positive value is reached by exactly one c.
- **The other two places do not fix it either.**
  - *Spectral action* (item 5 of `thm:generic-qou-completeness`): the corresponding coefficient carries the moment f₀ of the cut-off function, which is an input. f₀ is named only in the Lean file of that item, `QOUSpectralActionHeatKernelExhaustionAndUnwantedTermsBridge.lean`.
  - *N64*: the quadratic gauge action is assumed, and its dimensionless couplings must lie in the vacuum ring. This restricts the value and does not choose it.
- **Given N64 (four dimensions, tree level), N4 is not the obstacle.** There the coefficient has no unit, so no length or area has to be chosen. On a surface it carries a length, and N4 is an obstacle. Beyond the leading order the value depends on the scale at which it is read.

## 5. Are the contributions of the states a finite sum?

- **Over generations: yes**, because there are finitely many states. With the weight q^(2k) the sum is q^(g−1)[g].
- **Over an unlimited clock: no** in the book's range q > 1. The sum of q^(2k) converges only for q < 1, where it is 1/(1 − q²).
- In both cases the sum multiplies the free coefficient. It does not replace it.

## 6. Verdict

| Test | Result |
|---|---|
| N1 | Holds only up to an overall factor (F-a) |
| N2 | Fails |
| N3 | Fails |
| N4 | Not an obstacle, given N64 |

**Alpha is an input of the model and cannot be derived from this action.** This is about the action as written. It does not exclude another rule that fixes the coefficient.

**What such a rule would have to do.** In this list only F-c ties the size of a charge to q and has no free coefficient. It needs three premises that are not derived: one scale for all crossings; that a full turn *is* the exchange of a photon; and that the neutral part of the turn is absent at long distance. The value 3/8 of the weak share rests on the first of them too, so it is no independent support. The second is the step named as open in #22840 and in `rem:weak-mixing-angle-what-is-missing`.

## 7. Literature

- A. H. Chamseddine and A. Connes, Comm. Math. Phys. 186 (1997) 731: the Yang–Mills term appears in the fourth-order coefficient. In A. H. Chamseddine, A. Connes and M. Marcolli, Adv. Theor. Math. Phys. 11 (2007) 991, the trace fixes the ratios of the three couplings, and f₀ sets their common size. Cited from general knowledge, not read again for this note.
- In the corpus: `2026-12-24-alpha-from-the-postulates.md` (q is an input), and `prop:weighted-trace-action-exchange` (a charge is exchanged with one over its norm).

No new Lean file: the exchange with one over the norm is already a result of the book.
