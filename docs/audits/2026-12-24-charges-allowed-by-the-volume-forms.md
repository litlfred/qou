# Which charges preserve both volume forms

Date: 2026-12-24. Issue #18808. No measured value enters, and nothing was compared with data. Lean: `QOU/EightfoldWay/ChargeVersusVolumeForms.lean`, over any commutative ring.

> **Corrected on 2026-12-26.** The first version said that the postulates "allow no electric charge with a neutral neutron and a charged proton". That holds only for a charge defined as a symmetry of both volume forms. The paper's electric charge is not defined that way.

## The paper's charge is a different one

The electric charge of the paper is Q = T₃ + B/2, so a nucleon with a up strands has charge a − 1: proton 1, neutron 0 (`def:coulomb-charge`). By the ruling of 2026-11-22 ("U(1)_em grading: both routes", [`owner-rulings.md`](../coordination/owner-rulings.md)) this grading is an **explicit, labelled structural input**, carried by whole hadrons, and its derivation stays open. The part B/2 acts on Λ²V, so Q is not a symmetry of the separate form Λ²V ≅ 𝟙. There is no contradiction with the theorems below. They explain why the input is needed: **B/2 cannot come from the two separate volume forms.**

## Answer

**No additive symmetry of both volume forms has a neutral neutron and a charged proton.** The only continuous one gives the two nucleons opposite charges. The obstruction is one clause: the volume form Λ²V ≅ 𝟙 of the rank-two object is kept separately from the volume form Λ³W ≅ 𝟙 of colour.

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

**Scope: no operator enters.** These statements use only the two volume forms and naturality. They hold for the twisted Dirac operator read from the frame coaction, for a connection chosen freely, and for the twisted graph Laplacian alike. The coaction does not remove the obstruction: its main term P_X commutes with every morphism, so it does not tell a proton from a neutron, and it supplies no further charge.

One statement needs care with that operator. There a particle lives on a module A ⊗ X, with X its strands. A state 𝟙 → A ⊗ X is still neutral as a whole, but X may carry a charge that the factor A compensates. So `state_neutral` excludes a charged particle for the state 𝟙 → A as `def:categorical-lagrangian` writes it, and not for a state of A ⊗ X.

`pair_like` agrees with `def:coulomb-charge`, items 2 and 3, which found the proton pair and the neutron pair equal for every invariant coupling. That was computed on six strands; here it comes from the volume forms alone.

## What this changes in the paper's hypercharge argument

`EightfoldWay/HyperchargeUniqueness.lean` and `StandardModel/QuarkHyperchargeFromDeterminant.lean` start from the same two volume forms. They pass to the joint form Λ⁵(V ⊕ W*) ≅ 𝟙 and look for charges that preserve that one. They find one, with weights (3, 3, −2, −2, −2). Their theorems are correct. But the joint form is a weaker condition than the two separate ones, and the charge they find does not preserve Λ²V: it acts on it by 6 (`hypercharge_not_separate`). So those files show which charge a **weaker** postulate allows, not one that the two separate forms allow.

## What would let the charge come from the volume forms

This is one option beside the labelled input, not a needed repair. The obstruction goes away if Λ²V and Λ³W are each isomorphic to one invertible object L, with Λ²V ⊗ (Λ³W)* ≅ 𝟙, instead of each to 𝟙. This is the condition that the two existing files use.

What is proved about that change (`QOU/EightfoldWay/JointVolumeForm.lean`):

| Statement | Lean |
|---|---|
| The cup–cap through L keeps e² = δe | `cupcap_sq` |
| The crossing a + b·e keeps its quadratic relation and both eigenvalues | `crossing_quadratic` |
| A charge of weight w on the volume form of the fibre is diag(x, w − x) | `fibre_charge_weight` |
| The joint form allows proton h + 3y and neutron −h + 3y for every h, y; if the neutron is neutral, the proton has 6y | `nucleon_joint` |

What the change would cost, read from the blocks and not proved:

* The gauge group of the fibre becomes GL(2) instead of SL(2), so `thm:su2-emergence` would need the joint form.
* V is no longer isomorphic to its dual, only to its dual times L. Every argument that turns an open strand around without marking it needs a check.
* Balancing gives θ_L = s²c², with s the twist of a strand and c the crossing on Λ²V. With L = 𝟙 this is 1 and ties s to c up to sign. With L free, s is one more unit, unless θ_L = 1 is asked separately.

Even then, three things stay open:

1. The state ψ : 𝟙 → A is neutral (`state_neutral`). A charged particle needs a module A ⊗ X over its strands, as in the frame-coaction reading, or a state from a charged object.
2. The neutron is allowed to be neutral but not forced to be: that is the condition h = 3y.
3. The scale of the charge is free. The two existing files fix it by asking for one neutral lepton.

The definitions keep both separate forms, and the ruled input Q = T₃ + B/2 stands. Nothing here changes the paper.

## Literature

The charge that survives on V ⊕ W* is the hypercharge of S(U(2) × U(3)) in SU(5); see Baez and Huerta 2010 (`baez-huerta2010`). The determinant condition there is the joint one. That an additive charge preserving a non-degenerate two-form is traceless is classical; the statement over a commutative ring for the q-form is proved directly.
