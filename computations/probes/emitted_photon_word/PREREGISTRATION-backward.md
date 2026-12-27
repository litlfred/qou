# Pre-registration, part 2: the isospin split, and working backwards

Written 2026-12-27, before any number of this part was computed. The owner, 2026-12-27: "Extens the
tests. Can you work backwards". Part 1: `PREREGISTRATION.md`, `RESULT.md`. Setting and names as there.

## Two targets, kept apart

* **T-paper.** `B = M ⊗ γ` with `γ` a photon of `def:photon`. This is P1.
* **T-phys.** `B` has parts of isospin 0 and 1 only on the photon strands. An electromagnetic current has these two parts and no
  other. T-phys is necessary for a physical photon and not sufficient: nothing here says that a part of isospin 1 is a photon.

## A. The isospin split (forward)

`End(V^{⊗3})` with the adjoint action of `U_q(sl₂)` is a sum of parts of isospin 0, 1, 2, 3; on operators that preserve `I₃` their
dimensions are 5, 9, 5, 1. `FE` acts on such an operator of isospin `k` as `[k][k+1]`. For each linked word of part 1 (1337, and 184 with mirrors), record which parts of `B`
are not zero. T-phys passes when parts 2 and 3 are zero.

Expected: isospin 1 is present in every linked word (95 %, from part 1). Some linked word passes T-phys (70 %), since a photon strand
that meets the others only through one strand has isospin at most 1.

## B. Backwards

1. **What does not matter.** Braids of the nucleon strands among themselves, or of the photon strands among themselves, before or
   after the process multiply `B` on either side by invertible invariant operators. They change neither the parts present nor
   whether `B = M ⊗ γ'` with `γ'` invariant. So `β` drops out, and `X` can be replaced by a pure braid.
2. **Operators.** Find the space of all operators commuting with isospin on the seven strands whose decay block has only isospin 0
   on the photon strands, and only 0 and 1. This says what sums of words can reach.
3. **Words near `q = 1`.** Put `q = 1 + ε`. A pure braid is, up to `ε³`, fixed by its linking numbers `l_{ab}` and one antisymmetric
   number `d` for each two pairs. Solve for the values where the parts of isospin ≥ 1 (T-paper) or ≥ 2 (T-phys) vanish up to `ε²`.
   These are necessary conditions on every word of any length.
4. **Longer words.** Search words of 8 or more vertices, keeping only those that meet the conditions of 3.

Expected for 3: if the decay amplitude is not zero at first order in `ε`, T-paper forces every linking number between a photon strand and
the other four to be zero (75 %).

A word that meets T-paper and is linked is a positive result and is reported as such.
