# Is the Borel variable the loop proper time?

Bean `qou-q04o`, on `conj:schwinger-measure-computational-time`.

**Answer.** No, not as the conjecture states it.

1. The loop has many modes. Its proper-time moments are the binding normaliser only if every eigenvalue of the Laplacian is the same number `1`. A torus does not satisfy this.
2. The binding series, divided by that normaliser, has no Laplace integral over the proper time, for any real argument except `0`.

What is true: for one mode with the eigenvalue `μ`, the Borel variable is `μ s`. The factor is different for each mode, so there is no common variable.

Lean, no measured value, under `folio/quantum-observable-universe/lean/QOU/`: `MassTheory/BorelVariableLoopModes.lean` over ordered commutative rings, and `Transcendental/MassTheory/BorelProperTime/` with `InfiniteModes` and `BindingLaplaceDiverges` over the real numbers. No paper text was changed.

## 1. The two objects

**The loop measure.** It is `log det' Δ = -∫ (ds/s) (Tr exp(-sΔ) - dim ker Δ)`, on the Bring Jacobian, a flat torus of real dimension 8 (`docs/audits/2026-07-25-r2core-schwinger-measure-exploration.md`, section 1). So the weight of the proper time `s` is `ς Σ exp(-μ s) ds/s`, over the eigenvalues `μ > 0`.

**The binding series.** The periods are `I(n)/n`, with the involution numbers `I(n)`. The normaliser is `N(n) = (n-1)!`, and `I(n)/n!` remains (`KeystoneBridgeC1Binding.lean`). The generating function of `I(n)/n!` is `exp(y + y²/2)`.

**The conjecture** says `N(n) = ∫ s^n e^(-s) ς ds/s`, and calls `e^(-s) ς ds/s` "the loop's proper-time measure". This is one mode with `μ = 1`, and not the measure of the determinant. The July audits compared the moments of `e^(-s) ds/s` with `N(n)`. That identity is Euler's integral, and it is correct. The step from there to the loop was not checked.

## 2. The loop has the wrong moments

By Euler's integral, one mode has the `n`-th moment `(n-1)! μ^(-n)`. The loop has `ς (n-1)! Σ μ^(-n)`. To be `(n-1)!` this needs `ς Σ μ^(-n) = 1`.

- If this holds for three consecutive `n`, every `μ` is `1`, and `ς` times the number of modes is `1` (`single_scale`). The proof is one line: `Σ ς μ^(-n) (μ^(-1) - 1)² = 0`, and no term is negative.
- The same holds for infinitely many modes (`infinite_single_scale`). Any three consecutive orders are enough, since the sum is infinite for small `n`: on a torus of dimension 8 it converges only for `n > 4`.
- So two different eigenvalues are too many (`two_values_fail`). A torus has infinitely many.
- The unit: `ς = 1` needs exactly one mode. On a torus the modes `k` and `-k` have the same eigenvalue, so there are at least two (`pair_unit`). The conclusion "the unit is forced to be 1" does not follow for the loop.

**Scale freedom.** The premise P1 says that the proper time has no scale. The factor `e^(-s)` has one: in the variable `λ s` the `n`-th moment changes by `λ^n`. So `e^(-s) ds/s` with the exact moments `(n-1)!` fixes a scale. The measure `ds/s` alone has no finite moments. The two premises do not fit together without a rule that picks `μ = 1`.

## 3. The binding series has no such integral

The integral would be `∫ e^(-s) (exp(xs + (xs)²/2) - 1) ds/s`. For every real `x ≠ 0` the function is not integrable (`not_integrable`), because `(xs)²/2` beats `s`. Each single order can be integrated, and this is what the audits checked.

This agrees with what was known: `I(n)` grows like the square root of `n!` (`BindingGevreyHalf.lean`), so the fitting Borel variable goes with the square of `s` and not with `s` (`docs/audits/2026-07-12-alien-calculus-review-binding-gevrey-half.md`, sections 2 and 3). For complex `x` near the imaginary axis the integral converges. This case is not in Lean.

## 4. What stays

- The normaliser `N(n) = (n-1)!` and Euler's integral.
- The uniqueness of `e^(-s) ds` for the factorial moments, and the convergence of the balanced kernels to it. These are statements about one kernel, not about the loop.
- The choice `ς = 1` in `def:schwinger-measure-unit`, as a convention. It loses this argument for it, as the block already says that the unit is not proved.

No scored value uses the conjecture, by its own last paragraph.

## 5. Proposed text (needs litlfred's approval)

1. Retire the conjecture `conj:schwinger-measure-computational-time`, or restate it: "for one mode with the eigenvalue `μ`, the Borel variable is `μ s`", which is a short proposition.
2. Move the section on the self-adjoint extensions into a remark about the balanced moment problem, without the loop.
3. In `schwinger-measure-unit-canonicity`, drop the sentence that the identification forces `ς = 1`.

## 6. Literature

The Mellin transform of the heat trace gives the zeta function of the Laplacian, `∫ s^n Tr' exp(-sΔ) ds/s = Γ(n) ζ(n)`. This is classical (Minakshisundaram–Pleijel, Ray–Singer) and stated from memory. I did no new search.
