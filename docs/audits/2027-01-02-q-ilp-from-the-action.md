# Does the q-ILP come from the categorical action?

Date: 2027-01-02. Status: research note. This note changes no definition or number, and uses no measured value. Its results are on `prop:state-sum-degree` and `rem:q-ilp-and-the-action`. Beans qou-6ldx, qou-vs2i.

The owner asked on 2027-01-02, 16:52:42Z, why spin is a separate choice in the q-ILP and not a consequence of the categorical action, and wrote at 19:25:59Z that the energy comes "from cap / cup to vaccuum" (verbatim). Main at 2c436ea6c25 has spin as the second label of the isospin strand (`def:quark-spin`, N77).

## 1. Answer

**In part, and not for joined nucleons.**

1. **The trace.** If the strands of a state are put into the aether by a retraction, the trace of a braid word on the strands is the trace of an endomorphism of the aether. The paper gives no such retraction. Of the words themselves, only those that commute with all endomorphisms of the strands act on one label of the aether.
2. **Crossings first.** For a reduced alternating diagram the q-degree of isospin times spin is `2c + 2k`, with c crossings and k pieces. So among such states with the same number of pieces, least degree is fewest crossings. This is a consequence and not a choice. The mirror word of spin makes the rule independent of the signs of the crossings and of framing.
3. **Joined nucleons.** There the action and "crossings first" disagree. All 256 words tested, which exchange two strands with two more crossings, are allowed states at q = 1.11. Their action is between 214 and 392, against 21634 for two nucleons apart. The q-ILP keeps the nucleons apart. Least action does not.
4. **Active pairs.** The action adds the cost of an active pair to that of the crossings. The q-ILP compares the two one after the other.

So the q-ILP as defined is not the least-action problem of its own full-trace action, and the main difference found is the exchange of strands between nucleons. That least action joins nucleons is not a model of nuclei: `2027-01-02-whole-braid-action.md` shows that it also joins neutrons, and that no price per crossing tried there gives the light nuclei.

## 2. Which words the action sees

The categorical action is `S(Φ) = tr(Φ)` with Φ an endomorphism of the aether A.

- **A word put into the aether** (`retract`). Let the strands X be a retract of A, with `i : X → A`, `p : A → X` and `p ∘ i = 1`. Then `S(i ∘ w ∘ p) = tr_X(w)` for every endomorphism w of X, and the value does not depend on i and p. Only the cyclic property of the trace is used.
- **When are strands a retract?** By hand, for generic q and isospin alone. It depends on which symmetry acts on the aether.
  - *In the category* **C** the symmetry acts on both labels (`comodule-universe`), and A contains integer isospin only. So three strands of isospin do not fit. Six do. With F and F′ on each quark the number of rank-two labels is even, and this obstruction is gone.
  - *With the symmetry on the first label only,* A contains each simple object as often as the second label has dimensions. Three strands contain isospin ½ twice, and A contains it twice, so they fit. Six strands contain isospin 0 five times and A contains it once. They fit into A ⊗ A.
- **Hecke algebra.** `def:dequantised-action` names H_n(q) as an algebra of endomorphisms of A and gives no map. A retraction gives one: `w ↦ i ∘ w ∘ p` respects products, and sends 1 to the idempotent `i ∘ p`.
- **A word on the aether itself** (`central_of_seen`, `seen_of_central`). Moving the first label alone by w, `π(φ, x) ↦ π(φ ∘ w, x)`, is well defined on A exactly when w commutes with every endomorphism of X. The hypotheses are that states and functionals separate maps, and the universal property of A. Full turns do this. A single crossing of three strands does not; for two strands it does. Moving both labels, by w and by its inverse, does nothing (`prop:aether-second-label`).

So a braid word enters the action only through a chosen way of putting strands into the aether. The Lagrangian `D² + ψ* ⊗ Dψ` contains no such choice apart from the state ψ, and no page writes `i ∘ w ∘ p` in that form. This is the first missing statement.

## 3. Crossings, caps and cups

