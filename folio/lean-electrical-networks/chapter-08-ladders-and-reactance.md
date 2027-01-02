# Chapter 8. Ladders and reactance

*Draft for review. Part II of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

The earlier chapters of Part II remove vertices from a network one at a time and watch what the remaining vertices see. This chapter applies that idea in two directions. The first is a ladder, a network built by repeating one rung, where removing the internal vertex of each rung turns the input resistance into a continued fraction. The second is a network whose branches are inductances and capacitances rather than resistors, where the quantity seen between two vertices is no longer a number but a function of the frequency. Foster [foster1924] showed that this function has a rigid shape: it is odd, it increases wherever it is finite, and it is a sum of a few explicit terms. The Lean library proves that shape over any ordered field, and then proves, over the real numbers, that every connected network of inductances and capacitances produces such a function.

## One rung of a ladder

A ladder network feeds a load `R` through a series resistance `s` and a shunt resistance `p` to ground; the shunt sits in parallel with the load, and the series branch sits in front of both. Repeating the rung gives a long ladder, and the input resistance of the whole is obtained by applying the one-rung map again and again. The library writes the map over a commutative ring, with `x / y` read as `x` times `Ring.inverse y`, so that division only ever happens by an element that is assumed to be a unit.

> **Definition (ladder rung).** For a series resistance `s`, a shunt resistance `p` and a load `R` in a commutative ring, `ladderStep s p R = s + p R (p + R)⁻¹`, the inverse being `Ring.inverse`.
> Lean: [`MathlibExt.Electrical.Ladder.ladderStep`](../quantum-observable-universe/lean/ElectricalNetworks/LadderContinuedFraction.lean).

This formula is the series and parallel laws written down by hand, and the library checks that it is also what Kron reduction produces. The rung has one internal vertex `u`, joined to the input `a` by the conductance `1/s` and to ground `b` by the conductance `1/p + 1/R`, which is the shunt and the load in parallel. Eliminating `u` with the star–mesh formula of Chapter 5 leaves a single conductance between `a` and `b`.

> **Theorem (the rung is one star–mesh elimination).** Let `c : V → V → K` be any conductance function with `c a b = 0`, `c a u = s⁻¹` and `c u b = p⁻¹ + R⁻¹`. If `s`, `p`, `R`, `p + R` and `s⁻¹ + (p⁻¹ + R⁻¹)` are units, the inverse of the conductance that `starMesh` leaves between `a` and `b` after eliminating `u` is `ladderStep s p R`.
> Lean: `ladder_step_starMesh`.

The hypotheses are exactly the invertibility conditions that the hand computation uses silently, and no order on the ring is needed. The function `c` is not required to be a network in the sense of Chapter 1; the identity is pure algebra about the star–mesh formula. Shifting the variable makes the rung look simpler still. Writing `r = p + R` for the resistance of the shunt and the load seen together, the rung becomes a Möbius map of continued-fraction type.

> **Theorem (Möbius form of the rung).** If `p + R` is a unit, then `p + ladderStep s p R = (s + 2p) − p² (p + R)⁻¹`.
> Lean: `ladder_mobius`.

So one rung sends `r` to `A − B/r` with `A = s + 2p` and `B = p²`. A ladder of identical rungs is then an iterated continued fraction, and the next theorem says where such continued fractions come from.

## Three-term recurrences and their ratios

The general source of continued fractions is a three-term recurrence. If a sequence satisfies `J (k+2) = A k · J (k+1) − B k · J k`, then the ratio of consecutive terms obeys the continued-fraction step, provided the terms involved can be inverted. The library states this with arbitrary coefficient sequences `A` and `B`, so it covers ladders whose rungs change from one step to the next.

> **Theorem (continued-fraction step).** Let `J, A, B : ℕ → K` over a commutative ring, and suppose `J (k+2) = A k · J (k+1) − B k · J k` with `J k` and `J (k+1)` units. Then `J (k+2) · J (k+1)⁻¹ = A k − B k · (J (k+1) · J k⁻¹)⁻¹`.
> Lean: `ratio_step`.

Read together with the Möbius form, this says that the shifted input resistance of a ladder with rungs `(s_k, p_k)` is the ratio of consecutive terms of the recurrence with `A k = s_k + 2 p_k` and `B k = p_k²`. The library proves the step for one index `k` at a time and does not package the iteration; the reader assembles the ladder by applying `ratio_step` and `ladder_mobius` once per rung.

The worked example in the module is the recurrence of the balanced `q`-integers `[n] = (qⁿ − q⁻ⁿ)(q − q⁻¹)⁻¹`, defined as `qIntBal` with `Ring.inverse` and shown to agree with the usual quotient over a field (`qIntBal_eq_div`). If `q` is a unit they satisfy `[k+2] = (q + q⁻¹)[k+1] − 1 · [k]` (`qIntBal_three_term`), and if `q − q⁻¹` is a unit then `[2] = q + q⁻¹` (`qIntBal_two`). This is a recurrence with constant coefficients `A = [2]` and `B = 1`, so its ladder has shunt `p = 1` and series resistance `s = [2] − 2`, and the module checks that these values reproduce the coefficients (`unknot_ladder_params`, a ring identity).

