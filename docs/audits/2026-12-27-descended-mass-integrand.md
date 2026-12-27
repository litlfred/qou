# Is the descended mass integrand the mass integrand of the descended cycle?

Bean `qou-y6b1`, on `lem:topological-mass-cat-descended` and `rem:topological-mass-cat-descended-mass-reading`.

**Answer.**

1. **Hypothesis (D) holds under one exact condition,** that the densities of the two Frobenius forms agree. It holds in particular when both forms are counits. Proved.
2. **In the tower of the paper the hypothesis is empty.** If the differentials at a level are free of rank one, the next level is a polynomial ring. That ring has no Frobenius form, so the integrand at the upper level does not exist. Proved. For the tower cut at first order the hypothesis makes sense.
3. **The descended trace is not the mass.** On the dual numbers neither determines the other. Counterexample proved. They agree up to a factor exactly when the Casimir element is that factor.

So the reading `‖tr(τ̂ₙ(α))‖ = 𝔪(ϱ₀)` is false in general, and no norm repairs it.

Lean: `folio/quantum-observable-universe/lean/QOU/MassTheory/DescendedIntegrand.lean`. No measured value. No paper text was changed.

## 1. Setting

Let `A = A_n` and `B = A_{n+1}`, with the ascent `ℓ : A → B`, a ring homomorphism, and `r : B → A` with `r(ℓ(x)) = x`. The mass integrand of a cycle `ϱ` is `Ψ ∘ ϱ : 1 → B`, which is not an endomorphism. The lemma says "read as an endomorphism". I read it as `Ψ ∘ L_ϱ`, where `L_ϱ` is left multiplication, as `def:mass-identity` does. If the comultiplication is a map of right modules, this is left multiplication by `u ϱ`, with the density `u = Ψ ∘ η` (`massIntegrand_eq_leftMul_density`).

## 2. Hypothesis (D)

The descended endomorphism is `x ↦ r(u ϱ ℓ(x))`. In the paper's tower `r` is the augmentation, which is a ring homomorphism, and the base-level cycle is `ϱ₀ = r ∘ ϱ`. Then

> (D) holds for every cycle if and only if `r(u) = u₀` (`descent_iff_density`).

- If the Frobenius form is the counit at both levels, then `u = 1` and `u₀ = 1`, and (D) holds (`descent_of_counit`). This is the case of the coalgebra that a Frobenius form induces.
- For a retraction that is no ring homomorphism, such as the expectation of a Hecke algebra on a smaller one, (D) says `y₀ = r(y)` and `r(y ℓ(x)) = r(y) x`, with `y = u ϱ` (`descent_iff`). An expectation has the second property.
- For the Hopf comultiplication and an invariant integral `J`, the integrand is `x ↦ J(ϱ x) 1`. Then (D) for every cycle says `J = J₀ ∘ r` (`descent_haar_iff`, `descent_haar_form`). Such a `J` vanishes on every multiple of what `r` kills. So it is no Frobenius form, unless `r` is injective (`descended_form_degenerate`).

## 3. The upper level

`def:recursive-brane-tower` puts `A_{n+1} = Sym(Ω¹)` over `A_n`. If `Ω¹` is free of rank one, this is the polynomial ring `A_n[X]`. A Frobenius form with its finite dual basis would bound the degree of every polynomial (`no_dual_basis_polynomial`). For a higher rank the same argument works, but only rank one is in Lean. Such a ring also has infinite rank over `A_n`, so it is not finite free over `R` as the lemma asks, unless `A_n = 0`.

So the lemma, with the word "integrand" and with finite free levels, does not apply to the full tower where the differentials are free and not zero. It applies if the levels are cut at first order, as in `prop:topological-mass-jet-level`. The trace identity itself, for any endomorphism of finite free modules, is correct and not affected.

## 4. The trace and the mass

Let `J` be the Frobenius form at the base and `y = u₀ ϱ₀`. The mass is `J(y)`. The trace of left multiplication by `y` is `J(y c)`, with the Casimir element `c` (`trace_eq_casimir`, for commutative `A`). So:

> The trace is `J(y k)` for every `y` if and only if `c = k` (`trace_eq_iff`).

- For functions on a finite group with the counting form, `c = 1`, and the trace is the mass. For the normalised form, `c` is the order of the group.
- **Counterexample.** Let `A = R[ε]`, `ε² = 0`, with the form `J(a + b ε) = b`, which has the dual basis `1, ε` and `ε, 1` (`dual_form`). The mass of `a + b ε` is `b`, its trace is `2a`, and `c = 2ε` (`dual_trace`). The cycles `b ε` have every mass and trace zero (`dual_mass_not_trace`). The cycle `1` has mass zero and trace two (`dual_trace_not_mass`).

The dual numbers are the first-order jets of a line, so this is not an unusual case for the tower. A homomorphism to a normed ring cannot repair it: the two elements of `R` are independent before a norm is applied.

For the Hopf comultiplication with a normalised integral the trace of `Ψ ∘ L_ϱ` is `J(ϱ)`, which is the mass, as `def:mass-identity` already says.

## 5. Proposed text (needs litlfred's approval)

1. In the lemma, replace the hypothesis (D) by its condition: *if the levels carry Frobenius forms with densities `u`, `u₀`, `r_n` is a ring homomorphism, `ϱ₀ = r_n ∘ ϱ` and `r_n(u) = u₀`, in particular if both forms are counits*.
2. In the lemma, say that the levels are cut at first order.
3. In the remark, replace "neither is proved" by the result: the first step holds under the condition on the densities; the second is false in general, by the dual numbers, and true exactly when the Casimir element is `1`.

## 6. Literature

That the trace of left multiplication is the form of the product with the Casimir element, and that a Frobenius algebra is finite over its base, are standard facts on Frobenius algebras [@kock2004]. I did not look for a source for section 2.
