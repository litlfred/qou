# The coupling of two charges with the full twisted Dirac operator

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, 2027-01-02: "what is FSC with full twisted dirac?"

Earlier notes used only the connection part d + dᵀ. The book's operator is
𝒟 = q⁻¹N + ħ_q P, with ħ_q = 1 − q⁻¹ and P the Reeb term (`def:categorical-dirac-operator`).
`prop:module-connection-twist`, item 4, proves: with the same representative N, a twist by a one-form a
changes 𝒟 by ħ_q·R_a, where R_a is right multiplication by ι(a).

## 1. Rules, fixed before any derivation or number

- **C1. Operator.** Only the book's 𝒟 on a left A-module E with a right action, and its twist by a
  one-form a (item 4). The twist exists only on a module (item 3), so the charges are modules and the
  photon is the one-form a.
- **C2. N fixed or N moving.** Case (i): N stays, the hypothesis of item 4. Case (ii): N moves with ∇ by
  some δN(a). I report what the book's pages fix about δN, and do not choose it.
- **C3. Action.** The quadratic and linear terms in a come from the book's action: the traced square
  t(𝒟²) (`dirac-power-expansion`, items 1–2, t a cyclic trace) and the state coupling ∫_A S(ψ)·𝒟ψ (item 4
  there). No D⁴.
- **C4. Exchange.** The exchange between two charged modules is the second-order effect obtained by
  making the action stationary in a. Report which factors of ħ_q, q and traces survive.
- **C5. Normalisation.** Name every choice: the trace t, the interior product ι, the unit of a, how two
  modules share one a, and where 4π or a length would enter.
- **C6. q against 1/q.** Report whether the book's 𝒟 gives ħ_q², ħ_q·ħ_{1/q} or h² = (q − q⁻¹)² for a
  pair of vertices, from the operator as written.
- **C7.** No comparison with a measured number. The swarm manager holds a blind guess; I do not ask for
  it.

## 2. Derivation

Lean: `QOU/BraidsAndKnots/TwistedDiracExchange.lean` (lean-direct, `-DautoImplicit=false`, exit 0, no
`sorry`). The rest is by hand.

**2.1 The twisted traced square (case (i), N fixed).** The twist replaces 𝒟 by 𝒟 + ħR, with
R = R_{ι(a)} and ħ = ħ_q. For any cyclic trace t (**Lean** `trace_sq_twist`):

  t((𝒟 + ħR)²) = t(𝒟²) + 2ħ·t(𝒟R) + ħ²·t(R²).

- The term **linear in a** is 2ħ·t(𝒟 R_{ι(a)}): the vertex, with weight ħ and current J(a) = t(𝒟R_{ι(a)}).
  The state coupling ∫_A S(ψ)·𝒟ψ adds a second linear term, ħ∫_A S(ψ)·ψ·ι(a), also with weight ħ.
- The term **quadratic in a** is ħ²·t(R_{ι(a)}²) = ħ²·t(R_{ι(a)²}), with no derivative of a. It is a
  contact, mass-like term: algebraic in a, not a curvature. It is not gauge invariant unless it vanishes
  (for instance when t(R_{ι(a)²}) = 0).
- **So the earlier statement is refined.** For the full operator with a module twist, t(𝒟²) does contain a
  term quadratic in a: the Reeb part gives ħ²·t(R_{ι(a)}²). What stays true is that there is no
  curvature-squared (Yang–Mills) term in t(𝒟²). The quadratic term has no derivative, so it gives no
  kinetic term and no propagation, only a contact interaction.

**2.2 Exchange (C4).** Write B(a) = t(R_{ι(a)}²), summed over every charged module present, and J_A, J_B
for the currents of the two charged modules. For one amplitude s of a, the action's a-part is
ħ²B s² + 2ħ(J_A + J_B)s. It is stationary at s* = −(J_A + J_B)/(ħB), with value −(J_A + J_B)²/B and cross
term **−2 J_A J_B / B** (**Lean** `exchange_no_hbar`).

- **ħ drops out.** The two vertices carry ħ each, and the photon's own quadratic term carries ħ². The same
  holds when the vertex comes from the state coupling, since it also has weight ħ.
- More generally, with a vertex operator V(a) in place of ħR_{ι(a)}, the exchange depends on V only up to
  an overall scalar. Any overall weight in front of the twist cancels.

**2.3 Case (ii), N moving (C2).** The book does not define the "endomorphism representative" N of ∇
beyond its name. `dirac-power-expansion` says that reading X² as curvature is "a hypothesis on the
representative". So δN(a) is not fixed by a page. If it is linear in a, the vertex becomes
V(a) = q⁻¹δN(a) + ħR_{ι(a)}, and the exchange is −2 t(𝒟_A V)·t(V²)⁻¹·t(𝒟_B V). An overall weight still
cancels, but the ratio q⁻¹ : ħ inside V does not, unless δN(a) is proportional to R_{ι(a)}. So case (ii)
depends on an undefined object.

## 3. Answers

1. **N fixed or moving.** Item 4's hypothesis, the same representative, is case (i). The book fixes
   nothing about how N moves (case (ii)). In case (i) the vertex is ħ_q R_{ι(a)}.
2. **The photon's own term.** With the full operator and a module twist, t(𝒟²) has a quadratic term
   ħ_q²·t(R_{ι(a)}²): contact, mass-like, with no derivative and not gauge invariant. It is not a
   Yang–Mills term. There is still no curvature-squared term.
3. **Normalisation.** In case (i) the exchange between two charges is −2 J_A J_B / Σ_E t_E(R_{ι(a)}²), with
   no ħ_q. A rescaling of ι or of the unit of a also cancels, because it scales the vertex and the
   quadratic term together. What remains, and must be named as choices:
   - the trace t (the categorical trace if A is dualisable, or another cyclic trace);
   - which charged modules are present. The denominator is a sum over all of them, an induced-coupling
     form: the strength is set by the matter content;
   - how two modules share one a.
   No 4π and no length enters: these would come only from an archimedean evaluation, which is not on these
   pages. Since the quadratic term has no derivative, the "exchange" is a contact term, not a 1/r
   potential.
4. **q against 1/q.** The book's 𝒟 carries ħ_q only. For the exchange from t(𝒟²) the pairing question does
   not arise: ħ_q², ħ_qħ_{1/q} = −qħ_q² and h² = (q + 1)²ħ_q² are all overall scales and cancel. It would
   matter only if a vertex and the quadratic term came with different weights. On the pages read, both the
   t(𝒟²) vertex and the state-coupling vertex carry ħ_q.

**What this does to the lead.** With the full operator, the strength of the coupling is not ħ_q², and not
any power of q. It is a ratio of traces: currents over the sum, over the charged modules, of
t(R_{ι(a)}²). That makes the question which matter modules are present, with which trace. No number is
computed here, and no comparison is made (C7).
