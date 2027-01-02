# Is spin in the q-ILP a consequence of the action? (2027-01-02)

Bean qou-6ldx. The owner asked (2027-01-02 16:52Z): "why not spin in the q-ILP? if it is in the categorical action least principle it should be represneted.. not a sperate choice a
conseuqnce". Research on a branch: no page, definition or number changes. No measured value is used. Before this:
[spin in the q-ILP](2027-01-02-spin-in-the-q-ilp.md), [which crossing a bond uses](2027-01-02-bond-crossing-sign.md).

Status words: **Lean** = the file named; **exact** = exact rational arithmetic; **by hand** = a short argument here; **not found** = searched by keyword and not found.

## Answer

1. **The action already carries a second label.** The categorical action is a trace over the aether A. An element of A is a matrix coefficient: a state x of a strand *and* a functional φ on it. So it has two labels, each of
   rank two for a strand of rank two.
2. **How the second label crosses is forced.** The relation that defines A makes it cross by the inverse crossing at the same q, and by nothing else (Lean, `AetherSecondLabel`). The constraint rows of the second label are then those of the
   mirror word. This is the direction that the earlier note could only get from four premises. No sign and no second q are left to choose.
3. **One statement is missing: that the second label of a quark is its spin.** The paper does not say it (not found). In the q-ILP a quark is the strand W ⊠ F, with one label of each kind, and not an element of the aether.
   With that one statement, spin and its direction are a consequence.
4. **Least action alone does not give it.** Minimising a trace does not add a label to the states it is taken over. What gives the label is the object of the trace, the aether.
5. **The q-ILP as defined is not the restriction of the categorical action.** That is a gap in the paper, independent of spin (section 3).

## 1. The action and its labels

- `def:categorical-action`: 𝔖 = tr(Φ) for an endomorphism Φ of A, in the category **C** itself. The value lies in R = End(∅).
- `prop:qou-canonical-action`: Φ is the Lagrangian D² + ψ* ⊗ Dψ, with a state ψ : ∅ → A, plus a gravity term. The matter term is the one with ψ.
- `prop:least-action-principle`: for positive words the degree in q of the Markov trace is the number of crossings.

**Does C carry spin?** Its simple objects have a label j, called the spin label (`prop:spin-labels`). But on `def:standard-model` the strand V of rank two is the weak doublet, so for matter that label is weak isospin. The twist of C belongs to
the same label. A quark strand is W ⊠ F (`def:labelled-mass-trace`), where F carries isospin (`def:nuclear-isospin`). So C has no separate label for the spin of a quark.

**Does A?** A is the space of matrix coefficients (`thm:aether-as-observer-colimit`, where it is the sum of all τ(X) ⊗ τ(X)^∨ divided by the relations x ⊗ (φ∘f) = f(x) ⊗ φ). By Peter and Weyl it is the sum of the V_j ⊗ V_j*. So yes: two labels, with two
symmetries that commute.

**A second place.** `def:super-time` puts a *spin strand* of rank two next to every particle, commuting with it, and the Dirac generator couples to it. This supports the owner's point. It does not settle the crossing: the square is D² = K + 1, "no spin operator is left in
the square" (`prop:super-time-square`), so the part D² of the action sees only its rank. And that this D is the one in the Lagrangian is listed as open (`rem:super-time-open`, item 1).

## 2. The second label crosses by the inverse

Write π(φ, x) for the coefficient. The relation is π(φ∘f, x) = π(φ, f x) for every map f of strands. Take for f a crossing c of n strands. Then

  π(φ∘c, c⁻¹x) = π(φ, x).

- So crossing the first label by c and the second by c⁻¹ changes nothing (`opposite`).
- No other operator on the second label does this, if functionals separate states (`only_opposite`).
- For a word, the second label passes the same crossings in the same order, each inverted: the mirror word (`word`).
- The same crossing on both labels would force (q − q⁻¹)·x = 0 for every state (`not_same`).

This needs no property of SU_q(2), no exclusion and no colour. For quantum matrices it is the known statement that they are the symmetric algebra of a product of two strands for the crossing c ⊠ c⁻¹
(Faddeev, Reshetikhin and Takhtajan; Berenstein and Zwicknagl, arXiv math/0504155). In category form, the coend is commutative in C^rev ⊠ C, where the second factor crosses the other way (Fuchs, Schweigert and Stigner, arXiv 1302.4683). Cited from memory of the field and a search; the
papers were not reread.

**Agreement.** It is the same direction that "one factor in an exchange" gives for two quarks with antisymmetric colours (`SpinCrossingRatio.singlet_pair`), and the one assumed in `weak-axial-cabibbo-cayley`.

