# Two gears and the trilogarithm: does the Dirac operator give the photon's term?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, 2027-01-02, relayed by the swarm manager: *"need D^4 was also a Li_3 or so..."*.
This follows `2027-01-02-size-of-a-unit-of-charge.md`: the book's action leaves the coefficient of the photon's term free.

## 1. Rules, fixed before the checks

Let T be the clock on a state space H of a charged strand, Z(n) the trace of T^n on H, and x the holonomy of the charge line.

- **R1.** The sum over closed lines with n turns is the sum of x^n Z(n)/n. This is the logarithm of a determinant.
- **R2.** *One gear* means Z(n) = 1/(q^n - q^-n). *Two gears* means the square of that. The number of gears must come out of H. It is not put in.
- **R3.** Three sources of a second gear are tested: the fourth power D^4; the strand together with its partner; a second independent clock number.
- **R4.** The photon's term is the second derivative in ln x at x = 1, summed over the states of one generation with their charges.
- **R5.** Before any number is computed, all of these must be fixed by the book: the state space H, the step of the clock, bosons or fermions, the spin factor, the factor in front, the number of generations, and the term that is there without matter. If one is not fixed, it is listed as a choice, and **no number is computed**.

Nothing is compared with 1/alpha. The numbers 9 and 10 play no role.

**Correction, added later.** The clock used below is the dilatation of the quantum plane. The book defines one turn differently, as the time operator T. That a closed line makes one turn each time it closes is a premise. Under it the quantum plane gives no exact gears, and Li_2 in the limit. See `2027-01-02-the-closed-charged-line.md`. What is said below about the dilatation stays true.

## 2. Answer in short

1. **Yes, there is a Li_3, and the book's quantum plane supplies both gears.** They are its two coordinates.
2. **The fourth power is not where the second gear comes from.** A power of D changes the step of the clock or the factor in front, not the number of gears.
3. **The owner's link is right in another sense.** The second derivative of the Li_3 function and the quadratic curvature term of tr D^4 stand at the same place in an action: both multiply the square of the field.
4. **It gives the part of 1/alpha that comes from matter.** The part that is there without matter stays free, unless one assumes that it is zero.
5. **No number is computed.** Most of the items of rule R5 are not fixed by the book.

## 3. Where a second gear can come from

| Source | Result |
|---|---|
| A single tower of states q^-(2k+1), one for each k ≥ 0 | One gear: Z(n) = 1/(q^n − q^-n), so Li_2 |
| The fourth power | No gear: log det D⁴ = 4 log det D |
| Strand with its partner, as a sum of the two | No gear: the two traces are added |
| Strand with its partner, as a pair | The traces multiply, so two gears. But the charges Q and −Q cancel, x drops out, and nothing is left to differentiate |
| Functions on r quantum coordinates | r gears: the sum of binom(k+r−1, r−1) t^k is 1/(1−t)^r |
| A finite set of g generations | No gear in the denominator: the factor is q^(g−1)[g], in the numerator |

**General model.** Functions on the coordinates of a strand of degree r give r gears, and in the limit q → 1 the function Li_(r+1). So Li_3 belongs to a strand of degree 2, in the Standard Model to V. A strand of degree 3 would give Li_4.

**The book's quantum plane, exactly.**
- The part of degree k has k + 1 states, and the covariant Laplacian is q^(k+1) + q^-(k+1) there (`prop:q-laplacian-diagonal-by-degree`).
- Its square is q²Λ + q⁻²Λ⁻¹ + 2, with Λ the dilatation (`q-casimir-from-dilatation`).
- The half q⁻²Λ⁻¹ is the clock q^(−2(k+1)). Its trace over the plane is exactly 1/(q^n − q^-n)². These are the two gears with the step asked for.
- **Here a square does enter.** For the decaying half q^-(k+1) of the Laplacian itself the step is half as large, and the trace is 1/(q^(n/2) − q^(−n/2))². The Laplacian is the sum of two halves, and its own powers do not have this trace. Taking only the decaying half as the clock is a further choice. So going from the second to the fourth order doubles the step and keeps two gears. This reads the Laplacian as the square of a Dirac operator, which I did not find stated in the book.

## 4. The photon's term

With Z(n) = 1/(q^n − q^-n)², let W(x) be the sum over the states of one generation of the sum of x^(Qn) Z(n)/n.

