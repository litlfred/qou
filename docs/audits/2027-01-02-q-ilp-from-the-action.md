# Does the q-ILP come from the categorical action?

Date: 2027-01-02. Status: research note. No page text, definition or number changes, and no measured value is used. Beans qou-6ldx, qou-vs2i.

The owner asked on 2027-01-02, 16:52:42Z, why spin is a separate choice in the q-ILP and not a consequence of the categorical action, and wrote at 19:25:59Z that the energy comes "from cap / cup to vaccuum" (verbatim). Main at 2c436ea6c25 has spin as the second label of the isospin strand (`def:quark-spin`, N77).

## 1. Answer

**In part.**

1. **The trace.** The full-trace action of a braid word is a value of the categorical action, for an endomorphism that runs through the strands. It is not a value at an endomorphism that the aether has by itself: of the braid words, only those that commute with all endomorphisms of the strands act on the aether on one label.
2. **Crossings first.** With spin crossing by the mirror word, the q-degree of isospin times spin is the span of the Kauffman state sum. For a reduced alternating diagram, and more generally an adequate one of Turaev genus zero, it is `2c + 2k`, with c crossings and k pieces. So among such states least action is fewest crossings, for a given number of pieces, and crossings of either sign count alike. This is a consequence and not a choice. It needs both isospin and spin.
3. **Where they differ.** Two nucleons joined by an exchange of two strands are not of that kind. There are words with 14 crossings that satisfy the conditions of the q-ILP at q = 1.01 and 1.11 and have degree 20, against 12 crossings and degree 28 for two nucleons apart. The q-ILP keeps the nucleons apart. Least degree does not.
4. **Active pairs.** In the action an active pair costs 8 in degree, as much as four crossings. So the action adds the two costs. The q-ILP compares them one after the other. The two rules have the same ground state when the state with fewest crossings has no active pair.

So the q-ILP as defined is not the least-action problem of the categorical action, and the difference is the bond between nucleons.

## 2. Which words the action sees

The categorical action is `S(Φ) = tr(Φ)` with Φ an endomorphism of the aether A.

- **A word put into the aether** (`retract`). Let the strands X be a retract of A, with `i : X → A`, `p : A → X` and `p ∘ i = 1`. Then `S(i ∘ w ∘ p) = tr_X(w)` for every endomorphism w of X, and the value does not depend on i and p. Only the cyclic property of the trace is used.
- **When are strands a retract?** By hand, after transcription and for generic q. Let the symmetry act on the first label only. Then A contains each simple object as often as the second label has dimensions: twice for isospin ½. Three strands of isospin contain isospin ½ twice, so they fit. Six strands contain isospin 0 five times, and A contains it once, so they do not fit into one copy. They fit into A ⊗ A. The same count with colour and spin was not done.
- **A word on the aether itself** (`central_of_seen`, `seen_of_central`). Moving the first label alone by w, `π(φ, x) ↦ π(φ ∘ w, x)`, is well defined on A exactly when w commutes with every endomorphism of X. The hypotheses are that states and functionals separate maps, and the universal property of A. Full turns do this. A single crossing of three strands does not. Moving both labels, by w and by its inverse, does nothing (`prop:aether-second-label`).

So a braid word enters the action only through a chosen way of putting strands into the aether. The Lagrangian `D² + ψ* ⊗ Dψ` contains no such choice apart from the state ψ, and no page writes `i ∘ w ∘ p` in that form. This is the first missing statement.

## 3. Crossings, caps and cups

On a rank-two strand a crossing is `q − U` and the inverse is `q⁻¹ − U`, where U is a cap followed by a cup. So at each crossing the strands either pass, or go to the vacuum through the cap and come back through the cup. A closed loop has the value `q + q⁻¹`. This is the state sum of \cite{kauffman1987}.

Write each crossing as `q^{±1/2}` times a part without framing. A state that cuts s of the c crossings in the wrong way and has L loops has the top power `(c − 2s)/2 + L`.

- **Bound** (`state_le`). One more cut changes the number of loops by one. So no state has a higher power than the extreme one, and `top ≤ c/2 + a`, `bottom ≥ −c/2 − b`, with a and b the loops of the two extreme states.
- **Planar diagrams.** `a + b ≤ c + 2k`. This is the known inequality \cite{kauffman1987,murasugi1987}. It is a hypothesis in the Lean (`span_le`).
- **Equality** holds when the diagram is adequate and `a + b = c + 2k`. Reduced alternating diagrams are of this kind.

