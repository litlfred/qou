# Is spin in the q-ILP a consequence of the action? (2027-01-02)

Bean qou-6ldx. The owner asked (2027-01-02 16:52Z): "why not spin in the q-ILP? if it is in the categorical action least principle it should be represneted.. not a sperate choice a
conseuqnce". Research on a branch: no page, definition or number changes. No measured value is used. Before this:
[spin in the q-ILP](2027-01-02-spin-in-the-q-ilp.md), [which crossing a bond uses](2027-01-02-bond-crossing-sign.md).

Status words: **Lean** = the file named; **exact** = exact rational arithmetic; **by hand** = a short argument here; **not found** = searched by keyword and not found.

## Answer

**Partly.** The room for spin is a consequence; its name and its direction are not yet.

1. **The action already carries a second label.** The categorical action is a trace over the aether A. An element of A is a matrix coefficient: a state x of a strand *and* a functional φ on it. So it has two labels, each of
   rank two for a strand of rank two. A new label need not be added.
2. **No definition says that the second label of a quark is its spin.** In the q-ILP a quark is the strand W ⊠ F, and not an element of the aether. Several pages use a spin label for quarks without deriving it, and `rem:reeb-physical` reads
   half-integer spin from the right action on the aether. That remark is an interpretation, and it is the best support on a page for the owner's view.
3. **The direction follows from one rule:** exchanging two whole coefficients changes nothing. Then the second label crosses by the inverse crossing at the same q, and by no other (Lean, `AetherSecondLabel`), and its constraint rows are those of the
   mirror word. The rule holds for products in the ordinary function algebra O_q(SU(2)). It is not a consequence in the category **C** itself, where the two labels cross in the same direction and an exchange costs one turn of time.
4. **Least action alone does not give spin.** Minimising a trace does not add a label to the states it is taken over. What gives the label is the object of the trace, the aether.
5. **The q-ILP is not shown to be the restriction of the categorical action.** That is a gap in the paper, independent of spin (section 3).

## 1. The action and its labels

- `def:categorical-action`: 𝔖 = tr(Φ) for an endomorphism Φ of A, in the category **C** itself. The value lies in R = End(∅).
- `prop:qou-canonical-action`: Φ is the Lagrangian D² + ψ* ⊗ Dψ, with a state ψ : ∅ → A, plus a gravity term. The matter term is the one with ψ.
- `prop:least-action-principle`: for positive words the degree in q of the Markov trace is the number of crossings.

**Does C carry spin?** Its simple objects have a label j, called the spin label (`prop:spin-labels`). But on `def:standard-model` the strand V of rank two is the weak doublet, so for matter that label is weak isospin. The twist of C belongs to
the same label. A quark strand is W ⊠ F (`def:labelled-mass-trace`), where F carries isospin (`def:nuclear-isospin`). So C has no separate label for the spin of a quark. Pages that use one all the same: `def:constituent-magnetic-moment`, `cauchy-decomposition`, `prop:nucleon-q-tensor-element`,
`strand-spin-on-the-mixed-block`. `cottingham-charge-sq-and-jucys-murphy-hyperfine` says that a second factor of rank two with its own crossing "is not derived".

**Does A?** A is the space of matrix coefficients (`thm:aether-as-observer-colimit`, where it is the sum of all τ(X) ⊗ τ(X)^∨ divided by the relations x ⊗ (φ∘f) = f(x) ⊗ φ). By Peter and Weyl it is the sum of the V_j ⊗ V_j*. So yes: two labels. They have two
symmetries that commute after transcription; in **C** only the joint (adjoint) symmetry acts (`comodule-universe`).

**A second place.** `def:super-time` puts a *spin strand* of rank two next to every particle, commuting with it, and the Dirac generator couples to it. This supports the owner's point. It does not settle the crossing: the square is D² = K + 1, "no spin operator is left in
the square" (`prop:super-time-square`), so the part D² of the action sees only its rank. And that this D is the one in the Lagrangian is listed as open (`rem:super-time-open`, item 1).

**Other readings of the two labels on pages.** `prop:rydberg-scale-balance` reads them as orbital: left plus right is L, and "no second SU(2) is assumed". `fermion-boson-weight` cites Finkelstein, where the spin of a knot is half its number of crossings. Neither is about the
spin of a quark, but a definition should say how it differs from them.

## 2. When the second label crosses by the inverse

Write π(φ, x) for the coefficient. The relation is π(φ∘f, x) = π(φ, f x) for every map f of strands. Take for f a crossing c of n strands. Then

  π(φ∘c, c⁻¹x) = π(φ, x).

The relation itself says only that crossing the first label is the same as crossing the second. Add the **exchange rule**: exchanging two whole coefficients leaves them unchanged. Then:

