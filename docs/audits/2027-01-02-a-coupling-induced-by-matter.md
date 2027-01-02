# A photon term that comes only from matter

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Asked by the swarm manager, after the owner's "need D^4 was also a Li_3 or so...". Follows `2027-01-02-two-gears-and-the-trilogarithm.md`.

## 1. The rule, fixed before it is evaluated

**Premises.** Each is a choice, and none is derived from the axioms.

| Nr. | Item | Fixed to | Why this one |
|---|---|---|---|
| C1 | Term without matter | none | The canonical action has no term quadratic in the curvature. This is the book's action as it stands |
| C2 | Operator | logarithm of the determinant of the twisted Dirac operator over the matter | The standard way in which matter gives a photon term. The book has no such rule |
| C3 | States | functions on one quantum plane, for each charged state | The one place in the book found to give two gears |
| C4 | Clock | q^(−2(k+1)), the decaying half of the squared Laplacian | The step without the shift diverges. The step of the Laplacian itself is half as large: same rule with q^(1/2) for q |
| C5 | Statistics and spin | spin-1/2 matter, half the count for one chirality | The matter of the Standard Model |
| C6 | Generations | g equal copies | The axioms take equal copies |
| C7 | Charge trace | ordinary trace of Q² over the even part of the exterior object | The charges are whole numbers of the line |
| C8 | Per unit of volume | divide by Z(1), the trace for one turn | An action has a coefficient per volume. The trace of a clock grows with the volume of the plane |
| C9 | Factor in front | 2/(3π) for each Dirac fermion of charge 1 | The logarithm for q → 1 must be that of one fermion loop in four dimensions. Imported from the classical theory |

**The rule.** The induced coefficient is

I(q) = (2/(3π)) · (half the sum of Q² over g generations) · s(q), with s(q) the sum over n ≥ 1 of n/[n]².

**Tests.**
- **T1.** I(q) is finite for q > 1.
- **T2.** Is there any constant factor for which I(q) equals q[a][b] with whole numbers a, b as a function of q? This does not use C9.
- **T3.** How much does the value change when C4, C6 or C8 is changed?

The value is reported whatever it is. It is not compared with a measured number.

**What was known before this commit.** From the growth for q → 1 in the note before this one I had a rough value of the sum near the book's q. So the value is not blind. C8 and C9 were chosen for the reasons given in the table.

**This is a test and not a prediction.** The value 5.358 below belongs to nine chosen premises, and nothing in the book selects them.

**Correction, added later.** C4 is not the book's own turn, which is the time operator T (`2027-01-02-the-closed-charged-line.md`). So the value below belongs to the rule as committed and not to the book's clock. T2 holds for the book's turn too, if the strength of the line is a fixed positive power of q.

## 2. Result

| q | s(q) | I(q), three generations of the Standard Model |
|---|---|---|
| 1.01 | 5.49 | 9.33 |
| 1.1099785828 (the book's value) | 3.1559 | **5.358** |
| 1.5 | 1.89 | 3.21 |
| 2 | 1.48 | 2.51 |
| large | → 1 | → 16/(3π) = 1.70 |

- **T1 passes.** The sum is finite for q > 1.
- **T2: no.** For q → 1 the sum s(q) grows without bound, because its first N terms tend to 1 + 1/2 + ... + 1/N. But q[a][b] tends to ab. So no constant factor makes the two equal, for any a and b.
  For the rule as committed no limit is needed: each term with n ≥ 2 falls when q grows, and q[a][b] rises. So they cannot agree for any positive factor, even after adding a constant (Lean, `MatterTermNotIntegerFormula.lean`: `sum_anti` for the first N turns, `not_integer_formula`). For the variant C6 the limit q → 1 is the argument.
- **T3: the value depends strongly on one choice.**

| Changed choice | Value at the book's q |
|---|---|
| As committed | 5.358 |
| C4, half the step | 6.520 |
| C6, clock weight q^(2k) on the generations | 6.697 |
| C8, without dividing by the volume of the plane | 122.6 |

All three variants also grow without bound for q → 1, so T2 fails for them too.

**On the last row.** Dropping C8 changes the result by the factor 1/(q − 1/q)², about 23. It gives a large number. That is no reason to prefer it: the coefficient of an action is per unit of volume, and C8 was fixed for this reason before the evaluation. The unit of volume is itself a convention: 1/(4 ln² q) has the same limit as Z(1) and gives 5.338 in place of 5.358.

**What C9 does not fix.** It fixes the factor of the logarithm only.
- At the book's q the logarithm gives 3.84 of the 5.36. The other 1.52 depends on which length stands inside the logarithm. That is the free constant of the two-gears note again. So C1 and C9 are not independent, and 5.358 is to that extent a convention. T2 is not touched.
- C3 and C9 do not describe the same particle. Functions on one plane use two letters. A field in four real dimensions also depends on the conjugate letters. So the match is a match of growth only.

## 3. The book's repository has a second version of the same idea

`2026-12-29-charged-strand-response.md` computes the same kind of term for a strand that hops on the lattice of N64, with the rest term 2(q + 1/q − 2). This is the earlier response series.

- There too the response falls strictly as q grows. This is proved in Lean for a strand without spin (`response_strictAnti`, `response_not_constant`).
- Its value for a strand of spin 1/2 and charge 1 at the book's q is 0.4102, numerical. The squared charges of the Dirac fermions of three generations add up to 8, so the lattice version gives 3.28.
- So two rules with different state spaces, both normalised per volume, give 5.4 and 3.3. The values differ, so the value is a property of the chosen state space. That both grow with the same logarithm is no support, because C9 sets it here.
- That note also says why no choice of matter should be made to reach a wanted number: it would be a fit.

## 4. Verdict

| Question | Verdict |
|---|---|
| Can matter alone give the photon's term? | Yes, as a rule with nine premises (C1 to C9). None is derived |
| Is the result the formula q[9][10]? | **Refuted as a function of q,** for every constant factor and for the three variants tested |
| Does it fix alpha? | No. The value depends on the state space and on the normalisation |

**So the induced route does not explain q[9][10].** If matter does give such a term, it is an addition to the book's formula and not its source. The earlier note says the same: the formula contains no such term, and this is a tension in the formula.

**What remains open.** Two other sessions look at the state space (one plane or two) and at a self-consistent strength. T2 applies to any rule whose sum contains the logarithm of a massless charged particle for q → 1, whatever its state space, if the logarithms do not cancel. Charged particles of spin 1 have a logarithm of the other sign. A self-consistent rule is not covered.

## 5. Checks

- `docs/audits/scripts/induced_coupling_check.py`, in fractions, each sum enclosed to 1e-20. T2 is in Lean for the first N turns, and by hand for the limit N → ∞ and for q → 1; the script also checks that s falls and q[a][b] rises for 20 values of q and a, b up to 12.
- The matching in C9 is textbook material (one fermion loop), not read again for this note. It is a matching in kind: the number n of turns plays the part of the length scale.
- The 0.4102 is taken from the earlier note and was not computed again.
