import QOU.Transcendental.MathlibExt.ImplicitScalar.ExistsSqrtBranch
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Complex.Basic

/-!
# Scalar implicit function theorem — solving `f x y = 0` for `y`

Bean `qou-trns`. The envelope step `dS/dφ = 2φ` needs the roots `yⱼ(x)` of the
GGM curve to be **differentiable in `x`**, and that is the implicit function
theorem for one equation in one unknown with one parameter.

## Why this is a Mathlib gap

Mathlib has an implicit function theorem — `Mathlib/Analysis/Calculus/Implicit.lean`
— but it is the general Banach-space version built on `ImplicitFunctionData`,
which presents the solution set through a complemented-subspace splitting
(`leftFun`/`rightFun`, and `implicitFunction : F → G → E` taking a point of
`ker f'`). That is the right shape for a submanifold and the wrong shape for
"solve for `y` as a function of `x`". It is also, as of this writing, imported by
nothing else in Mathlib.

What is missing is the scalar case in the form everyone actually uses:

    f x₀ y₀ = 0,  ∂f/∂y ≠ 0   ⟹   ∃ g,  g x₀ = y₀,  f x (g x) = 0 near x₀,
                                        g' x₀ = −(∂f/∂x)/(∂f/∂y)

`exists_hasDerivAt_implicit` below is that statement, over any complete
nontrivially-normed field — so `ℂ` for this application, and `ℝ` for free.

## The construction

The standard one, done concretely rather than through `ImplicitFunctionData`:
straighten the graph with `Φ(x,y) = (x, f x y)`, whose derivative

    L (a,b) = (a, A·a + B·b),      A = ∂f/∂x,  B = ∂f/∂y

is invertible exactly when `B ≠ 0`, with `L⁻¹(a,b) = (a, (b − A·a)/B)` written
down explicitly (`ContinuousLinearEquiv.equivOfInverse`). Then Mathlib's inverse
function theorem applies to `Φ`, and

    g x := (Φ.localInverse (x, 0)).2

is the branch. `eventually_right_inverse` gives `Φ(Ψ(x,0)) = (x,0)`, whose first
component says `Ψ(x,0) = (x, g x)` and whose second says `f x (g x) = 0`. The
derivative falls out of `to_localInverse` composed with `a ↦ (a,0)`, and
`L⁻¹(1,0) = (1, −A/B)` is where the IFT formula comes from.

## ⚠ Where this does NOT apply on the transport arc, and why that is expected

`∂curve/∂y ≠ 0` is exactly "`y` is a **simple** root", i.e. the discriminant does
not vanish. On the 5₂ transport arc the discriminant **does** vanish, at
`θ = 137.9206708879635°` — that is `exists_unit_circle_disc_zero`, proved in
`QOU/QBeta/FiveTwoDiscriminant.lean`. Two of the three branches collide there and
no differentiable labelling of individual roots survives it.

So this theorem gives the branches on `[0,π] ∖ {φ₀}` and cannot give them at
`φ₀`. That is not a defect: it is why
`QOU/Archimedean/ConstantOffOnePoint.lean` exists —
`constant_of_hasDerivWithinAt_zero_off_point` glues a derivative identity that
holds off one point into a statement on the whole interval, using continuity
there. The two bricks are built for each other.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. This is one hypothesis
of the envelope step, not the envelope step, and certainly not the sum rule.

This file is split into a chain under `ImplicitScalar/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