**Spin.** The trace of the mirror word is the trace of the word at q⁻¹. So the degree of (isospin trace) times (spin trace) is the top power minus the bottom power of one trace (`span`), and the framing drops out. Therefore

`deg(isospin · spin) ≤ 2c + 2k`, with equality for reduced alternating diagrams.

The isospin trace alone does not have this property. Its degree is `c/2 + a` plus half the signed number of crossings, so it depends on the signs and on one extreme state only. The older principle (`prop:least-action-principle`) counts crossings for positive words only.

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

Each clasp word is adequate, so it reaches the bound and costs more in isospin and spin.

**Exchanges of two strands.** I took the 256 words with 14 crossings in which two inserted crossings exchange two strands between the nucleons, and the 16 words in which four crossings do it after the nucleons. Each satisfies the conditions of the q-ILP at q = 1.01 and 1.11: isospin and spin on the blocks with at most two rows, and the colour singlet. Removing the inserted crossings leaves the two nucleons.

| Words | Isospin · spin | With colour |
|---|---|---|
| apart | 28 | 40 |
| 128 of the 256 | 20 | 32 |
| 64 of the 256 | 28 | 38 |
| 64 of the 256 | 28 | 42 |
| 16 words with 16 crossings | 20 to 32 | 22 to 48 |

**So the smallest counterexample found is** a word with 14 crossings and degree 20, against 12 crossings and degree 28. With colour it is 32 against 40.

**What this does not say.** The degree is the action for large q. At q near 1 it says nothing about the value, and the top coefficient can be negative. It is not a binding energy. I did not search for the state of least degree.

## 5. Active pairs

An inactive pair is in the singlet of all its labels, and the quantum trace there is 1. An active pair is in the complement. If no strand of the pair is braided, the trace there is `([3][2][2])² − 1`, of degree 8. So for an alternating state with `a` active pairs the degree is `2c + 2k + 8a`, the colour trace of the word aside.

- A state with fewest crossings and no active pair has the least sum (`least_of_lex`).
- One active pair with n crossings, against none with n + 1, n + 2 or n + 3: the q-ILP prefers the first and the action the second (`orders_differ`).

## 6. The smallest missing statements

1. **The endomorphism.** *For a state of n strands, the Lagrangian endomorphism of the categorical action is `i ∘ w ∘ p`, with w the braid word of the state.* With this the full-trace action is the categorical action. Nothing in the paper gives it.
2. **The order.** Either of these would do.
   - *States are reduced alternating diagrams with a given number of pieces.* Then crossings first is a theorem for isospin and spin. But joined nucleons as above are excluded by hand, and the colour part still has to be treated.
   - *Each crossing costs a further factor t in the action.* To keep two nucleons apart against the words above, `t = q^m` needs m > 4 for the words with 14 crossings, and m > 4.5 for those with 16. Nothing gives such a price.
3. Or the other way round: *the q-ILP is replaced by least action.* Then crossings first is dropped, and joined nucleons are no longer excluded by it. This would change a definition.

The exchange rule of N77 does not follow from any of this. But item 2 of section 1 is a reason for the mirror word that does not use it: with spin crossing like isospin, the degree would be twice the isospin degree and would not count crossings.

## 7. Sources and checks

- Literature: the state sum and the span are due to Kauffman \cite{kauffman1987}, Murasugi \cite{murasugi1987} and Thistlethwaite. Nothing in section 3 is new as knot theory. The use with spin as the mirror partner was not found on any page here.
- Lean: `QOU/Nuclear/ActionSeesWords.lean`, no `sorry`. Not in Lean: the inequality for planar diagrams, equality for alternating diagrams, the retraction, the trace of an active pair, and all tables.
- Scripts, exact: `computations/probes/q_ilp_action/degrees.py` (traces on weight spaces), `span.py` (state sum, an independent second computation; both agree on the words with up to 12 crossings and on 40 random words), `joined.py` (the 272 joined words).
- The thread "Find what pays for a nuclear bond" has the energy relative to the vacuum and nuclei of three to five nucleons. Its note `2027-01-02-energy-per-bond.md` found the degree of the crossing energy for two of these words.
