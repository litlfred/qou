# Is the heat flow of `q` the gradient flow of an action?

Bean `qou-d5fo`, on `conj:q-harmonic-flow`: `∂ₜ q = -Δ_q q` with `Δ_q = q⁻²Δ + q⁻¹(1 - q⁻¹)𝔠 + (1 - q⁻¹)²Δ_ξ`.

**Answer.** No, not when `q` in the coefficients is the field itself. For the flow as written, on a base with a fibre, no action gives it, for any metric on the field values that acts point by point. With `q` in the coefficients held fixed it is a gradient flow, but then it is the `q`-heat equation that the paper already defines, and nothing new is claimed.

Lean, over commutative rings, no measured value: `folio/quantum-observable-universe/lean/QOU/Core/QHarmonicFlowAction.lean`. No paper text was changed.

## 1. Setting

The field `q` is sampled at finitely many points. Functions of these values form a commutative ring with commuting partial derivatives `D x`. Polynomials are one example (`polynomialCoordinates`). The three Laplacians are arbitrary kernels `a` (base), `b` (drift) and `c` (fibre).

A flow `∂ₜ q = -G` is the gradient flow of `E` for the pointwise metric with weights `ρ` when `ρ_x G_x = D_x E`. The weight `ρ_x` depends only on the value of `q` at `x`. Since `D_x D_y E = D_y D_x E`, this forces

`ρ_x · D_y G_x = ρ_y · D_x G_y` for `x ≠ y` (`weighted_symmetry`).

## 2. What is proved

**Fixed `q` in the coefficients.** If the kernel `k` is symmetric, `2 Σ k_xy q_y` is the gradient of `Σ k_xy q_x q_y` (`gradient_quadratic`). If the operator is a gradient at all, `k` is symmetric (`symmetric_of_gradient`). So the drift term must be symmetric, and the flow is then the one of `def:q-heat-equation`, applied to `u = q`.

**`q` read at the field, base only.** With only `q⁻²Δ`, the flow is a gradient flow: the action is the Dirichlet energy and the metric on field values is `q² dq²` (`base_part_is_gradient`).

**`q` read at the field, base and fibre.** Let a point have one base bond and one fibre bond that the other terms do not touch. The base bond forces `ρ_x q_x⁻²` to be constant. The fibre bond forces `ρ_x (1 - q_x⁻¹)²` to be constant. Their quotient `(q_x - 1)²` would be constant, but `q_x` is a variable. So no action and no pointwise metric gives the flow (`not_gradient_pointwise`).

**The divergence form.** One can also read `Δ_q` as `δ(q⁻² d q) + …`, with the coefficients inside the divergence. The same quotient appears, and the same conclusion holds for every pair of coefficients with ratio `(q - 1)²` (`not_gradient_divergence`).

**The categorical action.** In the paper `q` is a unit of the base ring, so `𝔖_q` is not a functional of a field `q(p)` and has no gradient in one. If `q` were made to vary by point in terms that contain no difference of `q` between points, the gradient flow would not couple two points, so no Laplacian of `q` could appear (`pointwise_action_no_bond`). If derivatives of `q` were added to the action, the two exclusions above still apply, because they hold for every `E`.

**The name.** The harmonic-map heat flow into the positive numbers with their invariant metric `dq²/q²` is the ordinary heat equation for `log q`. For a derivation, `(q⁻¹q')' = q⁻¹q'' - (q⁻¹q')²` (`log_second_derivative`). So that flow has a quadratic term in the gradient of `q` which the conjecture lacks. The conjectured equation is not a harmonic-map flow for that metric.

## 3. Limits

- The proof is for finitely many points, with the drift term absent on the two bonds used. It is a statement about the discretised flow for every such discretisation; no continuum limit was taken.
- The metric is pointwise. Transport metrics (Otto), which are not pointwise, are not excluded. By hand, for the divergence form: with mobility `φ'(q)/F''(q)` along the base and `ψ'(q)/F''(q)` along the fibre, the flow is the gradient flow of `∫F(q)` for every convex `F`. So such a metric works for every `F`, and does not select an action or `q₀`.
- Every constant `q` stays stationary, so the flow never selects `q₀`. This was known.
- The Lean class `QOU.LocalQ.QHarmonicFlow` assumes the flow as a field with a free operator. It proves nothing about the flow.

## 4. Proposed text (needs litlfred's approval)

1. Recommended: retire `conj:q-harmonic-flow` and its Lean class to fsh-guts. The version with fixed `q` is already `def:q-heat-equation`. Edit the mention in `observation-observer-colimit-intro.md`.
2. Or keep it as a definition: "the `q`-heat equation at fixed `q₀`, applied to a small change of `q`", with the statement that it is not derived from an action, and without the words "harmonic map".

## 5. Literature

- The symmetry condition is the classical integrability (Helmholtz) condition for a variational operator; it is reproved here, not cited.
- J. Eells and J. H. Sampson, Amer. J. Math. 86 (1964) 109: the harmonic-map heat flow. Cited from memory, not reread.
- Nonlinear diffusion as a gradient flow for transport metrics: arXiv:1508.00549, arXiv:2212.06092. Found by search; titles only.
- In the repository: `docs/scope/2026-06-16-local-q-evolution-routes.md` already calls the flow a new postulate, and the audit of 2026-11-28 calls the block "not a conjecture".
