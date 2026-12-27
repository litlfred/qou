# Is the categorical Fourier transform the transform of a Peter–Weyl decomposition?

Bean `qou-1zh7`, on `conj:categorical-fourier-peter-weyl`. The conjecture says that `A` has a Peter–Weyl decomposition over `ℤ[q, q⁻¹]`, that the categorical Fourier transform is the transform it induces, and that this transform turns the q-convolution into the product on each irreducible.

**Answer.** Not as stated. Two of the three claims fail, and a corrected version is proved for `A = O_q(SU(2))`.

Lean, over commutative rings, no measured value: `lean/CompactQuantumMetrics/OqSU2FourierTransform.lean` and `lean/QOU/Core/FourierBlockTraces.lean`.

## 1. The decomposition does not exist over `ℤ[q, q⁻¹]`

If `A = R·1 ⊕ C` with `Δ(C) ⊆ C ⊗ A`, the projection to `R·1` is an invariant functional `h` with `h(1) = 1`. Invariance forces `[k+1]_{q²} h((βγ)^k) = (−q)^k` (`qInt_mul_invariant`), so every `[k+1]_{q²}` is a unit (`isUnit_of_splitting`). In `ℤ[q, q⁻¹]` the element `1 + q²` is not a unit (`no_splitting_laurent`).

Existence is known here when every `q^k − 1` is a unit, from `haarState_biinvariant` and `spinBasis`. Between the two conditions, for example at `q = 1` over `ℚ`, nothing is claimed.

## 2. The component transform

For a functional `φ` on `A` the matrices `φ(D^n_ij)` give a bijection onto all families of matrices, and convolution becomes the matrix product (`fourier_peterWeyl`).

## 3. The trace-paired transform is a different map

If the generator is the scalar `x_j` on the block `j`, then `𝓕[f] = Σ_j tr(p_j f) exp_q(i x_j ξ)`. It determines the block traces and nothing more (`fourier_eq_iff`). It is not multiplicative on a block of non-zero trace, unless the trace is 1 and `x_j = 0` (`fourier_block_not_mul`).

## 4. Literature

- S. L. Woronowicz, *Compact matrix pseudogroups* (1987): the decomposition over the complex numbers. Cited in the block.
- The component transform on a direct sum of matrix coalgebras is standard (Sweedler, *Hopf Algebras*, 1969). Cited from memory.
- That quantum coordinate rings over `ℤ[q, q⁻¹]` have filtrations by such pieces but no direct sum decomposition is known from the theory of good filtrations. From memory, not checked against a source. The argument in section 1 is direct and does not use it.
