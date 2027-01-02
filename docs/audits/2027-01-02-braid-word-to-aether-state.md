# From a braid word to the aether, and the second label of colour (2027-01-02)

Bean qou-6ldx. Before this: [the crossing of spin from functoriality](2027-01-02-spin-exchange-from-the-aether.md), which left two questions. Research on a branch: no page, definition or number changes. No measured value is used.

Status words: **Lean** = `QOU/Nuclear/WordState.lean`, no `sorry`; **computed** = `computations/probes/q_ilp_action/aether_state.py`, exact characters evaluated in floating point; **by hand** = a short argument here.

## Answer

1. **The step to the aether exists, as a state.** A braid word w on the strands X gives a state ψ_w : ∅ → A of the aether: close the word by the coevaluation and send it to A. No map from the aether back to the strands is needed. The isospin and spin cost of the word is a function of two such states:

   tr(w) · tr(w⁻¹) = ε(ψ_w) · ε(ψ_{w⁻¹}), with ε the counit.

2. **The paper's matter term, with the Dirac operator left out, is a different function of the same state.** It pairs ψ with itself by the integral and not by the counit. An operator that is one number on each isospin does not turn one into the other; one that mixes isospins does. Section 3 states two premises that are enough.
3. **The second label of colour does not matter for one nucleon.** For several nucleons, counting it or not is a choice that changes the value of the action. It changes no comparison tested here. One rule for the whole quark strand, colour included, is possible, with consequences listed in section 4.

## 1. The state of a word

Let j : X^∨ ⊗ X → A be the map to the aether and k : ∅ → X^∨ ⊗ X the pivotal coevaluation. Put ψ_w = j ∘ (1 ⊗ w) ∘ k.

- It depends only on the closed braid: ψ_{uv} = ψ_{vu}, also for maps between different strands (Lean `state_conj`; that k is natural is a hypothesis, which holds in a category with a pivotal structure).
- Its counit is the trace of the word (Lean `state_counit`).
- Let m_j(w) be the trace of w on the multiplicity space of isospin j in X, and χ_j the state of the single strand V_j. Then ψ_w = Σ_j m_j(w) χ_j (by hand, for generic q: split X into its isospins; the states χ_j are a basis of the maps ∅ → A). The page `adjoint-trace` has the numbers m_j and the sum Σ [2j+1] m_j as the trace. It writes χ_j for the character that is called m_j here. So the state keeps exactly the block characters that the constraints of the q-ILP use.

An exchange that acts on both labels does not change the element of the aether. This is no contradiction: in ψ_w the word acts on one label only, and the exchange by v turns ψ_w into ψ_{vwv⁻¹} = ψ_w.

## 2. The matter term on this state

The matter term of `prop:qou-canonical-action` is ∫ S(ψ) · Dψ. Take D = 1. The integral of S(χ_i) · χ_j is 1 for i = j and 0 otherwise (the multiplicity of the empty strand in V_i^∨ ⊗ V_j; by hand). So for ψ = ψ_w

  ∫ S(ψ_w) · ψ_w = Σ_j m_j(w)²,

and with the inverse word in the first place ∫ S(ψ_{w⁻¹}) · ψ_w = Σ_j m_j(w) m_j(w⁻¹). The full-trace action has instead

  (Σ_i [2i+1] m_i(w)) · (Σ_j [2j+1] m_j(w⁻¹)).

Two things differ.

- **Integral or counit.** The integral pairs equal isospins only. The product of traces has all pairs i, j. No D that is one number on each isospin makes them agree. For two independent states this is Lean `no_diagonal`. For a word and its inverse, take two strands and the word σ^k: then m_j(w) m_j(w⁻¹) = 1 for both isospins, so a diagonal form gives the same value for every k, while the product of traces is [3]² + 1 + (−1)^k [3](q^{2k} + q^{−2k}) (by hand). An operator that mixes isospins does give the product: D = Ω ∘ ε with Ω = Σ_{j≤J} [2j+1] χ_j (Lean `mixing`). It is a map in **C** on a truncation of A and does not depend on the word. It has rank one, and whether it is the Dirac operator of a connection is open. On all of A the sum Ω is infinite.
- **The inverse word.** S does not invert the word: S(ψ_w) is the state of the dual word on the dual strands, with the same numbers m_j(w). So the mirror word has to come from ψ^*. It does if ψ^* also exchanges q and q⁻¹ (the bar involution), up to the scale of the crossings. The adjoint for real q does not do this: it reverses the word and keeps m_j(w). The ψ^* of `def:categorical-lagrangian` is linear in ψ and has no such exchange, so this would be a further change of that definition.

