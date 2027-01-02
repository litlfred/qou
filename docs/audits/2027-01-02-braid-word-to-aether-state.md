# From a braid word to the aether, and the second label of colour (2027-01-02)

Bean qou-6ldx. Before this: [the crossing of spin from functoriality](2027-01-02-spin-exchange-from-the-aether.md), which left two questions. Research on a branch: no page, definition or number changes. No measured value is used.

Status words: **Lean** = `QOU/Nuclear/WordState.lean`, no `sorry`; **computed** = `computations/probes/q_ilp_action/aether_state.py`, exact characters evaluated in floating point; **by hand** = a short argument here.

## Answer

1. **The step to the aether exists, as a state.** A braid word w on the strands X gives a state ψ_w : ∅ → A of the aether: close the word by the coevaluation and send it to A. No map from the aether back to the strands is needed. The isospin and spin cost of the word is a function of two such states:

   tr(w) · tr(w⁻¹) = ε(ψ_w) · ε(ψ_{w⁻¹}), with ε the counit.

2. **The paper's matter term, with the Dirac operator left out, is a different function of the same state.** It pairs ψ with itself by the integral and not by the counit. An operator that is one number on each isospin does not turn one into the other. The smallest premise found is in section 3.
3. **The second label of colour does not matter for one nucleon.** For several nucleons, counting it or not is a choice that changes the value of the action. It changes no comparison tested here. Dropping the choice is possible: apply the same rule to the whole quark strand, colour included.

## 1. The state of a word

Let j : X^∨ ⊗ X → A be the map to the aether and k : ∅ → X^∨ ⊗ X the coevaluation. Put ψ_w = j ∘ (1 ⊗ w) ∘ k.

- It depends only on the closed braid: ψ_{uv} = ψ_{vu}, also for maps between different strands (Lean `state_conj`; that k is natural is a hypothesis, which holds in a category with a pivotal structure).
- Its counit is the trace of the word (Lean `state_counit`).
- Let m_j(w) be the trace of w on the multiplicity space of isospin j in X, and χ_j the state of the single strand V_j. Then ψ_w = Σ_j m_j(w) χ_j (by hand: split X into its isospins; the states χ_j are a basis of the maps ∅ → A). So the state keeps exactly the block characters that the constraints of the q-ILP use.

An exchange that acts on both labels does not change the element of the aether. This is no contradiction: in ψ_w the word acts on one label only, and the exchange by v turns ψ_w into ψ_{vwv⁻¹} = ψ_w.

## 2. The matter term on this state

The matter term of `prop:qou-canonical-action` is ∫ S(ψ) · Dψ. Take D = 1. The integral of S(χ_i) · χ_j is 1 for i = j and 0 otherwise (the multiplicity of the empty strand in V_i^∨ ⊗ V_j; by hand). So for ψ = ψ_w

  ∫ S(ψ_w) · ψ_w = Σ_j m_j(w)²,

and with the inverse word in the first place ∫ S(ψ_{w⁻¹}) · ψ_w = Σ_j m_j(w) m_j(w⁻¹). The full-trace action has instead

  (Σ_i [2i+1] m_i(w)) · (Σ_j [2j+1] m_j(w⁻¹)).

Two things differ.

- **Integral or counit.** The integral pairs equal isospins only. The product of traces has all pairs i, j. If D is one number on each isospin, the two never agree once two isospins occur (Lean `no_diagonal`: agreement needs [2i+1][2k+1] = 0). In **C** an operator may mix the χ_j, so this does not exclude every D. Whether the Dirac operator of some connection does it is open.
- **The inverse word.** S does not invert the word: S(ψ_w) is the state of the dual word on the dual strands, with the same numbers m_j(w). So the mirror word has to come from ψ^*. It does if ψ^* is formed from ψ with q and q⁻¹ exchanged, as an adjoint usually is, since m_j(w⁻¹) is m_j(w) with q and q⁻¹ exchanged, up to the scale of the crossings.

## 3. The smallest premise found

> **M.** The matter term pairs the state of a word with the state of its inverse, and evaluates each at the unit of the group, by the counit.

With M the isospin and spin part of the full-trace action is a matter term on the aether, for quark strands without active pairs: the trace of the endomorphism a ↦ ε(ψ_{w⁻¹}) ε(a) ψ_w of A. M is not derived, and `def:categorical-lagrangian` uses the integral. So either the q-ILP keeps its own action, or its action is changed to the integral form, which would be a change of a definition and the owner's to make.

**Does the difference matter?** (computed) For the two nucleons of the earlier note, with the colour singlet of all quarks:

| q | form | apart | joined | joined below apart |
|---|---|---|---|---|
| 1 | counit | 20480 | 256 | all 256 |
| 1 | integral | 660 | 4 | all 256 |
| 1.11 | counit | 21634 | 230 to 365 | all 256 |
| 1.11 | integral | 652 | 3.2 to 5.3 | all 256 |
| 1.3 | counit | 19300 | 538 | all 64 |
| 1.3 | integral | 377 | 12.4 | all 64 |

So in both forms least action alone joins these nucleons. The order "crossings first" is needed in both.

## 4. The second label of colour

**What the relation of the aether does** (by hand). The colours of a confined state are projected to a singlet, P = i ∘ p with p : X → ∅. The projector is a map of strands, so the relation moves it from one label to the other. If one colour label is in the singlet, so is the other, and the colour part of the element is a multiple of the unit of the aether. So the second label of colour adds no quantum number to a confined state. For isospin this does not happen, because a nucleon is not an isospin singlet.

**One nucleon** (by hand). Three colours have one singlet, and every crossing acts on it as the same number. The word of a nucleon has equally many crossings of each sign, so it acts as 1, and so does its mirror word. Counting colour once or twice gives the same action.

**Several nucleons.** Two nucleons have five colour singlets, and the word acts on them. Counting both labels multiplies the action by the trace of the mirror word on this space. At q = 1 this is a factor 5 for two nucleons apart and 1 for the joined words. At q = 1.11 the values are 107666 apart and 248 to 348 joined (computed). No comparison tested changes, and every joined word that is allowed stays allowed when the mirror word, too, must have a non-negative colour singlet character, at q = 1.01, 1.11 and 1.3.

So part (b) of N77, that the second label of colour does not count, is not derived. It is free for one nucleon without active pairs. The smallest premise for it is that the two-label rule applies to F alone. The alternative has one part less:

> **U.** A braid word acts on the two labels of the whole quark strand W ⊠ F, as an isomorphism of the strands does.

With U nothing is said about colour separately. It would change the value of the full-trace action for bound pieces and with active pairs, and it adds the colour row for the mirror word. Ground states are compared by crossings first, so only ties between states with equal crossings and equal active pairs could change. That was not searched.

## 5. Still open

1. Why the second label of F is the spin.
2. Premise M, or a connection whose Dirac operator gives the product of traces.
3. U or part (b), and whether U changes a tie.
4. Degree or value, and a rule for the order of comparison.
