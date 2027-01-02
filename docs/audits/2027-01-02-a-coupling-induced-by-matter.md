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
