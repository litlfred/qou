# The spectral decomposition of the q-heat kernel

Bean `qou-zljf`, on `conj:q-heat-kernel-spectral-decomposition`. The finite algebraic part was already proved (`prop:blockwise-functional-calculus`). This note settles the three open points: convergence, the q-Gaussian and the Fourier transform.

**Answer.**

1. **As written, the conjecture is false.** At `t = 0` the weights `d_λ(q)` do not give back `u₀`. Without the weights it is true, and proved on every `H_n(q)`, with uniqueness.
2. **Convergence is proved** for real `q > 1` and every `t > 0`, over all partitions of all sizes, even with weights as large as `D^(n²)`.
3. **The q-Gaussian does not come from the blocks.** A finite sum over blocks is never a Gaussian in `t`.
4. **The Fourier transform on `Rep SU_q(2)` is not the right index.** Partitions with the same spin have different rates.

Lean, no measured value:

- `folio/quantum-observable-universe/lean/QOU/Core/HeckeTowerRates.lean`, over ordered commutative rings;
- `folio/quantum-observable-universe/lean/QOU/Transcendental/Core/HeckeTowerHeat/`: `Solution`, `Uniqueness`, `TailBound`, `Convergence`, `BanachSeries`, `NotGaussian`, over the real numbers, one analytic step in each.

No paper text was changed.

## 1. The weights

The conjecture says `u(t) = Σ d_λ(q) exp(-μ_λ t) π_λ(u₀)`, with `π_λ` the projection on the block of `λ`. At `t = 0` this must be `u₀`. The projections add up to `1`, so each `d_λ` must act as `1` on its block (`weights_are_one`). But `d_λ(q)` for `λ = (2,1)` is `[3]!/([3][1][1]) = q + 1/q`, and this is at least `2` for real `q > 0`.

The factor belongs to another formula. In the Peter–Weyl theorem the projection is `d_λ` times the convolution with the character. If `π_λ` is the projection, the factor is already inside. The conjecture itself names "a normalisation of `π_λ`" as missing; this is the answer.

**Corrected statement, proved.** Let `Δ` be the element that acts by `μ_λ` on each block. Then `u(t) = Σ exp(-μ_λ t) e_λ u₀` solves `u' = -Δu` with `u(0) = u₀` (`heat_solution`), and it is the only solution (`heat_unique`). For fixed `n` the sum over partitions of `n` is finite, so there is no question of convergence.

## 2. Convergence over the tower

Take all partitions of all sizes. Then the sum is infinite.

- A partition of `n` has a longest side `m ≥ √n` (`card_le_side`). It has a cell with content `m - 1` or `1 - m`. So its rate is at least `[m-1][m-2] ≥ q^(m-3)`, for `m ≥ 3` (`rate_ge`, `rate_ge_pow`).
- At most `2^(m²)` partitions have the longest side `m` (`card_side_le`).
- The weight `[n]!/Π[h]` is at most `(2q)^(n²)` (`dim_le`), so at most `(2q)^(m⁴)`.
- Hence the sum is bounded by `Σ_m 2^(m²) D^(m⁴) exp(-t q^(m-3))`, which converges (`tail_summable`).

**The topology.** The sum converges absolutely in every Banach space in which the blocks of `u₀` have norm at most `D^(n²)` for some `D` (`heat_series_summable`). In particular this covers bounded blocks. At `t = 0` nothing is gained, and the blocks of `u₀` must be summable themselves. For `0 < q < 1` the rates are the same as for `1/q`. For `q = 1` this proof does not apply.

## 3. The q-Gaussian

`prop:q-gaussian-solves-q-heat` is about functions on `ℝⁿ`. On the diagonal the Gaussian is `C t^(-n/2)`. A finite sum over blocks is a constant plus decaying exponentials. The two are never equal for all `t ≥ 1` (`not_gaussian`, with `t = s²`). The Gaussian comes from the spatial modes with the eigenvalue `q^(-2)|k|²`, which have a continuous spectrum. For the infinite tower this is not in Lean.

So `Δ_q` does not act on a block by the single number `μ_λ` when there are spatial modes. On a mode with wave vector `k` the paper's own expansion gives `μ_λ + q^(-2)|k|²`.

## 4. The Fourier transform

The conjecture speaks of the isotypic parts of `Rep SU_q(2)`, and calls them equivalent to partitions of `n`. They are not. A partition with two rows gives the spin `(λ₁ - λ₂)/2`, and one with three rows or more gives none. The empty partition and `(2,2)` both have spin `0`, but their rates are `0` and `q + 1/q` (`rate_not_spin`). So the rate is not a function of the spin. The right transform is the projection on the blocks of `H_n(q)`, as in section 1.

## 5. Proposed text (needs litlfred's approval)

1. Replace the conjecture by a theorem: the corrected statement of section 1 for each `n`, and the convergence of section 2 for the tower.
2. Drop the weights `d_λ(q)` and the phrase about `Rep SU_q(2)`.
3. In `q-heat-kernel-peter-weyl-interpretation`:
   - "The dimension weights grow at most polynomially" is false. For the squares they grow faster than every exponential of `n`. The convergence holds anyway.
   - `(1,1)` has the rate `0`, by the paper's own table. So it does not carry the leading heat flow.
   - The partitions do not give the q-Gaussian back.

## 6. Literature

For compact groups the heat kernel is `Σ d_λ exp(-tμ_λ) χ_λ`, with characters and not projections; this is where the weight belongs. It is classical and is stated here from memory. One search found work on heat traces for `SU_q(2)` (arXiv:1801.03982), which I did not read. I did not find the sum over the Hecke tower.
