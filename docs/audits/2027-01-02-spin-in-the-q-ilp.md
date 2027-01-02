# How spin could enter the q-ILP, and whether the paper fixes its sign (2027-01-02)

Bean qou-6ldx. A proposal on a branch: no definition, number or label changes, and any change waits for the owner's tap. No measured value is
used. The bond side (cost, tritium, helium-4) is in the notes [2027-01-02-spin-isospin-at-one-q](https://github.com/litlfred/qou/blob/claude/spin-isospin-at-one-q-2027-01-02/docs/audits/2027-01-02-spin-isospin-at-one-q.md)
and its successors; this note is about the definition.

Status words: **Lean** = `QOU/Nuclear/SpinCrossingRatio.lean` unless another file is named; **exact** = exact rational arithmetic at the
values of q named; **by hand** = a short argument here; **premise** = assumed.

The *crossing ratio* t of a label is as in `def:coherent-strands`: a label crosses itself by a on antisymmetric pairs and by −t·a on
symmetric pairs. Colour W has t = q². N71 chooses t = q² for isospin F.

**Later the same day:** spin can be read as the second label of the aether, and the direction then follows from one exchange rule; see [spin from the action](2027-01-02-spin-from-the-action.md).

## Answer

1. **The axioms do not fix the sign.** They have no spin label for a quark. Reversing the orientation inverts every crossing at once, so it
   cannot fix one label against another, and the other structures do not either (section 1).
2. **One rule the paper already uses does fix it, for quarks in a colour singlet.** The page on nuclear isospin gives as its reason
   for N71 that a pair that is antisymmetric as a whole picks up *one factor* in an exchange. Two quarks of a nucleon are antisymmetric
   in colour. If they are antisymmetric as a whole, spin and isospin together are symmetric, and they pick up one factor exactly when
   the two ratios multiply to 1 (Lean, `singlet_pair`). With t = q² for isospin, spin has t = q⁻²: **it crosses as the inverse of isospin.**
3. **The same rule also fixes the q of spin.** It is the q of isospin. A spin that is simply exchanged, with no q, is excluded unless q² = 1 (from 2).
4. **The rule cannot hold for every pair of quarks.** For pairs in which colour, isospin and spin are all free, one factor needs three equal
   ratios with t² = 1, so q⁴ = 1 (Lean, `three_labels`). Asked only of pairs with antisymmetric colour or antisymmetric isospin, it holds exactly when
   isospin goes with colour, as N71 says, and spin is the inverse (Lean, `two_of_three`). It then fails only for pairs symmetric in colour and in isospin and
   antisymmetric in spin. N71's stated reason is given with spin left out. This is a point for the owner.
5. **The opposite sign is already assumed once in the paper**, for the axial charge of the nucleon (section 1). New here is a reason for it.
6. **Positivity does not decide.** Spin rows with the inverse crossing pass at q = 1.01 and 1.11 for two nucleons apart and for every two-swap word tried
   (exact, section 3).

So the sign is *conditional*: it follows from four premises, listed in section 2, and not from the axioms.

## 1. What does not fix it

| Source | Why not |
|---|---|
| Axioms W0 to W3 and N0 to N2 | They speak of one strand at a time. W3 says that a crossing differs from its inverse; the inverse crossing satisfies it too |
| Axioms S0 to S2 | The strands are V, W and L. No spin label of a quark is among them |
| Orientation reversal | It sends q to q⁻¹ for every label together. The product of two ratios being 1, or the ratio of two being 1, is unchanged |
| Ribbon structure | A doublet with the inverse crossing has the inverse twist, and is as good a ribbon object |
| `sign-as-spin-structure` | It is about the sign of √q on one line, not about a second label |
| Skein relation | It relates a crossing and its inverse for one label; its mirror is the same relation at q⁻¹ |
| The pages on the deuteron | None found that gives the crossing of spin: they leave spin out or use it at q = 1 |
| `prop:nucleon-q-tensor-element` | It uses the same coproduct for spin and isospin. The inverse crossing commutes with that coproduct too, so its table does not change with the sign (by hand) |
| `weak-axial-cabibbo-cayley`; Lean `NucleonCovariantAxial`; the audits of 5 December (`ga-np-folding-qwigner-eckart`) and 24 December (`weak-coupling-premises`) | They *assume* the opposite crossing, as the "mirror braid action", and that spin has the same q. They do not derive it; the audit of 24 December lists a derivation as open |
| `cottingham-charge-sq-and-jucys-murphy-hyperfine` | It says that a second factor of rank two on each quark, with a crossing of its own, "is not derived" |
| `prop:two-strand-hecke-exclusion-and-symmetric-channels` | It says itself that the exclusion channel is an external input and that spin-statistics is not derived |

## 2. What fixes it, and the premises

Premises:

- (P1) a quark strand carries a spin label S of rank two that crosses itself with two factors, one on each symmetry;
- (P2) two quarks are antisymmetric in all labels together (exclusion);
- (P3) their exchange picks up one factor, whichever way the symmetry is shared among the labels. This is N71's reason;
- (P4) the colours of the three quarks of a nucleon are antisymmetric.

P1 and the inverse crossing are already assumed in `weak-axial-cabibbo-cayley`; new here is a reason for the sign, from P2 to P4. P2 is a premise the paper names. P3 is used in the paper as a reason, not proved. P4 is the paper's.

From P4 the colour factor is the same for every pair, −q⁻¹ up to scale. P2 leaves (symmetric, symmetric) and (antisymmetric, antisymmetric) for
isospin and spin. P3 asks (−t_F a_F)(−t_S a_S) = a_F a_S, that is t_F t_S = 1.

**For three quarks** (by hand). A weaker condition is to ask for a state of spin ½ and isospin ½ on which each crossing of neighbours is a number.
It allows two solutions, and exclusion picks one.
On the two ways to reach spin ½, a crossing has the two factors with determinant −1 and trace s − s⁻¹ (scale r = 1, s the q of spin), and for isospin f − f⁻¹.
Such a state ψ is an invertible 2 × 2 array, because the two crossings of spins together leave no common line fixed when [3] ≠ 0. So the action on spins is λ times the
transposed inverse of the action on isospins. Comparing determinants gives λ² = 1, and traces give s − s⁻¹ = −λ(f − f⁻¹). For positive s and f this leaves two cases,
and in both the state exists by the Lean named:

| λ | q of spin | Total sign at q = 1, with colour | |
|---|---|---|---|
| +1 | s = f⁻¹, the inverse crossing | −1, as exclusion asks | `NucleonCovariantAxial.mirror_fixed_one`, `mirror_fixed_two`, and unique by `mirror_fixed_unique` |
| −1 | s = f, the same crossing | +1, against exclusion | `OppositeCrossings.same_minus` (PR 22950) |

So both directions have a nucleon on which crossings are numbers. **Exclusion picks the inverse one.** At q = 1 it is the nucleon symmetric in spin and isospin
together, which the quark model uses, and which `strand-spin-on-the-mixed-block` writes as a sum of e_j ⊗ e_j.

**A consequence.** On this nucleon every crossing of its own strands acts by one number, colour included. The Borromean word has three
crossings and three inverse crossings, so it acts as 1. For spin and isospin the audit of 5 December has this already.

**What stays open.**

- Inside a colour singlet only the product t_F t_S is fixed. That isospin, and not spin, goes with colour is N71, or follows if P3 is also asked of pairs
  with antisymmetric isospin.
- `NucleonCovariantAxial` inverts isospin where N71 makes spin the inverted one. The relative sign is the same, and its value is the same for both. The two should be
  aligned if the change is made.

## 3. Draft of the change

For `def:fixed-strand-q-ilp`, if the owner wants it:

> *Spin.* Each quark strand also carries a spin label S of rank two. A crossing of the word acts on S as the inverse crossing acts on the isospin label. The
> constraints ask for non-negative block characters for the spin of the strands as well. That S crosses in this way is a choice; for two quarks with antisymmetric
> colours, and antisymmetric in all labels together, it is the only one for which an exchange picks up one factor.

The full change is larger than this sentence: a spin label on each quark strand is a new named choice beside N71, and the quark strand W ⊠ F becomes W ⊠ F ⊠ S.

With the same crossing as isospin the spin rows would repeat the isospin rows, and nothing would change. With the inverse crossing they are the isospin rows of the mirror word.

**Checks** (exact; number of words that pass the present rows / also the spin rows):

| q | two nucleons apart | two swaps with two crossings | two swaps with four crossings |
|---|---|---|---|
| 1.01 | 1 / 1 of 1 | 256 / 256 of 256 | 64 / 64 of 64 |
| 1.11 | 1 / 1 | 256 / 256 | 64 / 64 |
| 1.16 | 1 / 1 | 256 / 256 | 62 / 60 |
| 1.20 | 1 / 1 | 224 / 192 | 54 / 44 |
| 1.28 | 1 / 1 | 192 / 128 | 22 / 6 |
| 1.38 | 1 / 1 | 64 / 0 | 8 / 0 |

- At the paper's q ≈ 1.11 no word is lost. For larger q the pairs joined by two swaps stop earlier. Linked pairs, one swap and loops of three were not tested.
- The cheapest state stays two nucleons apart, because crossings are compared first and the word apart passes the new rows.
- Rows for each total spin and isospin *together* were not computed. If all rows of spin and of isospin are non-negative, so are their products.

## 4. What it means for a bond, and what it does not

With t_F = q² and t_S = q⁻² a positive crossing of two nucleon labels acts on the deuteron kind (spin 1, isospin 0) by −q⁻² and on two neutrons (spin 0,
isospin 1) by −q², in the scale where a pair antisymmetric in both labels has factor 1. The inverse crossing exchanges the two values. So for the bond 1 − T of the bond notes and q > 1:

- with T the positive crossing, two neutrons have the larger value, 1 + q² against 1 + q⁻²;
- with T the inverse crossing, the deuteron has.

**So the relative sign separates the two pairs, but which one is favoured depends on the crossing used in the bond.** Nothing found here fixes that. It would be a fit to choose it because the deuteron is bound.
That whole nucleon labels cross like their strands is assumed.
