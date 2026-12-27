# The categorical Laplace and Fourier transforms exist and are unique on moment sequences

Beans `qou-gm4q`, `qou-kdos`, `qou-wmcj`. Lean, over commutative rings, no measured value: `folio/quantum-observable-universe/lean/QOU/Core/MomentTransformUnique.lean`.

## What is proved

Let `eₙ = 1/[n]_q!`, and let `∗` be the product on sequences dual to `Δ_q`. For a unit `u` put `T_u[m](s) = Σ uⁿ eₙ mₙ sⁿ`.

- `T_u` is multiplicative (`momentTransform_mul`) and bijective (`momentTransform_bijective`).
- `T_u` is the only linear multiplicative map that sends the sequence `m₁ = 1` to `u s` (`momentTransform_unique`).
- `u = -1` is the Laplace transform (`laplace_characterisation`). `u = i` with `i² = -1` is the Fourier transform (`fourier_exists`, `fourier_characterisation`).

The only property of `q` used is `e_{i+j} [i+j choose i]_q = e_i e_j`, from `prop:q-exponential-exists`.

## Differences from the conjectures

- **Laplace, uniqueness.** The conjecture also asked that each coefficient depend on finitely many moments. That follows, so it is dropped.
- **Fourier, existence.** Proved with `ξ` formal. The definition said that `ξ` ranges over `Hom(1, A^∨)`; nothing in the paper evaluates the series there, so the definition now says formal variable.
- **Fourier, uniqueness.** The conjecture asked for an equivalence of functors that preserve Peter–Weyl projections, which are not defined. The new statement is equality of maps.
- **Still open.** The Peter–Weyl description, `conj:categorical-fourier-peter-weyl`.

## The old Lean structure

`QOU.CategoricalFourier` quantified its convolution law over every binary operation, which made every projection constant. It is replaced by the definition `fourier`.

## Literature

- G. Carnovale and T. H. Koornwinder, *A q-analogue of convolution on the line*, arXiv math/9909025: an analytic q-convolution on functions, with function algebras in which each function is determined by its q-moments, and its relation to a q-Fourier transform that depends only on the moments. The formal statement here has no convergence condition. I did not find the uniqueness statement there; I searched the text, and did not read it in full.
- That a multiplicative map of power series fixing the variable is the identity is a standard argument. I do not claim it is new.