- Crossing the first label by c and the second by c⁻¹ obeys the rule (`opposite`).
- No other operator on the second label obeys it, if functionals separate states (`only_opposite`).
- For a word, the second label passes the same crossings in the same order, each inverted (`word`). Written on states in place of functionals, by transposing the first word, this is the mirror word. That uses that the matrix of a crossing is symmetric.
- The same crossing on both labels obeys it only if (q − q⁻¹)·x = 0 for every state (`not_same`). It is still a good crossing; it only breaks the rule.

**Where the rule holds.**

- For products of coefficients in O_q(SU(2)), or in quantum matrices, it is built in. Quantum matrices are the symmetric algebra of a product of two strands for the crossing c ⊠ c⁻¹
  (Faddeev, Reshetikhin and Takhtajan; Berenstein and Zwicknagl, arXiv math/0504155). In category form the coend is commutative in C^rev ⊠ C, where the second factor crosses the other way (Fuchs, Schweigert and Stigner, arXiv 1302.4683). The papers were found by a search and not reread.
- In the paper's **C** it does not hold. There A crosses itself by the braiding of **C** on both labels, and equation (1) of `def:quantum-universe` says that an exchange of two factors of A costs one turn of time.
- As a physical rule it is exclusion for two quarks of antisymmetric colours, with one factor for the exchange. So it is P2 and P3 of the earlier note together.

**What it gives** (numeric, by the reviewer, q = 1.11). The states of three strands fixed by every c ⊠ c⁻¹ have dimension 20 = 4·4 + 2·2: a spin-3/2 isospin-3/2 multiplet and the nucleon. With c ⊠ c there are none.

**Agreement.** It is the same direction that "one factor in an exchange" gives for two quarks with antisymmetric colours (`SpinCrossingRatio.singlet_pair`), and the one assumed in `weak-axial-cabibbo-cayley`.

**The missing statement**, for quarks:

> *A quark strand is W ⊠ F ⊠ F′, where F′ is the second label of F in the aether. F is its isospin and F′ its spin. Two quarks with antisymmetric colours are exchanged as coefficients of the aether: the exchange does not change their isospin and spin together.*

Its parts:

1. the second label of F is spin;
2. colour has no second label that counts;
3. the exchange rule;
4. each strand of a word carries its own F and F′. The coend relation is used for the direction of the crossing and not imposed on the states, because A itself does not record the number of strands.

An antiquark has the duals of both labels. Its crossing with a quark is then not a further choice: in a braided category with duals the crossing of X^∨ with Y is fixed by the crossing of X with Y (by hand, standard). Leptons are not covered: their strand is V, whose second label would be spin, but a right-handed lepton has V empty or full and would have none. The q-ILP has lepton pairs, so this matters there.

What is not chosen: the rank of spin, its q, and, given part 3, its direction.

## 3. The q-ILP is not shown to be the restriction of this action

| | Categorical action | q-ILP (`def:fixed-strand-q-ilp`) |
|---|---|---|
| Trace over | the aether A, two labels | the strands, labels W and F once each |
| Of what | the Lagrangian D² + ψ* ⊗ Dψ | a braid word |
| Comparison | one number, or its degree in q | crossings, then active pairs, then "the full-trace action" |

1. **"The full-trace action" has no definition of its own.** The page uses the words once. The nearest page is the labelled mass, which has no spin and is divided by one loop for each component.
2. **No page derives a connection ∇ and a state ψ whose Lagrangian is a braid word.** Two pages use such a link: `rem:skein-binding-lagrangian-derivation` calls it an ansatz, and `rem:knot-operator-selection-multichannel` writes the action of two photons as a trace of their word. `def:dequantised-action` takes an algebra of endomorphisms of A and names the Hecke algebra as an example, without the map.
3. **The order of comparison is a choice,** as the page itself says. The degree of the trace is the number of crossings for positive words; for words with inverse crossings only special cases are known. The word of a nucleon has inverse crossings.
4. **Exclusion is not in the trace.** Without spin, on states that are antisymmetric in colour and flavour together, every crossing acts by −1 (`prop:quantum-skew-howe-duality` takes this as the definition). So on those states all words of the same length parity have the same trace, and the action does not
   distinguish them (by hand). The trace of the q-ILP runs over all states of the strands.

With spin crossing by the inverse this changes: on two strands the states that exclusion allows have two values, −q⁻¹ and −q³ (numeric, by the reviewer; the second for pairs symmetric in colour and in isospin and with spin 0). Then the action can distinguish words.

## 4. The action with colour, isospin and spin

With the statement of section 2, and the colour scale of `def:labelled-mass-trace` (given N34), a word w has the value

  q^(−n/3) · (colour of w) · (isospin of w) · (spin of the mirror word of w),  n = writhe.