**The missing statement**, in its smallest form that I found:

> *A quark strand is W ⊠ F together with the second label of F in the aether: its state is a colour and a matrix coefficient of F. The first label is isospin and the second is spin.*

What it chooses: that the second label is spin, and that the second label of the colour W is not a label of the quark (the coefficients of W ⊠ F would have one). What it does not choose: the rank of spin, its q, its direction. The proposal on the
card of 2027-01-02 needed a new label *and* a direction.

## 3. The q-ILP is not the restriction of this action

| | Categorical action | q-ILP (`def:fixed-strand-q-ilp`) |
|---|---|---|
| Trace over | the aether A, two labels | the strands, labels W and F once each |
| Of what | the Lagrangian D² + ψ* ⊗ Dψ | a braid word |
| Comparison | one number, or its degree in q | crossings, then active pairs, then "the full-trace action" |

1. **"The full-trace action" has no definition of its own.** The page uses the words once. The nearest page is the labelled mass, which has no spin and is divided by one loop for each component.
2. **No page gives a connection ∇ and a state ψ whose Lagrangian is a braid word** (not found). `def:dequantised-action` takes an algebra of endomorphisms of A and names the Hecke algebra as an example, without the map.
3. **The order of comparison is a choice,** as the page itself says. The degree of the trace is the number of crossings for positive words; for words with inverse crossings only special cases are known. The word of a nucleon has inverse crossings.
4. **Exclusion is not in the trace.** On states that are antisymmetric in colour and flavour together, every crossing acts by −1 (`prop:quantum-skew-howe-duality` takes this as the definition). So on those states all words of the same length parity have the same trace, and the action does not
   distinguish them (by hand). The trace of the q-ILP runs over all states of the strands.

Point 4 matters for any bond from an exchange: what an exchange gains in the trace comes from states that exclusion does not allow for all strands at once.

## 4. The action with colour, isospin and spin

With the statement of section 2, and the colour scale of `def:labelled-mass-trace` (given N34), a word w has the value

  q^(−n/3) · (colour of w) · (isospin of w) · (spin of the mirror word of w),  n = writhe.

The framing corrections of isospin and spin cancel, because their crossings are opposite (by hand). Compare two nucleons of spin 1 and isospin 0, the *deuteron kind*, with *two neutrons*, spin 0 and isospin 1. Each nucleon is projected on its colour singlet, spin ½ and isospin ½.

**Exact** (`colour_kinds.py`): the 256 words in which two nucleons swap two strands by two crossings have 12 kinds of values. Each is a rational function of q.

**Lean** (`ColourSeparatesPairs`, with these functions as input):

- Without colour the two pairs have the same list of values; the mirror word exchanges them (`nn_eq`).
- With colour the symmetry is broken. For 1 < q ≤ 6/5 the deuteron kind has a value below every value of two neutrons (`least_two`; `least_four` for the sixteen words with four crossings).
- For 1 < q and q² ≤ 5/4 it also has one above every value of two neutrons (`largest_two`). So among these words the result does not depend on whether a small or a large trace is preferred.

**So among two-swap words at the same number of crossings, the deuteron kind reaches the lower action**, at the paper's q ≈ 1.11 as well. At q = 1 there is no difference.

**If each nucleon is not projected**, and the trace runs over all colour-singlet states with the total isospin and spin, the result is the same: 0.486 to 2.485 against 0.828 to 1.505 at q = 1.11 (numeric; also at 1.005 to 1.20).

**Limits.**

- Above q = 6/5 it can fail: at q = 1.3, where only words with equal numbers of both crossings pass the rows, two neutrons have the lower value (0.0016 against 0.0032).
- This does not bind. Two nucleons apart have no crossing and come first.
- Words with two crossings that swap nothing also pass the rows. Their values are near 1. So if a large trace is preferred these win, and there two neutrons have the larger value (1.121 against 1.118 at q = 1.11). The result above is for a trace that is a cost, as the q-ILP says.
- Assumptions used: isospin goes with colour (N71); the colour scale (N34); spin is the second label (section 2, missing in the paper); the trace is a cost, and crossings come first (choices of the q-ILP). No new assumption beyond these.

## 5. What changes if the owner agrees

- One named choice, the statement of section 2, in place of "spin is a label that crosses by the inverse crossing".
- A proposition with the Lean of section 2: the second label crosses by the inverse crossing.
- On `def:fixed-strand-q-ilp`: the constraints include the rows of the second label, and a remark says that the q-ILP is not derived from the categorical action, with points 1 to 4 of section 3.
- No number changes: two nucleons apart pass the new rows and stay the cheapest state.