> **Theorem (the unknot ladder is passive).** Over a field with a linear order making it a strict ordered ring, if `0 < q` then `0 ≤ q + q⁻¹ − 2`.
> Lean: `unknot_series_nonneg`.

The proof writes `q + q⁻¹ − 2` as `(q − 1)²/q`. This is the only statement in the module that needs an order, and it says that the series resistance of the ladder is nonnegative, so the ladder is a genuine resistor network. The last declaration, `q_fixed_point`, is the identity `q = (q + q⁻¹) − q⁻¹`, proved by `ring`: it says that `q` is a fixed point of the map `x ↦ [2] − 1/x`. Its docstring describes `q` as the limit of `[k+1]/[k]` for `q > 1`; that limit is not proved in the module, only the fixed-point equation. The ladder reading is proved for recurrences of order two only; the module says nothing about recurrences of higher order.

## Reactance functions over an ordered field

The second half of the chapter changes the branches. A network of inductances and capacitances, driven at a frequency `ω`, shows a purely imaginary impedance `i X(ω)` between two vertices, and Foster's theorem describes the real function `X`. The library first studies the functions of Foster's canonical form on their own, over any ordered field, before connecting them to networks.

> **Definition (reactance function).** Over a field with a linear order making it a strict ordered ring, a reactance is given by `A ≥ 0`, `B ≥ 0`, a finite set `P` of positive poles and weights `ρ p > 0` for `p ∈ P`, with `0 < A`, `0 < B` or `P` nonempty. Its value is `X(ω) = A ω − B/ω + Σ_{p ∈ P} ρ_p ω / (p² − ω²)`, and `ω` is a pole when `|ω| ∈ P`, or `ω = 0` and `B ≠ 0`.
> Lean: [`MathlibExt.Electrical.Reactance`](../quantum-observable-universe/lean/ElectricalNetworks/Reactance.lean), with `Reactance.X` and `Reactance.IsPole`.

The term `A ω` is the inductive pole at infinity, the term `−B/ω` is the capacitive pole at zero, and each finite pole is a resonance. The function is odd (`X_neg`), and `X_zero` records `X 0 = 0`. That last statement carries no hypothesis in Lean, because Lean evaluates `B/0` as `0`; it has its intended meaning, that zero is a zero of `X`, only when zero is not a pole. Completeness of the field is never used, and the central device that replaces calculus is an exact difference quotient.

> **Theorem (exact difference quotient).** If neither `ω` nor `ω'` is a pole, then `X(ω') − X(ω) = (ω' − ω) · S(ω, ω')`, where `S(ω, ω') = A + B/(ω ω') + Σ_{p ∈ P} ρ_p (p² + ω ω') / ((p² − ω²)(p² − ω'²))`.
> Lean: `Reactance.X_sub`, with `Reactance.S`.

On the real line `S(ω, ω)` is the derivative of `X`, but the theorem is an algebraic identity and needs no limit. Every term of `S(ω, ω)` is nonnegative at a point that is not a pole, and the nontriviality condition makes one of them strictly positive, so the slope is positive everywhere it is defined (`slope_pos`). The same sign analysis, carried out for two different points, gives the global statement.

> **Theorem (reactance increases between poles).** If `ω < ω'` and no point of the closed interval `[ω, ω']` is a pole, then `X(ω) < X(ω')`.
> Lean: `Reactance.X_lt`.

The proof checks, case by case, that the factors `p² + ω ω'` and `(p² − ω²)(p² − ω'²)` are positive when no pole `±p` lies between `ω` and `ω'`, and that `ω ω' > 0` when `B ≠ 0` keeps zero out of the interval. This is the monotonicity half of Foster's theorem, proved without the derivative.

The other half is that a zero lies between consecutive poles. Over a general ordered field a zero need not exist, so the library proves the sign change that would produce one. Clearing the denominator `ω ∏_{p ∈ P} (p² − ω²)` gives a polynomial numerator `num`, and `num_eq` shows that `num ω = X(ω) · ω ∏ (p² − ω²)` whenever `ω ≠ 0` and `ω` is not a pole; at a pole `q ∈ P`, `num_pole` evaluates `num q` as `ρ_q q² ∏_{p ≠ q} (p² − q²)`.

> **Theorem (the numerator changes sign between consecutive poles).** If `0 ≤ u < v`, both `u` and `v` are poles, and no point strictly between them is a pole, then `num u · num v < 0`.
> Lean: `Reactance.num_mul_num_neg`.

The case `u = 0` is the capacitive pole at the origin, where `num 0 = −B ∏ p²`. Over the real numbers the intermediate value theorem turns this sign change into a zero of `X` between `u` and `v`. The module docstring places that step in a separate file outside this library, `QOU/Transcendental/Electrical/FosterReactance.lean`, whose own docstring adds the derivative and the limits at the poles.

## From diagonal sums to reactances