On a rank-two strand a crossing is `q − U` and the inverse is `q⁻¹ − U`, where U is a cap followed by a cup. So at each crossing the strands either pass, or go to the vacuum through the cap and come back through the cup. A closed loop has the value `q + q⁻¹`. This is the state sum of \cite{kauffman1987}; the crossing in this form is `thm:kauffman-crossing` up to scale.

Write each crossing as `q^{±1/2}` times a part without framing. A state that cuts s of the c crossings in the wrong way and has L loops has the top power `(c − 2s)/2 + L`.

- **Bound** (`state_le`). One more cut changes the number of loops by at most one. So no state has a higher power than the extreme one, and `top ≤ c/2 + a`, `bottom ≥ −c/2 − b`, with a and b the loops of the two extreme states.
- **Planar diagrams.** `a + b ≤ c + 2k`. This is the known inequality \cite{kauffman1987,murasugi1987}. It is a hypothesis in the Lean (`span_le`).
- **Equality** holds when the diagram is adequate and `a + b = c + 2k`. Reduced alternating diagrams are of this kind.

**Spin.** The trace of the mirror word is the trace of the word at q⁻¹. So the degree of (isospin trace) times (spin trace) is the top power minus the bottom power of one trace (`span`), and the framing drops out. Therefore

`deg(isospin · spin) ≤ 2c + 2k`, with equality for reduced alternating diagrams.

The isospin trace alone has the degree `c/2 + a` plus half the signed number of crossings. For alternating words this is the number of crossings plus a constant too. The constant depends on which places are positive: on four and six strands it is 2 or 0 in the words tested. With the mirror word it is always `2k` after doubling. So spin does not create the rule, it removes the dependence on signs and framing. For one trace the paper has `prop:least-action-principle` (positive words) and `prop:alternating-word-degree` (words in σ₀ and σ₁⁻¹).

The nucleon word `(σ₀σ₁⁻¹)³` is alternating, with c = 6, k = 1 and a = b = 4. Its degree is 14 = 2·6 + 2.

**Colour** is not covered by this argument. It has rank three and no mirror partner. On one nucleon it adds nothing, because the colour singlet there is the block (1³), on which the word is 1. For two nucleons it adds a degree (next section).

## 4. Two nucleons

Degrees of the action. "With colour" multiplies by the trace on the colour singlets of all six quarks. All entries are exact.

| State | c | a, b | Bound 2c + 2k | Isospin · spin | With colour |
|---|---|---|---|---|---|
| one nucleon | 6 | 4, 4 | 14 | 14 | 14 |
| two nucleons apart | 12 | 8, 8 | 28 | 28 | 40 |
| clasp σ₂⁻² | 14 | 8, 8 | 30 | 30 | 44 |
| clasp σ₂² | 14 | 8, 8 | 30 | 30 | 38 |
| (σ₂σ₃⁻¹)³ | 18 | 9, 9 | 38 | 32 | 42 |
| σ₂σ₃⁻¹σ₁σ₂⁻¹ | 16 | 6, 6 | 34 | 20 | 22 |

Each clasp word reaches the bound and costs more in isospin and spin.

**Exchanges of two strands.** I took the 256 words with 14 crossings in which two inserted crossings exchange two strands between the nucleons, and the 16 words in which four crossings do it after the nucleons. Each satisfies the conditions of the q-ILP at q = 1.01 and 1.11: isospin and spin on the blocks with at most two rows, and the colour singlet. Removing the inserted crossings leaves the two nucleons.

| Words | Isospin · spin | With colour |
|---|---|---|
| apart | 28 | 40 |
| 128 of the 256 | 20 | 32 |
| 64 of the 256 | 28 | 38 |
| 64 of the 256 | 28 | 42 |
| 16 words with 16 crossings | 20 to 32 | 22 to 48 |

**Value.** The degree is the action for large q, and there these states are not allowed. So the degree is only a formal cost here. The value at the q where they are allowed says the same (`value.py`). The colour crossing is scaled as in `def:labelled-mass-trace`, by q^{−1/3} for each positive crossing. The degrees with colour above are without this scale, which moves those of words with two more crossings of one sign by 2/3:

