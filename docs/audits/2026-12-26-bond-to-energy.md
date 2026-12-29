# From the bond e to an energy (2026-12-26)

Issue #20265, bean `qou-djv9`. No measured value is used. Lean: `QOU/Nuclear/BondEnergyPerContact.lean`, over commutative rings. `d = q + q⁻¹`, `e = q − σ`.

**Verdict.** The bond now comes out of the action up to a scale (`TwoStrandReebBond`, asymmetry thread). That does not yet give the binding energy of a nucleus.
Fixing the scale, the sign or the clock momentum does not close the gap.

## Literature
Not new as algebra. The two-bond result is the standard Temperley–Lieb relation on three strands. That neighbouring singlets cannot all be full is known as frustration
or monogamy of entanglement (one web search; found e.g. arXiv 1501.04642, abstract not checked in detail). What is specific here is the application to the paper's operator.

## 1. An energy of the total isospin
Let the energy be any function `E` of total isospin on one level and branch, zero at isospin 0. This covers N, P and both forms of the Hamiltonian, on constant sections (first-principles thread).
The binding of `A` nucleons is `A·E(1/2) − E(T)`.

| Statement | Lean |
|---|---|
| At isospin 0 the binding is proportional to `A` | `binding_zero` |
| If two and four nucleons both have isospin 0, four bind exactly twice as much as two; any other ratio `r` forces `(r − 2) ε = 0` | `ratio_forced` |
| One energy `ε` per touching pair (1 and 6 pairs) forces `4 ε = 0` | `per_contact_impossible` |
| If the energy depends on a level and branch only, one energy per pair needs `2u = 5ε`, `w = 4ε`: a choice of levels made for the purpose | `per_contact_impossible_levels` |

That the deuteron and helium-4 have isospin 0 is a hypothesis.

## 2. Two bonds that share a strand
| Statement | Lean |
|---|---|
| Both full on one state `x`, an element of the algebra: `d (d² − 1) x = 0` | `two_full_bonds` |
| `S = e₁ + e₂` satisfies `((S − d)² − 1) S = 0`; its values are 0, `d − 1`, `d + 1`, not `2d` | `bond_sum_cubic`, `bond_sum_value` |

So the full bond energy per contact does not follow. An equal, smaller share is not excluded.

## 3. Keeping only touching pairs is not enough
To leading order at `q = 1`, one strand per nucleon, the main term is `3A + Σ (2 − 4 eᵢⱼ)` over all pairs (first-principles thread, by hand; a hypothesis here). Up to four
nucleons all pairs can touch, so a rule for touching pairs changes nothing there. The total bond is 2 for two nucleons and 6 for four, a ratio of 3 (`all_pairs_touch`), and the
main term itself keeps the ratio 2.

## 4. What production does
Production is not one energy per pair. It adds weights for faces, tetrahedra, hinges and octahedra (`binding_block_multiplicative.py`). None of these comes from the operator above. By
`ratio_forced`, no choice of scale can make this operator reproduce them for the first two isospin 0 nuclei, unless their ratio is 2.

## 5. Missing statements
1. Why only touching pairs, or pairs weighted by distance, count. Nothing given links two sites (Pauli ladder thread). The ruled fall-off with the pion length supplies a weight if read as a factor on `e`.
2. For pairs that are not neighbours in the word: over or under. At least 3 of the 6 pairs of a tetrahedron, since four strands in a row have 3 neighbouring pairs.
3. The state of the nucleus.
4. Ordinary spin, independent of isospin. With isospin alone, section 3 fixes the first nuclei.
