# The action's main term gives an unpaired proton and neutron nothing of their own (2026-12-26)

Issue #18350, beans `qou-o16c`, `qou-r6r0`, `qou-8d6i`. No measured value is used or compared. Write `d = q + q⁻¹`.

**Verdict.** With this operator, the last proton and the last neutron gain the same from each other in an odd–odd nucleus as in an even–even
one with the same `N − Z`. There is no separate odd–odd term. This is about the operator alone. It does not say what a nucleus does once exclusion and spin select its isospin.

## Literature
The gain is the binding double difference of Zhang, Casten and Brenner (1989). The cusp at `N = Z` is known as the Wigner energy (Satuła et al. 1997).
Neither is held in `library/`, and neither is used here. In the corpus, `2026-12-07-odd-odd-nz-sign.md` found the same for any term that sees total isospin
alone: such a term favours the odd–odd `N = Z` nucleus over its neighbours in the same isobar.
`2026-12-19-np-pair-double-difference.md` found no stable isospin-0 pair term in production.

## Input, not proved here
1. The main term commutes with every morphism, and on total isospin `n/2` its value is `c (qⁿ⁺¹ + q⁻ⁿ⁻¹ − d)`. This comes from the first-principles chain
   (project note, sections 5a; `mainTerm_natural` is proved in Lean there, and the value rests on the standard eigenvalues of the double braiding).
2. A nucleon is an isospin doublet in three strands. The embedding is a morphism, so on `A` nucleons the main term sees only the total isospin.
3. The interaction is the value on the whole minus the `A` single values.

## Proved
`QOU/Nuclear/MainTermUnpairedPair.lean`, any commutative ring with `q p = 1`, except the last row (ordered ring, `q, p > 0`).

| Statement | Theorem |
|---|---|
| Two nucleons: isospin 1 minus isospin 0 is `c d (q − q⁻¹)²` | `inter_triplet_sub_singlet` |
| Least isospin: the last pair's gain is unchanged by `(N, Z) ↦ (N + k, Z + k)` | `lastPair_low_add` |
| Its value onto `N = Z` is `−2c (d − 2)(d + 1)` | `lastPair_low_diag` |
| Its value onto `N = Z + m + 1` is `−c (d − 2)(qᵐ⁺² + q⁻ᵐ⁻²)` | `lastPair_low_off` |
| Greatest isospin: the gain depends on `N + Z` alone | `lastPair_high` |
| The levels do not decrease with isospin | `level_le_succ` |

The step `k = 1` turns an even–even nucleus into an odd–odd one. For real `q > 0`, the sign of `c` decides whether the least or the greatest isospin is lowest. Both cases are in the table.
All values vanish at `q = 1`.

## What stays open
* The scale `c`, its sign, and the step from the main term to an energy.
* Which isospin a nucleus occupies. Exclusion with ordinary spin and position can make this depend on whether `N` and `Z` are odd. That is the only way
  left for an odd–odd effect with this operator, and none of the three is in it.
* The other candidate, one bond `e = q − σ` per pair of neighbours. Its value depends on the inner isospin channels of the nucleons, which the paper leaves free.
