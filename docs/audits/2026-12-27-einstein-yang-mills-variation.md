# Einstein and Yang–Mills equations from the categorical action

Bean `qou-veym`, on `conj:variational-einstein-yang-mills`. Both items are settled: each is false as stated, and a corrected form of each is proved.

**Answer.**

1. **Einstein.** Varying `∫_A` does not give `R_∫ - ½ tr(R_∫) id = T_q`. The source that this variation defines is zero on shell. Then the equation holds only when `R_∫ = 0`, and in that case every coefficient is allowed, not only `-½`.
2. **Yang–Mills.** With the `q`-wedge product the equation of motion has a correction when `q ≠ 1`. The assumption that removes it, the Stokes property for all connections, forces `q = 1` in the `q`-plane.

Lean, over commutative rings, no measured value, under `folio/quantum-observable-universe/lean/QOU/`: `Gravity/FrobeniusFormVariation.lean`, `Core/TwistedYangMills.lean`, `Core/QuantumPlaneYangMills.lean`. No paper text was changed.

## 1. The Einstein item

**The source.** By the text of `prop:qou-canonical-action`, no power of `D_∇` depends on `∫_A`. So besides the gravity term only the matter term `∫_A S(ψ) · Dψ` contains it, and it is linear in it. Replace `∫_A` by `∫_A + h`. The term changes by `h(S(ψ) · Dψ)`, exactly (`matter_add`). So the source is the element `S(ψ) · Dψ` of `A`, and no other element will do (`source_unique`). This defines `T_q` as a variation.

**It vanishes.** The transport equation, proved in `prop:variational-equations`, says `Dψ = 0`. So the source is `0` on shell (`source_on_shell`). This stays true for any rule `Θ`, with `Θ(0) = 0`, that turns an element of `A` into an endomorphism.

**The curvature.** The paper defines `∇_∫(a) = ∫(a₍₁₎) ⊗ a₍₂₎ - a ⊗ 1`. If `∫_A` is invariant, `∫(a₍₁₎) a₍₂₎ = (∫a) 1`, and so `∇_∫ = (P - id) ⊗ 1` with `P a = (∫a) 1`. Let `∫1 = 1`. Then `(P - id)² = id - P` (`connection_square`), and any reading of `∇²` gives

`R_∫ = κ (id - P)`, `tr R_∫ = κ (N - 1)`,

with `N` the rank of `A`. The number `κ` contains the choice of the two-forms. With antisymmetric two-forms it can be zero, and this agrees with the paper's `R_∫ = 0` for `SU(2)` at `q = 1`.

**The conflict.** Let `N ≥ 2`. On shell, `R_∫ + c tr(R_∫) id = Θ(source)` holds if and only if `κ = 0` (`einstein_iff`). For `κ = 0` it says `0 = 0` for every `c`. So the variation in `∫_A` never singles out `-½`. Off shell the equation also fails for `κ ≠ 0`, if the source acts by left multiplication, for every `c` and every source (`not_left_multiplication`).

**What is true.** Vary the frame of the Palatini form instead, and let `T` be the coefficient of the frame variation of all the other terms. Then the action is stationary for every frame variation if and only if `Ric - ½ Scal · id = T` (`frame_equation`). Here the source is a variation and `-½` is derived. That the gravity term is the Palatini form is still the named choice N28. How the matter term depends on the frame is not in the paper, so `T` has no formula yet.

## 2. The Yang–Mills item

**The product.** `∧_q` is defined on one-forms as Woronowicz's quotient, on which a Hecke braiding acts by `-q⁻¹` (`QOU/Core/WoronowiczHeckeWedge.lean`, already in the repository). For the standard braiding of the plane it gives `e₁e₁ = e₂e₂ = 0` and `e₂e₁ = -q⁻¹ e₁e₂` (`wedge_relations`).

**The derivation.** Let `τ = ∫_A ∘ tr_A` vanish on exact forms, let `τ(x · ⋆y)` be symmetric on the terms that occur, and let `τ(A · η) = s τ(η · θA)`. Here `s = (-1)^(n-1)` is the usual sign and `θ` is a twist. Then:

- the first-order change of `τ(F ⋆F)` is `2 τ(D_∇a · ⋆F)` (`action_expand`);
- `τ(D_∇a · G) = τ(a · (dG + A G + s G θ(A)))` (`first_variation`);
- the equation of motion is `2 (d⋆F + A ⋆F + s ⋆F θ(A)) + J = 0`, with `J` from all the other terms (`equation_of_motion`).

So the correction is exactly `s ⋆F · (θA - A)` (`correction`). There is no other one.

**The assumption in the conjecture.** `τ` vanishes on a covariantly exact form if and only if `A` passes through `τ` without a twist (`stokes_iff`). In the `q`-plane the twist is `e₁ ↦ q e₁`, `e₂ ↦ q⁻¹ e₂` (`vol_twist`). There the Stokes property for all connections holds only for `q = 1` (`stokes_forces_one`).

**A counterexample.** Take the constant potential `A = e₁ + e₂` in the `q`-plane. The usual equation `D_∇ ⋆F = 0` holds. But under `A ↦ A + t e₁` the action changes by `c (1 - q⁻¹)² (2t + t²)`, so it is not stationary (`usual_equation_fails`).

**Two more corrections, for every q.**

- The factor and the sign: with the term `∫ tr(F ∧ ⋆F)` and the paper's definition of `J_ψ`, the equation is `2 d_∇⋆F = -⋆J`. The paper's form needs the extra term to have the factor `-½`.
- The action also contains `tr(D_∇²)`, which depends on `∇`. Its variation is `2 tr(D_∇ δD_∇)`, and this belongs to the current. The conjecture leaves it out. This was derived by hand; in Lean it is part of the general `J`.

**Limits.** That the paper's `Ω¹(A)` carries a Hecke braiding is still an assumption. The counterexample is for the plane with constant coefficients. The symmetry of `τ(x · ⋆y)` is an assumption as well; without it the first variation has two halves that differ.

## 3. Proposed text (needs litlfred's approval)

1. Replace item 1 by the frame statement, given N28. Say that the variation in `∫_A` gives a source that vanishes on shell and fixes no coefficient.
2. Replace item 2 by the equation with the twist. State the untwisted equation as the case `θ = 1`, which includes `q = 1`. Put the factor `-½` on the added term, and add the current of `tr(D_∇²)`.
3. Both become theorems, so the block is no longer a conjecture.

## 4. Literature

- S. L. Woronowicz, Commun. Math. Phys. 122 (1989) 125: the exterior algebra. Cited from the existing Lean file; not reread.
- L. Castellani, *Gauge theories of quantum groups*, arXiv:hep-th/9205103: q-generalisations of Yang–Mills. I read the abstract only.
- *Yang–Mills–Connes Theory and Quantum Principal Bundles*, arXiv:2510.25922: uses a "twisted covariant derivative" and a dual one. I read the abstract and searched the text; I did not compare the definitions.
- One search. I did not find the statement on the source of the Frobenius form.