The framing corrections of isospin and spin cancel, because their crossings are opposite (by hand). Compare two nucleons of spin 1 and isospin 0, the *deuteron kind*, with *two neutrons*, spin 0 and isospin 1. Each nucleon is projected on its colour singlet, spin ½ and isospin ½.

**Exact** (`colour_kinds.py`): the 256 words in which two nucleons swap two strands by two crossings have 12 kinds of values. Each is a rational function of q.

**Lean** (`ColourSeparatesPairs`, with these functions as input):

- Without colour the two pairs have the same list of values; the mirror word exchanges them (`nn_eq`).
- With colour the symmetry is broken. For 1 < q ≤ 6/5 the deuteron kind has a value below every value of two neutrons, over all these words (`least_two`; `least_four` for the sixteen words with four crossings).
- For 1 < q and q² ≤ 5/4 it also has one above every value of two neutrons (`largest_two`).

**Words that pass the constraint rows.** All 256 pass up to q = 1.18. From about 1.19 the word with the least value fails, and then the order is not stable: two neutrons are lower at 1.19 and 1.22, the deuteron kind at 1.20 (numeric).

**So for 1 < q ≤ 1.18, as far as checked (1.005 to 1.18), the deuteron kind reaches the lower action among two-swap words with two crossings**, at the paper's q ≈ 1.11 as well. At q = 1 there is no difference.

**If each nucleon is not projected**, and the trace runs over the multiplicity spaces of all colour-singlet states with the total isospin and spin, the result is the same: 0.486 to 2.485 against 0.828 to 1.505 at q = 1.11 (numeric; also at 1.005 to 1.20).

**Limits.**

- Above q = 1.18 it can fail, as said. At q = 1.3, where only words with equal numbers of both crossings pass the rows, two neutrons have the lower value (0.0016 against 0.0032).
- This does not bind. Two nucleons apart have no crossing and come first.
- Words with two crossings that swap nothing also pass the rows. Their values are near 1. So if a large trace is preferred these win, and there two neutrons have the larger value (1.121 against 1.118 at q = 1.11). The result above is for a trace that is a cost, as the q-ILP says.
- The 384 words with two crossings that move three strands in a cycle are left out, because they fail the rows at every q tried. There two neutrons would be lower.
- Assumptions used: isospin goes with colour (N71); the colour scale (N34); spin is the second label, with the exchange rule (section 2, missing in the paper); the trace is a cost, and crossings come first (choices of the q-ILP). No new assumption beyond these.

## 5. What changes if the owner agrees

- One named choice, the statement of section 2 with its four parts, in place of "spin is a label that crosses by the inverse crossing".
- A proposition with the Lean of section 2: given the exchange rule, the second label crosses by the inverse crossing.
- On `def:fixed-strand-q-ilp`: the constraints include the rows of the second label, and a remark says that the q-ILP is not derived from the categorical action, with points 1 to 4 of section 3.
- No number changes: two nucleons apart pass the new rows and stay the cheapest state.

## 6. First draft of the text (superseded by the pages `def:quark-spin`, `prop:aether-second-label` and `def:fixed-strand-q-ilp`)

**Named choice.** *Spin of a quark.* A quark strand is W ⊠ F ⊠ F′, where F′ is the second label of F in the aether, and its weight is the spin of the quark. Two quarks with antisymmetric colours are exchanged as coefficients of the aether: the exchange leaves their isospin and spin
together unchanged. Only the second label of F counts, and not that of W. Leptons are not covered.

**Proposition.** *Let π(φ, x) be the coefficients of a strand object X, so that π(φ∘f, x) = π(φ, f x) for every map f. Let c be an invertible crossing of X.* (1) *π(φ∘c, c⁻¹x) = π(φ, x).* (2) *If functionals separate states, no other operator on the second label has this property.*
(3) *For a word, the second label passes the same crossings in the same order, each inverted.*
Proof in words: a map may be moved from the functional to the state. So c on the functional is the same as c on the state, and only c⁻¹ undoes it. For a word, undo one crossing after the other.

**In the definition of the q-ILP,** after the constraint on block characters: "The same is asked of the [spin labels](#the-named-choice) of the quarks. They cross by the mirror word."

**Remark after it.** "This problem is not derived from the categorical action. That action is a trace over the aether of a Lagrangian. Here the trace is taken over strands and of a braid word, and no connection and state are known whose Lagrangian is that word. By the full-trace action we mean the product of the traces
over colour, isospin and spin, with the colour scale of the labelled mass. That the crossings are compared before it is a choice."

What the remark fixes: it gives "the full-trace action" a meaning, which it does not have today. What stays the same: every cheapest state, and every number.
