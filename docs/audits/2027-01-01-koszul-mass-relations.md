# Relations between masses from the Koszul bicomplexes, and the 211 ppb gap

1 January 2027. Lean: `BraidKnotOctonion/KoszulMassRelations.lean`, marked **Lean** below. No page and no number changes. Measured masses are used only in
section 5. The candidates C1 to C4 and the criteria for success (within one standard deviation, or one choice fewer) were written before any size was computed.
C5 was added afterwards. The sizes were computed with 40 digits at the q of the proton law.

## Answer

**No.** The bicomplexes give exact relations between masses, but none closes the gap and none removes a choice.

Units of m_e, v = Vol(4₁), ħ = 1 − 1/q, h = q − 1/q. The laws are μ = v/ħ² and p = 2Fμ − 12, with F the Borromean factor.

1. The two laws already contain one relation, p = 2Fμ − 12, for every q. It is the only linear one (**Lean**, `only_relation`, with v a free variable).
   So any further relation between electron, muon and proton alone contradicts the laws. Closing the gap needs a changed law, not an extra relation.
2. The relations below leave the ratio muon : electron completely free. So none of them can give Vol(4₁).

## 1. The crossing's quadratic equation

For every trace T whose crossing has two eigenvalues, so for V and for W (**Lean**, `four_particles`, `proton_step`, over every commutative ring):

- **h·p = (1 − h²)·e − (h⁴ + 2h² + 2)·μ + (h² + 1)·τ** for the words e = σ₀σ₁σ₀, μ = σ₀⁴σ₁⁻¹, τ = σ₀⁶σ₁⁻¹, p = (σ₀σ₁⁻¹)³.
- **(1 − h²)(p − 1) = h⁴(s − 1)**, where s is the word (σ₀σ₁⁻¹)² (the figure-eight) and 1 is three unlinked strands. Found before, in the [proton trace audit](2026-12-26-proton-trace-class-no-go.md).

These are all of them: such a trace on three strands has exactly three free values. The electron, muon and tau words have determinant h²(h² + 1), so for h ≠ 0 over
the real numbers their three values can be anything, and they then fix the proton. This is the only relation that ties masses now chosen independently. It needs a premise the paper does
not have for its mass laws: *one* trace gives all four masses. (It is true for the ring masses, which are not the muon, tau and proton laws.)

The second relation shows that the trace inside F is fixed by the trace of the figure-eight word. F was computed already, so no choice is removed.

## 2. Exactness: symmetric times exterior = 1

- In the colour of a strand it relates one word in different colours, or one word and its cables. No two particles of the table differ in that way.
- In the count of letters it gives the pole: V gives 1/ħ², W gives 1/ħ³, V ⊕ W* gives 1/ħ⁵. The proton law has 1/ħ², so its letters are those of V.
  Using W or the joint form would be a different law, with an unknown undressed mass. It is not a relation.
- With quantum integers in place of counts and letter weight 1/q, V gives 0 and W gives −(1 + 1/q + 1/q²)·q·ħ³. Neither is the present law.

## 3. Duality: degree i against k − i, and 5 − i

- For one strand it is the exchange q ↔ 1/q. For V ⊕ W* it says that W and W* give the same trace, which is reversal of the strands. No new relation.
- Under q ↔ 1/q the muon law is multiplied by q⁻², the term 2Fμ by q⁴, and the constant 12 by 1. So the proton law mixes two weights.
  If one weight were required, 12 would have to be 12·q⁻². That is a changed law; its size is in section 5.

## 4. V and W: R-matrix, vertices, and which q

- **R-matrix.** For independent strands R_WV · R_VW = 1. On main (`prop:independent-strands-meet`).
- **Vertices.** Hom(V⊗W, V), Hom(V⊗W, W) and Hom(V⊗W, ∅) are all 0. The degree-5 form is not a new joint vertex either: it is the form of V times the form of W*,
  summed over interleavings. Every vertex between V and W splits into one for V and one for W.
- **Which q.** The muon's 1/ħ² counts letters of V, so it uses q_V. **The proton law is mostly on the V side too**: its 1/ħ² and its trace |tr(V³)|, the two-row trace, which is 0 on the
  colour singlet. Only the normaliser [3]!/q³ can belong to W, and only in the reading as the closed colour singlet. As the page is written, all of it is in one
  Hecke algebra with one q.
- So with two parameters: μ = v/ħ(q_V)² and p = 2μ·|tr(V³)|(q_V)·N(q_W) − 12. The 211 ppb comparison assumes q_V = q_W **if** the normaliser is read as colour.
  If q_W is free there is one more unknown and the two masses no longer test each other. Solving for it would be a fit, so it was not done.
- **Does anything tie q_V to q_W?** Not S0 to S2: put V from SU_q(2), W from SU_q′(3) and a line L side by side, with any q, q′ (by hand).
  - Time: a full turn on V ⊗ W is the product of the two turns, for any pair.
  - Charge: 2a + 3b = 0 fixes the ratio of the charges only.
  - The joint form exists for q_V ≠ q_W (checked by exact computation).
  - One crossing with two eigenvalues on V ⊕ W*: impossible for independent strands unless h = 0 (**Lean**, `no_step`).
  - One framing factor for both: forces q = 1 (on main, `volume-form-root-of-q`).
  The page on roots of q calls the common parameter "a further hypothesis".

  For q_V, q_W > 1 the hypothesis is the same as this: the crossing of the quark strand V ⊗ W has three eigenvalues, not four. That is a restatement, not a reason.

## 5. Sizes, computed last

| Candidate | Predicts | Measured | Result |
|---|---|---|---|
| C1a one trace, mass normalisation | p = 22,591; or τ = 533 | 1,836; 3,477 | fails |
| C1b one trace, no normalisation | p = 15,298; or τ = 781 | 1,836; 3,477 | fails |
| C2 muon read by its step, unlinked strands 0 or 1 | p = 0.41 or 1.41 | 1,836 | fails; also contradicts the proton law near q = 1 for every v |
| C4 12·q⁻² in place of 12 | muon low by 1.07 million ppb | gap is 211 ppb high | fails |
| C5 W, Z, Higgs words, H = (h² + 2)Z − W (added later) | 106 GeV, or 88 GeV with framing | 125 GeV | fails |

Values at the q of the proton law. At the q of the muon law they change only in the eighth digit.

**What the failures say.** The muon, tau and proton masses are not values of one trace with the crossing's quadratic equation. This agrees with main, where their laws
are a second kind of mass.

## 6. What no such relation reaches

- **Vol(4₁).** Every relation here is linear and leaves the values of the electron and muon words free, so none fixes their ratio.
- **The theorem on classes blocks less than that.** It says that no multiple of the figure-eight class comes from shapes in the base ring, so the classes of R⁴L and R⁶L cannot give it. That blocks relations in which each
  word carries its own class. It does not block relations between values of a trace. Those are blocked by the freedom above.

## Open

- Why V and W would share one q. It is used everywhere and nothing found here gives it.
- The gap itself: one of v, F, 12 or the form 1/ħ² has to change, and no Koszul relation says which.

## Literature

- V. F. R. Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. 126 (1987), 335–388: two-eigenvalue traces on the braid groups.
- M. Geck and G. Pfeiffer, *Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras*, Oxford University Press 2000: the traces of a Hecke algebra are free on the
  conjugacy classes. On three strands that gives the three free values used in section 1.

These are standard facts cited from the books, not looked up again for this note. No search was made for earlier uses of such relations between particle masses.
