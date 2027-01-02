# The crossing of spin from the aether alone (2027-01-02)

Bean qou-6ldx. The owner asked that spin be a consequence of the categorical action and not a separate choice (2027-01-02 16:52Z). Before this:
[is spin a consequence of the action](2027-01-02-spin-from-the-action.md), [how far the q-ILP follows from the action](2027-01-02-q-ilp-from-the-action.md).
Research on a branch: no page, definition or number changes. No measured value is used.

Status words: **Lean** = `QOU/Nuclear/ExchangeOnAether.lean`, no `sorry`; **by hand** = a short argument here.

## Answer

The named choice N77 has three parts: (a) the second label of the isospin strand F is the spin; (b) the second label of colour does not count; (c) the two labels are exchanged as in O_q(SU(2)).

**Part (c) can be replaced by a weaker statement, which does not name O_q(SU(2)):**

> **P.** An exchange of two neighbouring quarks moves each label by a map of its own, made from those two strands, and it is an operation on the aether: the new coefficient depends only on the old one.

With a third strand present, P forces the spin to cross by the inverse of the isospin crossing, at the same q, up to a scale. If the exchange also leaves the vacuum alone, the scale is 1.
Two strands alone do not force it. Three quarks do.

Parts (a) and (b) stay choices. P is not derived from the action either; section 4 says what supports it and what it costs.

## 1. The argument

Write π(φ, x) for a coefficient, with π(φ∘f, x) = π(φ, f x) for every endomorphism f of the strands X. Let the exchange move φ to φ∘c, with c the crossing, and x to h x. Let it act on the aether: π(φ∘c, h x) = Φ(π(φ, x)) for some map Φ of the aether.

1. For every f, both π(φ∘f∘c, h x) and π(φ∘c, h f x) are Φ of the same coefficient. So c h commutes with every f (Lean `central_of_acts`; states and functionals must separate the endomorphisms of X).
2. Conversely, if c h commutes with every f, the exchange respects the relation of the aether (Lean `acts_of_central`).
3. Let X = F ⊗ F ⊗ F, c = q − U₁, and h = x + y U₁, with U₁ cup after cap on the first two strands. Every endomorphism of F ⊗ F has this form. By item 1, c h commutes with U₂. Then

   [3] · (h − x q · c⁻¹) = 0, with [3] = q² + 1 + q⁻² (Lean `three_strands`).

   So h = x q · c⁻¹ wherever [3] can be cancelled.
4. The same crossing on both labels, h = c, passes only if (q² − 1)[3] U₁ = 0 (Lean `same_crossing`).
5. On two strands every h passes, because all maps x + y U commute (Lean `two_strands`). So for a pair alone the direction is not decided.

**The scale** (by hand). The exchange multiplies every coefficient of the three strands by a = x q. The same h on two strands multiplies π(cap, cup) by a. This coefficient is the loop value q + q⁻¹ times the unit of the aether, which is the coefficient of the vacuum. So if the exchange leaves the vacuum coefficient alone, and q + q⁻¹ can be cancelled, then a = 1.

**In the category C** (by hand). The same argument works with the canonical map j : X^∨ ⊗ X → A in place of π and with the counit in place of ε, because a map X^∨ ⊗ X → ∅ of the form ev ∘ (1 ⊗ f) determines f. Nothing here uses a product of the aether, so the difference between the product of O_q(SU(2)) and the product in **C** plays no part.

## 2. What is new against the earlier result

`AetherSecondLabel` assumes that an exchange changes no coefficient and concludes that the second label crosses by the inverse. Here the exchange may change coefficients. That it does not, up to a scale, is a conclusion.

## 3. What the braiding of C does

The braiding of **C** exchanges two factors of A and also crosses each label with the other label of the second factor. It is not of the form "each label by a map of its own", so it is not a counterexample to section 1. The q-ILP does use one word for isospin and one for spin, each on its own strands, so the first half of P is how its states are already written.

## 4. What supports P and what it costs

- **For it.** The categorical action is the trace of an endomorphism of the aether. A move on strands that is not well defined on coefficients is not an endomorphism of the aether, so it cannot stand in the action as it is.
- **Against it.** By section 1 the exchange then acts on the aether as a scalar. So the trace over the aether does not see how many exchanges were made. The full-trace action of the q-ILP does see it, because it is a trace over the strands, before the relation of the aether is imposed. To get that trace from the action one still needs maps i, p between strands and aether (`ActionSeesWords.retract`), and with them P is not needed for the exchange to be written down.

So P gives the direction of spin and the retraction gives the cost of a word. No single statement is known that gives both.

## 5. Colour

The argument uses only that the endomorphisms of two strands are spanned by 1 and the crossing. So if the second label of colour were counted, it would also have to cross by the inverse. This does not decide part (b).

## 6. Literature

That operations on the coend which come from the strands correspond to natural endomorphisms of the identity, and so to central elements, is standard (Lyubashenko; Majid). The relation of O_q with one index crossing by R and the other by its inverse is due to Faddeev, Reshetikhin and Takhtajan. The step with a third strand was not found in a short search, which is no evidence that it is new. The papers were not reread.

## 7. Still open

1. Why the second label of F is the spin, and why the one of colour does not count.
2. A reason for P, or a retraction under which P follows.
3. Degree or value, and a rule for the order of comparison in the q-ILP.