## 3. Two premises that are enough

> **M1.** The first state of the matter term is that of the inverse word.
>
> **M2.** The two states are paired by the counit in place of the integral. Equivalently, D = Ω ∘ ε.

That no smaller premise does it is not shown. With M1 and M2 the isospin and spin part of the full-trace action is a matter term on the aether, for quark strands without active pairs: the trace of the endomorphism a ↦ ε(ψ_{w⁻¹}) ε(a) ψ_w of A. Left out are the term D², the colour projector, lepton strands and active pairs. Here the spin factor comes from the other state ψ^*, and not from the second label of F in the same coefficient, as in N77. That the two agree is a further identification.

M1 and M2 are not derived, and `def:categorical-lagrangian` uses the integral. So either the q-ILP keeps its own action, or its action is changed to the integral form, which would be a change of a definition and the owner's to make.

**Does the difference matter?** (computed) For the two nucleons of the earlier note, with the colour singlet of all quarks:

| q | form | apart | joined | joined below apart |
|---|---|---|---|---|
| 1 | counit | 20480 | 256 | all 256 |
| 1 | integral | 660 | 4 | all 256 |
| 1.11 | counit | 21634 | 230 to 365 | all 256 |
| 1.11 | integral | 652 | 3.2 to 5.3 | all 256 |
| 1.3 | counit | 19300 | 538 | all 64 |
| 1.3 | integral | 377 | 12.4 | all 64 |

So in both forms least action alone joins these nucleons. They have 14 crossings against 12 apart, so "crossings first" keeps them apart, and it is needed in both forms. The colour crossing is unscaled here; its scale changes the values of words with non-zero writhe by a power of q^{1/3}, about 7 % at most at q = 1.11, and no comparison.

## 4. The second label of colour

**What the relation of the aether does** (by hand). The colours of a confined state are projected to a singlet, P = i ∘ p with p : X → ∅. The projector is a map of strands, so the relation moves it from one label to the other. If one colour label is in the singlet, so is the other, and the colour part of the element is a multiple of the unit of the aether. So the second label of colour adds no quantum number to a confined state. For isospin this does not happen, because a nucleon is not an isospin singlet. This is a statement in A. The full-trace action is a trace over strands, before the relation, and there the projector on the second label has to be put in by hand.

**One nucleon** (by hand). Three colours have one singlet, and every crossing acts on it as the same number. The word of a nucleon has equally many crossings of each sign, so it acts as 1, and so does its mirror word. Counting colour once or twice gives the same action.

**Several nucleons.** Two nucleons have five colour singlets, and the word acts on them. Counting both labels multiplies the action by the trace of the mirror word on this space. At q = 1 this is a factor 5 for two nucleons apart and 1 for the joined words. At q = 1.11 the values are 107666 apart and 248 to 348 joined (computed). No comparison tested changes, and every joined word that is allowed stays allowed when the mirror word, too, must have a non-negative colour singlet character, at q = 1.01, 1.11 and 1.3. This has a reason and is no independent evidence: for six quarks the colour singlet character of the mirror word is, up to the sign (−1)^ℓ with ℓ the number of crossings, the isospin-0 character of the word, and that row is imposed already. Three nucleons are the first real test, and they were not tested.

So part (b) of N77, that the second label of colour does not count, is not derived. It is free for one nucleon without active pairs. The smallest premise for it is that the two-label rule applies to F alone. The alternative treats all labels alike:

> **U.** A braid word acts on the two labels of the whole quark strand W ⊠ F, as an isomorphism of the strands does.

U still has to say what the second colour label is, and that it is in a singlet too. Its consequences:

- The action changes its value for bound pieces and for active pairs. This can change only ties between states with equal crossings and equal active pairs.
- The added row, the colour character of the mirror word, can forbid states. That could change a ground state.
- A pair would be inactive only if it is a singlet in the second colour label as well. For one free active quark pair the trace grows from ([3][2]²)² − 1 to ([3]²[2]²)² − 1, so the degree goes from 8 to 12.
- A gluon, as a colour octet, would have to say which colour label is meant.
- The scale of the colour crossing (N34) cancels between the two labels.

None of this was searched beyond the words tested. So U is not simply N77 with a part removed, and part (b) is the smaller commitment today.

## 5. Still open

1. Why the second label of F is the spin.
2. Premises M1 and M2, or a connection whose Dirac operator is Ω ∘ ε; and the link between spin from ψ^* and spin as the second label.
3. U or part (b), and whether U changes a tie or forbids a state.
4. Degree or value, and a rule for the order of comparison.
