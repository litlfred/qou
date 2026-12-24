# Which electric charges the postulates allow

Date: 2026-12-24. Issue #18808. No measured value enters, and nothing was compared with data. Lean: `QOU/EightfoldWay/ChargeVersusVolumeForms.lean`, over any commutative ring.

## Answer

**The postulates as written allow no electric charge with a neutral neutron and a charged proton.** The only continuous charge they allow gives the two nucleons opposite charges. The obstruction is one clause: the volume form Λ²V ≅ 𝟙 of the rank-two object is kept separately from the volume form Λ³W ≅ 𝟙 of colour.

## Steps

An additive charge is an infinitesimal gauge automorphism of the fibres. It acts by the Leibniz rule on tensor products and by zero on the unit, and it preserves the given isomorphisms. Condition 5 of `def:quantum-observable-universe` says the last point for Λ²V in words.

| Step | Lean |
|---|---|
| On the rank-two fibre, with 1 − q⁻¹ not a zero divisor, every charge is diag(t, −t) | `fibre_charge` |
| A charge that does not see colour and preserves Λ³W satisfies 3c = 0 | `colour_charge` |
| With u = t + c and d = −t + c, the proton has charge t and the neutron −t | `nucleon_charges` |
| The neutron is neutral only if the proton is neutral too | `neutron_neutral_iff` |
| Two neutrons have the same product of charges as two protons | `pair_like` |
| A state ψ : 𝟙 → A of the Lagrangian is neutral for every charge | `state_neutral` |

`pair_like` agrees with `def:coulomb-charge`, items 2 and 3, which found the proton pair and the neutron pair equal for every invariant coupling. That was computed on six strands; here it comes from the volume forms alone.

## What this changes in the paper's hypercharge argument

`EightfoldWay/HyperchargeUniqueness.lean` and `StandardModel/QuarkHyperchargeFromDeterminant.lean` start from the same two volume forms. They pass to the joint form Λ⁵(V ⊕ W*) ≅ 𝟙 and look for charges that preserve that one. They find one, with weights (3, 3, −2, −2, −2). Their theorems are correct. But the joint form is a weaker condition than the two separate ones, and the charge they find does not preserve Λ²V: it acts on it by 6 (`hypercharge_not_separate`). So those files show which charge a **weaker** postulate allows, not which one the present postulates allow.

## What is missing, exactly

One change of postulate removes the obstruction: Λ²V and Λ³W are each isomorphic to one invertible object L, with Λ²V ⊗ (Λ³W)* ≅ 𝟙, instead of each to 𝟙. This is the condition that the two existing files use. The cup–cap on V ⊗ V then factors through L, and its loop value is still a scalar, so I expect the Hecke relation to survive. That expectation is not proved here.

Even then, two things stay open:

1. The state ψ : 𝟙 → A is neutral (`state_neutral`). A charged particle needs a state ψ : X → A from a charged object X.
2. The scale of the charge is free. The two existing files fix it by asking for one neutral lepton.

Whether to change the postulate is the author's choice. Nothing here changes the paper.

## Literature

The charge that survives on V ⊕ W* is the hypercharge of S(U(2) × U(3)) in SU(5); see Baez and Huerta 2010 (`baez-huerta2010`). The determinant condition there is the joint one. That an additive charge preserving a non-degenerate two-form is traceless is classical; the statement over a commutative ring for the q-form is proved directly.
