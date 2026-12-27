# What one bond, and the action's main term, do to two nucleons (2026-12-24)

Beans `qou-o16c`, `qou-r6r0`; issue #18350. No measured value is used or compared. Write `d = [2] = q + q⁻¹`, `h = q − q⁻¹`, `e = q − σ` (the ruled bond,
owner card 2026-12-07) and `[3] = d² − 1`. The baseline is sections 1 and 5a of the first-principles chain: the connection comes from the twisted Dirac
operator and the frame coaction, and the strand spin in `V` is read as isospin.

## Literature first

The compressions below are Racah coefficients of `U_q(sl₂)` (Kirillov and Reshetikhin 1989; Kauffman and Lins 1994, Temperley–Lieb recoupling). The
one-strand identity `e = [2] ×` (projector on the singlet) is already in the corpus, `QOU/Nuclear/BondWordFermiChannel.lean`. The two
doublets are the space `V ⊗ M` of `eightfold-way/nucleon-q-tensor-element` (proof, Step 4), with `M` the two inner channels. A search of the audits and of the
nuclear Lean files for a bond compressed to two such doublets found nothing.

## 1. On two strands the bond comes out of the action

`QOU/Nuclear/TwoStrandReebBond.lean`, any commutative ring with `q p = 1`:

* `laplacian_two_strands`: the Casimir, built from the coproducts of `E`, `F`, `K`, minus its value on the vacuum, equals `h² (d − e)`.
* `reeb_two_strands`: the same with a free scale `c`, so the main term is `c h² (d − e)`.
* `interaction_two_strands`: after the values of the two single strands are subtracted, `c (d − 2) ((d² − 2) − (d + 2) e)`.

So `e` is not a separate postulate for the *form* of the operator on two strands, given that the main term is `c` times the Casimir difference
(first-principles thread; the choice of contraction is the part of the symmetry postulate that is still assumed). The scale `c`, its sign, and the
step from the main term to an energy stay open.

## 2. The bond between two nucleons

A nucleon is taken as a doublet inside three strands. There are two such doublets: the pair of strands that does not face the other nucleon is in channel
`j = 0` or `j = 1`. The bond acts on the two facing strands. `QOU/Nuclear/TwoNucleonBondCompression.lean` proves the compression to the two doublets, with
`E` the cup–cap of the doublets. After division by the norms (`norm_zero`, `norm_one`), the values by total isospin `T` are:

| Inner channels | `T = 0` | `T = 1` | Theorem |
|---|---|---|---|
| (0, 0) | `[2]` | 0 | `compress_zero_zero` |
| (0, 1) and (1, 0) | 0 | `[2]/[3]` | `compress_zero_one`, `compress_one_zero` |
| (1, 1) | `[2]/[3]` | `[2](d² − 2)/[3]²` | `compress_one_one` |

The table entries are read off from the polynomial theorems and need `d` and `[3]` invertible; the theorems do not. A numerical check at `q` = 1.0001, 1.1
and 2 agrees.

**The answer depends on the inner channel, and so does the isospin that feels it more:** for (0, 0) only `T = 0` feels the bond, for (0, 1) only `T = 1`.
The paper leaves the vector in `M` free (same Step 4).

**Withdrawn.** I had quoted 2/3 for `T = 0` and 4/9 for `T = 1` at `q = 1`. These average the four rows with equal weight. No postulate or ruling gives
that weight, so the averages are not results.
They would hold under one further condition: the inner isospin channel is maximally entangled with an inner spin channel, as in the classical quark state that
is totally symmetric in spin and isospin. That condition is not used here.

The strands on which the bond acts (last of one nucleon, first of the other) are the reading of "one bond between neighbours" used here. It is an input. The
owner's ruling of 2026-12-19 forbids choosing an order of the nucleons, so a use of this table in a nucleus needs the average over relabellings.

## 3. The action's main term on two nucleons

The main term commutes with every morphism (`mainTerm_natural`, first-principles thread, not in the repository). The embedding of a doublet into three strands
is a morphism. So on two doublets the main term is the two-strand operator of section 1 with `E` for `e`, and the interaction part is:

| Total isospin | Interaction |
|---|---|
| `T = 1` (two protons, two neutrons, or the symmetric unlike pair) | `c (d − 2)(d² − 2)` |
| `T = 0` (unlike pair only) | `−2 c (d − 2)(d + 1)` |

It does **not** depend on the inner channels. This step is an argument from naturality, not a separate Lean theorem.

Any function of `T` on two doublets is a constant plus a multiple of `E`, so agreement up to scale and a constant says nothing by itself. What differs is
that both numbers depend on the inner channels for the single bond (the multiple of `E` is `1`, `−1/[3]`, `1/[3]²` for (0, 0), (0, 1), (1, 1)) and do not
for the main term. The main term sees all six strands, one bond sees two.

## 4. What stays open

* how a braid word on the strands gives a state. The inner channels of section 2 are one case of this: the word acts on `M`, and no rule picks a vector there;
* the scale `c` and its sign, so which channel is lower;
* how the main term gives an energy: `L₂ − L₀` contains the representative `N` and the state;
* ordinary spin: the paper's nucleon block has a second factor `V_spin`, on which neither operator acts here, so a spin 0 pair and a spin 1 pair are not distinguished;
* position: no distance occurs. Motion may not be added to a bond energy, which is net by the owner's ruling of 2026-12-24;
* the difference between two protons and two neutrons: none here, both are `T = 1`;
* whether a nucleus uses the main term on all strands or one bond per pair of neighbours. They differ, by section 3.

No symmetry energy and no pairing strength follows yet.
