# N64 mass clause: |Q| is the gap of the Reeb second difference (2026-12-20)

Thread "Explore q phase transitions for BAO and little red dots", on the owner's ask of 2026-12-20 11:48Z ("Try to close gaps in N table using new result"). Narrowing only; N64 is not retired.

## Literature

- Kaluza (1921), Klein (1926): momentum n along a compact fifth direction appears in four dimensions as a mass term growing with |n|; the lightest charged mode carries |n| = 1.
- On a lattice the continuum n² is replaced by the second difference, 2 cosh(nλ) − 2 for a dilation step e^λ (the same symbol N64 already uses along a root wall, 4 sinh²(λθ/2)).
- Corpus: `QOU/Core/ReebWeightGrading.lean` (weight grading, Reeb step φ_u multiplies weight n by uⁿ); `docs/audits/2026-12-03-reeb-thermal-vs-charge-circle.md` (the Reeb weight is the charge label; the dilation reading u = q > 1). Neither states the second difference or its gap.

## What is proved (`QOU/PreTranscription/T2ReebMassGap.lean`)

| Lean | Statement | Ring |
|---|---|---|
| (`stepMap_of_mem`, existing) | on weight n, φ_u + φ_{u⁻¹} − 2 acts by uⁿ + u⁻ⁿ − 2 | any commutative ring |
| `secondDiff_one` | at n = 1 the scalar is (u − 1)² u⁻¹, i.e. \|Q\| at u = q | any commutative ring |
| `secondDiff_sub_unit` | qⁿ + uⁿ − (q + u) = (qⁿ − q)(1 − u^{n+1}) when qu = 1 | any commutative ring |
| `unit_lt_secondDiff` | 1 < q, n ≥ 2 ⇒ q + u < qⁿ + uⁿ | ordered commutative ring |

Weight 0 gives 0, so the smallest nonzero value of the Reeb second difference is the unit-weight value |Q| = (q − 1)²/q.

## What this does to N64

N64's second clause takes the lattice mass term to be |Q|. With the results above, that clause is equivalent to: the lattice field has Reeb weight ±1 (unit charge), and the Reeb direction contributes its second difference to the lattice Laplacian. The number |Q| is then the gap, not a separate input. The field's weight is still a choice, so the clause is narrowed, not derived. The owner approved the rewording on a card (2026-12-20 12:49Z), and the N64 row of `intro-named-choices.md` now carries it.

No measured value enters.