Networks do not present their impedance in Foster's form. They present it, after a change of basis, as a sum of simple terms, one for each normal mode. The bridge between the two shapes is a construction theorem, which needs square roots of nonnegative elements to place the poles.

> **Theorem (a diagonal sum is a reactance).** Suppose every nonnegative element of the ordered field has a nonnegative square root. Let `κ` be a finite type, and `g, t : κ → K` with `g j ≥ 0`, `0 ≤ t j ≤ 1` and some `g j ≠ 0`. Then there is a reactance `D` such that for every `ω ≠ 0`, `ω` is a pole of `D` exactly when `(1 − t j) − t j ω² = 0` for some `j` with `g j ≠ 0`, and `X(ω) = Σ_j g_j ω / ((1 − t j) − t j ω²)`.
> Lean: `Reactance.exists_reactance`.

The construction sorts the modes by `t`. Modes with `t j = 0` contribute to `A`, modes with `t j = 1` contribute to `B`, and every other mode with `g j ≠ 0` contributes a pole at `√((1 − t j)/t j)` with weight `g j / t j`, weights at a repeated pole being added. The statement is about `ω ≠ 0` only, which is where the two expressions are compared.

## The impedance of an LC network

The last module returns to networks, now over the real numbers. Each pair of vertices carries a capacitance `Cap.c x y` and a reciprocal inductance `Ind.c x y`, both given as networks in the sense of Chapter 1, and the zero value again means an absent branch. With complex potentials `φ`, the current leaving a vertex at frequency `ω` is defined as `admittance Cap Ind ω φ x = Σ_y (i ω Cap.c x y + Ind.c x y / (i ω)) (φ x − φ y)`.

> **Theorem (the driving-point impedance is a reactance).** Let `Cap` and `Ind` be networks over `ℝ` on a finite vertex set, such that the superposed network with conductances `Cap.c + Ind.c` is connected, and let `a ≠ b`. Then there is a reactance `D` over `ℝ` such that for every real `ω ≠ 0`: some complex potential `φ` has `admittance Cap Ind ω φ = unitSrc a b` exactly when `ω` is not a pole of `D`, and every such `φ` satisfies `φ a − φ b = i · X(ω)`.
> Lean: [`MathlibExt.Electrical.exists_reactance_network`](../quantum-observable-universe/lean/ElectricalNetworks/ReactanceNetwork.lean).

The theorem is about the operator `admittance` as defined. The reading of `i ω C + 1/(i ω L)` as the admittance of a capacitor and an inductor in parallel is the physics that motivates the definition; it is not a hypothesis of the theorem and nothing measured enters it. What the statement does say is sharp: the frequencies at which a unit current cannot be driven are exactly the poles, and at every other frequency the voltage is determined and lies on the imaginary axis.

The proof is a reduction to the previous section. Splitting a complex potential into real and imaginary parts, `admittance_eq` shows that the admittance is `i` times the real operator `reactOp`, namely `ω Cap.lap − Ind.lap / ω`, applied to the real part, minus the same operator applied to the imaginary part; `admittance_eq_unitSrc_iff` turns the complex equation into one homogeneous and one inhomogeneous real equation, and `reactOp_symm` shows the operator is symmetric. On the potentials that vanish at `b` (the submodule `Grounded b`), the energy form `energyForm` of the superposed network is positive definite, by the Liouville property of a connected network, and `superpose_lap` says its Laplacian is the sum of the two. A simultaneous diagonalisation of this form and the capacitive form, `LinearAlgebra.exists_basis_diagonal` from `MathlibExt.LinearAlgebra.SimultaneousDiagonal`, gives a basis `v_j` that is orthonormal for the total form and diagonalises the capacitive one with entries `t j`, and the proof checks that each `t j` lies in `[0, 1]`. In those coordinates the equation decouples mode by mode, and the voltage is the diagonal sum with `g_j = (v_j a)²`, to which `exists_reactance` applies with real square roots. The symmetry of `reactOp` is what forces the real part of `φ a − φ b` to vanish.

## The modules of this chapter

[`LadderContinuedFraction`](../quantum-observable-universe/lean/ElectricalNetworks/LadderContinuedFraction.lean) proves the continued-fraction step of a three-term recurrence and identifies one rung of a ladder with a star–mesh elimination and with a Möbius map, all over a commutative ring, and it works the balanced `q`-integers as an example whose ladder is passive. [`Reactance`](../quantum-observable-universe/lean/ElectricalNetworks/Reactance.lean) defines reactance functions in Foster's canonical form over an ordered field, proves their oddness, their exact difference quotient, their strict increase between poles and the sign change of their numerator between consecutive poles, and shows that a diagonal sum of mode terms is a reactance when square roots exist. [`ReactanceNetwork`](../quantum-observable-universe/lean/ElectricalNetworks/ReactanceNetwork.lean) works over the real numbers and proves that the driving-point impedance of a connected network of inductances and capacitances is `i` times a reactance function, solvable exactly away from its poles; the zeros between poles, which need the intermediate value theorem, are left to a file outside this library.
