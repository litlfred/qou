# A left doublet and a right singlet when the Higgs braid is inserted

Bean `qou-wkcd`. It continues `2026-12-27-chirality-strand-parity.md`, which assumed that weak isospin acts on every strand. litlfred, 27 December: there is no reason for that in general, and inserting a braid into a braid forces a rearrangement and a new minimum of the categorical action. Here isospin acts on an unknown set `S` of strands. No measured value is used and no paper text is changed.

**Answer.**

1. **Not every strand, but all or none along a crossing.** If a crossing, or any power `σ^k` with `k ≥ 1` and `q > 1`, commutes with isospin, then isospin acts on both strands it joins or on neither. So `S` is a union of connected pieces of the braid.
2. **The parity rule stays, for the acted strands.** A doublet has an odd number of acted strands and a singlet an even number. The number of all strands does not matter.
3. **No rearrangement turns the doublet into the singlet.** Products, sums and multiples of letters that commute with isospin commute with it too. The paper's rule for the minimum, the q-ILP (fewest crossings among the confined braids), returns a braid on the same strands. So it keeps the total `2T³`, and a doublet stays a doublet as a whole.

   The word need not stay connected. For example, a gluon pair inserted on an inverse crossing of the nucleon core gives `σ₀σ₁⁻¹σ₀·σ₁²·σ₁⁻¹σ₀σ₁⁻¹ = σ₀²`, which leaves the third strand loose (found in the review of the vertex operators). Point 1 then holds on each piece, and the parity rule too. If all three strands are acted on, the loose strand is a doublet and the other two strands can be a singlet. The doublet has moved to the loose strand; it has not gone.
4. **The insertion itself must bring an odd number of acted strands.** The smallest case is one acted Higgs strand. Matter with one strand plus one Higgs strand gives two strands, where a singlet exists.
5. **On those two strands the least value is the singlet.** An even power of the crossing, such as the Higgs word `σ⁸`, has the value `q⁻⁸` on the singlet and `q⁸` on the triplet.

So there are two ways to have a singlet on a connected word with three strands, such as the electron. Either isospin acts on none of its strands, or an odd number of acted strands is attached to it. It can't act on some of the three.

Points 4 and 5 agree with the ruling of 21 November that the right-handed field is matter and Higgs together.

So a braid that falls apart gives a third way to a singlet: two strands can be one while the loose strand carries the doublet away.

## A conflict with the paper

`def:higgs-boson` and `conj:higgs-t28` say that the word `σ₀⁸` on two strands carries the Higgs doublet. By point 1, isospin acts on both of its strands or on neither. By point 2, neither case contains a doublet: two acted strands give a triplet and a singlet, and none gives singlets only. So:

> If weak isospin is an `su(2)` on strands and the word commutes with it, `σ₀⁸` on two strands does not carry a doublet.

The word can still be the crossing between a matter strand and a Higgs strand, which is how points 4 and 5 use it. Then the doublet is the Higgs strand, not the word. litlfred chose this reading on 27 December: the doublet is one strand, and `σ₀⁸` is kept for the mass, as `σ₀⁴` is for W. `HiggsDoubletStrand.lean` proves the split for the pair `V_L ⊗ V_R`: weak isospin on the left strand gives a doublet, the crossing commutes only with isospin on both strands.

## What is proved and where

Lean: `folio/quantum-observable-universe/lean/QOU/Confinement/IsospinUnderInsertion.lean`, over a commutative ring, ordered where `q > 1` is used.

| Point | Lean |
|---|---|
| 1 | `swap_weight`, `letter_all_or_none`, `pow_eq`, `coeff_pos`, `power_all_or_none` |
| 2 | `acted_doublet_odd`, `acted_singlet_even` |
| 3 | `add_invariant`, `smul_invariant`, `comp_invariant`, `entry_weight` |
| 4 | `insertion_parity`, `no_doublet_to_singlet` |
| 5 | `even_power_least_on_singlet` |

Only the diagonal element of the `su(2)` is used. That is enough for the negative statements, because an operator that commutes with all of isospin commutes with it.

## Limits

- Point 1 asks that every letter commutes with isospin. A whole word can commute with isospin on one strand although its letters don't, for example `σσ⁻¹`. The condition on letters is what a rearrangement needs, since it cuts the word at any place.
- At `q = 1` an even power of the crossing is the identity, and point 1 says nothing about it.
- Point 5 compares the values of one crossing word on two channels. It says which channel is lower, not which word is least. The q-ILP picks the word. On two strands all braids commute, so moving or conjugating `σ⁸` leaves it as it is.
- The q-ILP doesn't say on which strands isospin acts. It chooses a word, and `S` is a separate input.
- Which side, left or right, is the doublet isn't derived here.
- That the eigenvalues of `σ` are `q` on the triplet and `-q⁻¹` on the singlet is already on main (`RightHandedSingletChannel.lean`).

## Literature

Points 2 and 4 are the classical fact that the centre of `SU(2)` acts by a sign on each doublet, applied to the acted strands. Point 1 is elementary. In the Standard Model the mass term joins a left doublet, a right singlet and a Higgs doublet for the same reason. This is from memory; I did no new search.
