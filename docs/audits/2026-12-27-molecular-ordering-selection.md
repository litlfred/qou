# What the ordering of strands selects in H₂, CO₂ and CH₄

Date: 2026-12-27. Beans `qou-5mbg` (CH₄), `qou-fycw` (H₂), `qou-j1of` (CO₂). Lean: [`QOU/Observations/MolecularOrderingSelection.lean`](../../folio/quantum-observable-universe/lean/QOU/Observations/MolecularOrderingSelection.lean), over an ordered commutative ring, no logarithm, axioms `propext`, `Classical.choice`, `Quot.sound`.

Three conjectures say that the ordering of strands with the least `Φ₁` has the symmetry of the molecule. For H₂ the selection holds and is proved. For CH₄ it is false as stated. For CO₂ the straight and the bent order tie.

## 1. What `Φ₁` is here

`conj:h2-lp-dual-binding` writes the program out: a chain of three letters, one for each pair of neighbouring strands, and `Φ₁` the sum of the logarithms of their traced values. Each generator occurs once, so the product of the three values is the Markov trace of the word. Least `Φ₁` is therefore least product, and no logarithm is needed. For a letter `a σ + b` the value is `a z + b`, with `z = q³/(q² + 1)`.

## 2. CH₄: `conj:ch4-lp-dual-binding`

The conjecture says that the least ordering is symmetric under the four hydrogens, and lies strictly below every other one.

- An ordering is a line of 26 different strands. Exchanging two hydrogens always gives a different ordering, so none is symmetric (`relabel_ne`).
- The exchanged ordering has the same `Φ₁`, because the four hydrogens are alike. So no ordering is the only minimiser (`no_strict_minimiser`). This holds for every `Φ₁` that treats the hydrogens alike, not only for the chain.
- Reading "symmetric" as "at equal distances in strand space" (`rem:ch4-tetrahedral-symmetry`) does not help. No three positions on a line are at equal distances, so four hydrogens cannot have six equal separations (`no_equidistant_triple`).

What survives is the proved step: if the four bond energies are equal, the total is four times one of them. A single line of strands cannot carry the tetrahedron.

## 3. H₂: `conj:h2-lp-dual-binding`

The conjecture says that `[p₁, e₂, p₂, e₁]` is least, and that it lies below two separate atoms. The program ranges over the orderings that keep the covalent constraint: the shared electron is linked to both protons. In the chain that means an electron with a proton on each side (`Linked`). Eight of the 24 orderings have one, and in all eight protons and electrons alternate.

**Criterion** (`interleaved_least_iff`). For positive letter values, the interleaved ordering is least exactly when the letter between the atoms is at most the letter inside an atom.

**With the letters of the conjecture it holds, for every `q > 1`.** The conjecture gives the letter between atoms the eigenvalues `(q, -q⁻¹)`, that is `σ`, and the letter inside an atom `(q⁵, -q⁻⁵)`, that is `σ⁵`.

| Statement | Lean |
|---|---|
| The values are ordered: `σ⁻⁵ < σ⁻¹ < σ < σ⁵` | `letters_lt` |
| The interleaved ordering is least | `interleaved_least` |
| It lies below two separate atoms, so `y_cov* > 0` | `interleaved_lt_separated` |

This settles the selection that the conjecture leaves open. It agrees with the ordering found by `computations/h2-integer-lp.py`, section 6. "Least" is not "only": `[e₂, p₁, e₁, p₂]` has the same letters.

**Three points in the paper's text need care.**

1. *The reference value.* The separated atom is written `V^H = q⁻⁵ - q⁵(q - q⁻¹)`, about 0.241 at the model's `q`. That is not the traced value of the letter used in the molecule, which is about 1.121. With 0.241 the binding is negative (the script says so too). `interleaved_lt_separated` uses the traced value on both sides.
2. *The constraint is needed.* Without it `[e₁, p₂, p₁, e₂]` lies lower (`constraint_needed`).
3. *The sign is needed.* The crossing table writes the attraction as `σ⁻¹`. With `σ⁻¹` and `σ⁻⁵` two atoms side by side lie lower (`sign_needed`), wherever the value of `σ⁻⁵` is positive, as it is at the model's `q`. So the two places in the paper use different letters, and only one of them binds.

## 4. CO₂: `conj:co2-lp-dual-binding`

`rem:co2-linear-geometry-and-d0` says that `O C O` lies below `C O O`, because the oxygens are farther apart. In the chain only neighbours count, and the letters between atoms see the species and not the atom. If the blocks have the same end species, the two orders have the same value (`block_order_tie`). So the chain does not select the straight molecule.

Not settled: whether the double bonds `(2, 2)` minimise over the electron assignments. The statement does not say which letters a bond of order 2 puts into the chain. The proved bond orders do not use the ordering and are untouched.

## 5. What this leaves

The chain selects a bond, but not a geometry in space. The bond angles proved in `prop:weighted-repulsion-global-minimum` come from repulsion on a sphere and do not use these conjectures.

The values of the letters are inputs here. That the letter between atoms is `σ` and the one inside an atom is `σ⁵` is stated in the paper and not derived. No energy in electronvolts is claimed.

## 6. Literature

The lines of argument are elementary: a free action has no fixed point, and a least path in a graph with four vertices. No published result was used. The chemistry literature obtains the tetrahedron from repulsion of electron pairs on a sphere (Gillespie and Nyholm, Quart. Rev. Chem. Soc. 11 (1957) 339), not from an order on a line.
