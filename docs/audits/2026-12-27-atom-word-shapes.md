# The atom word meets every shape, not only `3A - Z + 1` of them

Date: 2026-12-27. Bean `qou-abd7`. Lean: [`QOU/Observations/AtomWordShapes.lean`](../../folio/quantum-observable-universe/lean/QOU/Observations/AtomWordShapes.lean), standard axioms only. Exact computation: [`exact_characters.py`](../../computations/probes/atom_word_shapes/exact_characters.py), in rational numbers.

The claim is false. It said that at most `3A - Z + 1` shapes `λ` of size `3A` have a character that does not vanish on the atom word. For the light nuclei every shape has one.

## 1. Where the claim stands in the paper

The paper no longer makes it. `docs/audits/2026-05-25-exterior-algebra-lp-claim-falsified.md` recorded the failure in floating point, and on 2026-12-15 the block became `prop:atom-braid-word-commutative`, which says that the exterior-algebra reading is false. What was missing was an exact check. The script `atom_braid_active_partitions.py` had for a time reported a pass without computing any character.

## 2. The exact count

| Nucleus | Bound | Shapes | Not zero as a function of `q` | Already not zero at `q = 1` |
|---|---|---|---|---|
| ²H | 6 | 11 | 11 | 6 |
| ³H | 9 | 30 | 30 | 18 |
| ³He | 8 | 30 | 30 | 18 |
| ⁴He | 11 | 77 | at least 40 | 40 |

The third count uses exact values at `q = 2` and at `q = 1.109978`, near the model's value. A character is a rational function of `q`, so one value that is not zero is enough. ⁴He was not computed away from `q = 1`; the count there already exceeds the bound.

## 3. What is proved in Lean

- A character that does not vanish after a specialisation did not vanish before, over any commutative ring (`active_specialise`).
- At `q = 1` the word is a permutation with cycles `3, …, 3, 2, 1`. By the rule of Murnaghan and Nakayama, 18, 18 and 40 characters do not vanish (`tritium`, `helium3`, `helium4`).
- For ²H the count at `q = 1` is exactly the bound, so that argument is not enough. A seventh shape is given by the reflection representation `(5, 1)`, built with its Hecke relations over a commutative ring. Its trace on the word is not zero at `q = 2` (`deuteron_reflection`).

Three standard facts are used and not proved in Lean: that the characters of the Hecke algebra become those of the symmetric group at `q = 1`, that the rule of Murnaghan and Nakayama computes them, and that the five coordinates carry the shape `(5, 1)`. The sums of squares 36 and 324 agree with the orders of the centralisers (`norm_three`, `norm_four`). The step from the word to its cycles at `q = 1` was done by hand.

## 4. Does the choice of bond matter?

The word on main joins nucleons by single crossings. The owner's ruling of 2026-12-03 keeps `V(2)³` as the bond letter, and that word is the identity at `q = 1`. Then the cycles are `2, …, 2, 1, …, 1`, and the counts at `q = 1` are 10, 26, 26 and 65. They exceed the bound for all four nuclei, the first three in Lean. So the claim fails for either bond. Only the value at `q = 1` was used; the word with `V(2)³` was not evaluated elsewhere.

## 5. Why hooks do not survive alone

The exterior-algebra reading would leave only the hooks. At `q = 1` that happens when the permutation is one cycle through all the strands. The core of each nucleon, `(σ₀ σ₁⁻¹)³`, is the identity at `q = 1`, and what is left of a nucleon is one transposition. The word therefore falls into cycles of length at most 3, and shapes far from hooks survive.

There is a second possible reading, which counts only shapes with a Markov weight that is not zero. In the paper's convention those are the shapes with at most two rows: 4, 5, 5 and 7 of them for size 6, 9, 9 and 12. That is below the bound for every word, so it says nothing about the atom.

## 6. What to do with the old script

`atom_braid_active_partitions.py` tests a claim that the paper has dropped, with floating point and a threshold. It can be retired to fsh-guts. That is not done here.

## 7. Literature

The rule for the characters is due to Murnaghan (1937) and Nakayama (1940). The specialisation at `q = 1` is in Geck and Pfeiffer, *Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras* (2000). Both are cited from memory and were not checked.