- The second derivative in ln x at x = 1 is the sum of Q² times S(q), with S(q) the sum of n/(q^n − q^-n)² over n ≥ 1.
- For q > 1 it is finite. For q → 1 it grows like ln(1/ln q)/(4 ln² q), which is the usual logarithm of a running coupling. The next term is a constant: 4 ln² q · S(q) − ln(1/ln q) tends to 0.8840685 (numerical; it agrees with 1 + γ − ln 2, not proved). So the logarithm alone is not the value.
- The sum of Q² over one generation is 2^(d+e−3)(1/(d−1) + 1/e), and 16/3 in the Standard Model (note before this one).

**With [n] in place of q^n − q^-n** the sum is multiplied by (q − 1/q)². The trace of a clock gives the form without this factor. The form with [n] is that trace divided by its value for one turn, so it is the trace per unit of volume of the plane.

## 5. What the book fixes (rule R5)

| Item | Fixed? |
|---|---|
| State space H | **No.** The quantum plane is in the book. That each charged strand carries functions on it as further states is a premise |
| Step of the clock | **Under a premise, as T** (see the correction at the top). For the dilatation used here: no. Λ⁻¹ alone, without the shift by one, gives 1/(1 − q^(−2n))², and then the sum at x = 1 diverges. The Laplacian and its square give two further steps |
| Bosons or fermions | **No** for this sum. The earlier Form C note has the same choice as a premise |
| Spin factor | **No** |
| Factor in front (4π and the like) | **No.** It comes with the definition of alpha in a continuum theory |
| Number of generations | Three in the Standard Model; free in a general model |
| The term without matter | **No.** See section 6 |

So by rule R5 no number is computed.

## 6. Is this about 1/alpha, or only about how it runs?

**Only about the part that comes from matter and its dependence on the holonomy.** A term c (x + 1/x − 2)/2 can always be added to W. It is a function of the holonomy x, and it adds the constant c to 1/alpha. Away from x = 1 it also changes how W depends on x. (For a small field it is the usual c (ln x)²/2, which is not a function of x on a circle.)

- *In the literature* the same term is there: Nekrasov's five-dimensional prepotential has Li_3 (his formula 2.1) and allows "a quadratic piece, corresponding to the finite bare coupling".
- *In the book* there is one opening. The canonical action has no photon term at all. If one assumes that none is added, and that the sum over matter is the action, then c = 0, and the whole photon term comes from matter. This is the idea of an induced coupling.
- These two premises would turn the missing term of the action, which was the obstacle in the note before this one, into a reason. They are **not** derived: the book has no rule that sums over matter to obtain an action.

## 7. What was settled before

| Place | What it says |
|---|---|
| `2026-07-05-alpha4pi-coefficient-derivation-attempt.md`, S4.4 | The ζ(3) of the resolved conifold is a universal constant with a free normalisation. Tested as a source of the two-loop coefficient; no form is forced. That is the value of Li_3 at x = 1, not its second derivative |
| `2026-12-13-formc-two-loop-coefficient.md` | ζ(3) − Li_3(q⁻²) in the two-loop term stays conditional. Li_3 comes there from a line of bosons in two flat dimensions: again two coordinates |
| `prop:bring-trilog-imaginary-tate-rational`, `k-theory-period-rosetta` | About Li_3 at fifth roots of unity. No statement about a coupling |
| `sm-params-gauge-couplings` | The open two-loop remainder is expected to be of weight three |

I found no earlier test of the second derivative of a two-gear sum as the photon's term. So it was not tested and did not fail.

## 8. Verdict

| Question | Verdict |
|---|---|
| Does D or D⁴ give two gears? | No |
| Does something in the book give two gears? | Yes, one quantum plane. That matter lives on it is a premise |
| Is 1/alpha the second derivative of a Li_3 function? | Possible, and only with two premises: there is no photon term without matter, and the sum over matter is the action |
| Does this give a value? | Not without the choices of section 5 |

**The next step that would help** is not a number. It is one rule for the closed charged line in the book: which states it runs over and with which clock. That would fix the first four items of section 5 together.

## 9. Checks and literature

- `docs/audits/scripts/two_gears_check.py`, exact, series to order 24. The binomial sums are the standard ones. The growth for q → 1, the two rows on the partner and the remark on [n] are by hand.
- N. Nekrasov, [hep-th/9609219](https://arxiv.org/abs/hep-th/9609219), section 2.1.1, read for the formula and the quoted sentence. It is for a supersymmetric theory, which the book is not.
- N. Nekrasov, hep-th/0206161, section 4.1, in the library: the same sums as a trace over the states of particles on a circle with two rotations.
