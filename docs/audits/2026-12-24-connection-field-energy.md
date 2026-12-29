# Do the three definitions alone give the connection a field energy?

Date: 2026-12-24. Issue #18808. For the chain from the postulates to the energies. No measured value enters, and nothing was compared with data.

> **Corrected on 2026-12-26.** The first version said that "the photon field carries no energy" and that "no 1/r energy of two charges follows", as if this were the position of the model. It is not. It had tested the three definitions only, and had not read the ruling of 2026-11-22.

## What the model already has

The baseline is larger than the three definitions: it includes the named choices, the calibrations and the rulings.

| Item | Status | What it gives |
|---|---|---|
| Ruling of 2026-11-22, [`owner-rulings.md`](../coordination/owner-rulings.md) | ruling | The Coulomb term S = QPair·hol enters the Lagrangian as −α·S and the energy as +α·S, with α = q⁻¹/([9]_q[10]_q) |
| Row 1 of the Standard-Model list | conditional | The abelian term −¼ B² of the photon field |
| N63 and N64 | named choices | Finitely many couplings; the action at long wavelength |

So the Coulomb term is **ruled**, and what is missing is its **derivation**. This note says which part of that derivation the three definitions and the canonical action do not supply. In the ruling, "hol" is the braid word V³ inside one nucleon. It carries no distance, so the 1/r between two nucleons is not part of the ruled form either; `def:coulomb-charge`, item 4, says the same.

## Answer

**The three definitions and the canonical action do not give one.** The three definitions that carry the postulates (`def:quantum-universe`, `def:quantum-observable-universe`, `def:flavoured-quantum-observable-universe`) name neither a connection nor an action. The action is a separate definition, `def:categorical-lagrangian`, and it stops at the square of the operator. It has no term in the curvature, for each of the three operators in the section on scope, and on a graph that square does not see the connection at all. So these ingredients alone give the photon field no energy from place to place, and the ruled Coulomb term cannot be derived from them alone.

The first power that sees the connection on a square is the fourth. There the term is exactly quadratic in the curvature, and its coefficient is a free number.

## Proved in Lean, over any commutative ring

`QOU/Electromagnetism/HolonomyInTraces.lean`, for the twisted Laplacian `D` of `prop:twisted-discrete-quantum-pressure` with twists `U_AB U_BA = 1`:

| Statement | Lean |
|---|---|
| On every finite graph, tr D² does not depend on the twist | `trace_sq_twist` |
| On a square with edge weights κ_i, tr D, tr D² and tr D³ do not depend on it | `square_trace_one`, `_two`, `_three` |
| tr D⁴ = (untwisted value) + 4κ₀κ₁κ₂κ₃ (H + H⁻¹ − 2), H the holonomy around the square | `square_trace_four` |
| H + H⁻¹ − 2 = (H − 1)² H⁻¹ | `holonomy_defect` |
| For the action Σ f_k tr D^k, k ≤ 4, the curvature-squared term is 4f₄κ₀κ₁κ₂κ₃ (H − 1)² H⁻¹; f₁, f₂, f₃ do not enter | `square_action` |

`QOU/Electromagnetism/PairEnergy.lean`, for any action B(A, A) − 2J(A) with B symmetric and biadditive:

| Statement | Lean |
|---|---|
| The interaction of two currents is −2J₁(A₂), and J₁(A₂) = J₂(A₁) | `pair_energy`, `reciprocity` |
| With c·B in place of B, c times the new interaction is the old one; c = −1 reverses its sign | `pair_scale` |
| With B = 0 only J = 0 has a stationary potential | `no_quadratic_term` |
| Gauge invariance conserves the current and leaves no mass term for a static potential | `current_conserved`, `static_massless` |

## Why the three definitions do not decide f₄

* Every value of f₄ gives a scalar built from the same data, gauge invariant because each trace is. The definitions constrain the category and the object A, not this choice. The paper's definition is f₂ only, so f₄ = 0.
* The state equation does not help. At a stationary state Dψ = 0, the state coupling is zero, and tr D² remains, which does not see the twist.
* A sum over all states would produce every power of D, through a determinant. The paper has no such sum: [`measurement-observation/bundle-category.md`](../../folio/quantum-observable-universe/measurement-observation/bundle-category.md) says that it follows a single deterministic flow "rather than integrating over all field configurations".

There is an earlier gap. By `prop:module-connection-twist`, item 3, the aether A itself carries no twist: only a module does. The three definitions name no charged module.

## What is missing, exactly

1. A charged module over A, so that a twist exists.
2. A rule that selects the function f in tr f(D), with f₄ not zero. Then f₄ and the edge weights fix the strength, and their sign fixes whether like charges repel.

With both, the remaining step to 1/r is the lattice Green function of #18363. Its hypothesis "massless" follows from gauge invariance (`static_massless`). Its hypothesis "nearest neighbours with equal weights" would have to come from the weights κ and the squares of the star lattice; that is not proved here.

## Scope: which operator

litlfred ruled on 2026-12-21, and again on 2026-12-24, that the kinetic operator is the twisted Dirac operator read from the frame coaction. The statements above need to be read for three operators.

| Operator | Does the result hold? |
|---|---|
| Twisted graph Laplacian, with the twist as a free variable | Yes. This is what `trace_sq_twist` and `square_action` are about |
| Twisted Dirac operator of a module, with a free one-form a and the representative N kept | The trace of D² does depend on a, through 2h·t(D r) + h²·t(r²) with r the right multiplication by ι(a) (`trace_sq_module_twist`). There is still no term in the curvature, so a does not propagate from place to place and no 1/r can follow. A contact term is not excluded |
| Operator read from the frame coaction, P_X = (χ ⊗ 1)∘δ_X | The conclusion holds for a stronger reason: no free connection is left, so there is no photon field that could have an energy. P_X is fixed by the coaction δ and the contraction χ |

The third operator does not give the ruled Coulomb term by itself either. It commutes with every morphism, and after transcription with isospin lowering, so it has the same value on two protons and on two neutrons (`ChargeSymmetryIndependence` in PR #18432 proves this step). It is an interaction that sees isospin, not electric charge.

So with the frame coaction the photon needs its own definition: a field that can be varied, in addition to the coaction. The statements of `PairEnergy.lean` hold for any such field.

On a graph with triangles, such as the face-centred cubic one, tr D³ can already see a holonomy. The square is the smallest closed walk of the star lattice that is not a retraced one.

## Literature

* Chamseddine and Connes 1997 (`chamseddine-connes-1997`): the action tr f(D/Λ), with the function f free. The Yang–Mills term comes from fourth order. The coefficient is a value of f, which matches f₄ here.
* Marcolli and van Suijlekom, *Gauge networks in noncommutative geometry*, [arXiv:1301.3480](https://arxiv.org/abs/1301.3480): the spectral action of a Dirac operator on a four-dimensional lattice gives the Wilson action. Pérez-Sánchez, [arXiv:2508.17338](https://arxiv.org/abs/2508.17338), corrects its continuum limit to pure Yang–Mills. Only the abstracts and an introduction were read.
* The square computed here is the abelian case of that known mechanism. What is added is the exact statement over a commutative ring, and that the paper's action lacks it.