| q | Apart | Joined words allowed | Their values | Price of a crossing that keeps them apart |
|---|---|---|---|---|
| 1 | 20480 | 256 of 256 | 256 | t ≥ 8.94 |
| 1.01 | 20492 | 256 | 249 to 264 | t ≥ 9.06 |
| 1.11 | 21634 | 256 | 214 to 392 | t ≥ 10.04 |
| 1.3 | 19300 | 64 | 538 | t ≥ 5.99 |
| 1.4 | 9467 | 0 | | |

The factor 1/80 at q = 1 is on `rem:super-time-open` already. At q = 2 two nucleons apart are not allowed either.

**The 128 words of degree 20.** Their closures have determinant 0, which is what a split link would give. They are not split: the reader checked that for no division into two parts is the bracket a product.

**What this does not say.** It is not a binding energy. I did not search for the state of least action or least degree.

## 5. Active pairs

An inactive pair is in the singlet of all its labels, and the trace there is 1. For an active pair of which no strand is braided:

- **Lepton pair:** `[2]² − 1`, of degree 2.
- **Quark pair, colour traced freely:** `([3][2][2])² − 1`, of degree 8.
- **Quark pair, colour in a joint singlet with the quarks:** this is the reading closest to the constraint of the q-ILP. The cost then depends on the word. For one nucleon the degree rises from 14 to 24, so by 10 (computed by the reader).

So the action adds a cost for each pair. With 8 for a pair and the same number of pieces:

- A state with fewest crossings and no active pair has the least sum (`least_of_lex`). So among alternating states, colour aside, the ground states of the two rules agree when that state has no active pair.
- One active pair with n crossings, against none with n + 1, n + 2 or n + 3: the q-ILP prefers the first and the sum the second (`orders_differ`).

## 6. The missing statements

1. **The endomorphism.** *For each state, the endomorphism of the categorical action is `i ∘ P ∘ w ∘ p`.* Here w is the braid word, with the mirror word on spin (N77), and P is the projector for pairs and colour. This needs a retraction for every state, also of several nucleons, and the other terms of the action (`D²` and gravity) must not depend on the state.
2. **The reading.** *States are compared by the degree of the action, or by its value.* Crossings first comes from the degree. The full-trace action in the q-ILP is compared by value.
3. **The order.** To get crossings first one needs one more rule. Either
   - *states are reduced alternating diagrams.* This is a new constraint. It excludes the joined words, and the colour trace still has to be treated. Or
   - *each crossing costs a further factor t.* Against the words above t ≥ 10.04 is necessary at q = 1.11. Nothing gives such a price.

The other way round would be to replace the q-ILP by least action. This changes a definition, and it joins nucleons of every kind.

The exchange rule of N77 does not follow from any of this. If spin crossed like isospin, the degree would still count crossings for alternating words, up to a constant that depends on the signs.

## 7. Sources and checks

- Literature: the state sum and the span are due to Kauffman \cite{kauffman1987}, Murasugi \cite{murasugi1987} and Thistlethwaite. Nothing in section 3 is new as knot theory. The use with spin as the mirror partner was not found on any page here.
- Lean: `QOU/Nuclear/StateSumDegree.lean`, no `sorry`: the bound and the equality of section 3 for state sums given by their numbers of loops.
- Lean: `QOU/Nuclear/ActionSeesWords.lean`, no `sorry`. The order statements and `span_le` are arithmetic on formulas that are assumed. `state_le` assumes that a cut adds at most one loop. Not in Lean: that assumption for diagrams, that the trace of a braid is the sum over states, the inequality for planar diagrams, equality for alternating diagrams, the retraction, the trace of an active pair, and all tables.
- Scripts, exact: `computations/probes/q_ilp_action/degrees.py` (traces on weight spaces), `span.py` (state sum, an independent second computation; both agree on the words with up to 12 crossings and on 40 random words), `joined.py` (the 272 joined words, 35 s), `value.py` (values and prices).
- An independent reader recomputed the degrees and the allowed states with other code. The reader found two wrong claims and ten smaller points. All are corrected, and the reader checked the corrections.
- The thread "Find what pays for a nuclear bond" has the energy relative to the vacuum and nuclei of three to five nucleons. Its note `2027-01-02-energy-per-bond.md` found the degree of the crossing energy for two of these words.
