# The frame-coaction operator on many strands

**Date:** 2026-12-27 · issue #20421
**Lean** (4.24.0, no `sorry`; axioms among `propext`, `Classical.choice`, `Quot.sound`):
[`PairInteraction`](../../folio/quantum-observable-universe/lean/QOU/QuantumGroup/PairInteraction.lean), [`OverUnder`](../../folio/quantum-observable-universe/lean/QOU/QuantumGroup/OverUnder.lean)
**Related:** [`2026-12-23-bridge-a-locality-and-independence.md`](2026-12-23-bridge-a-locality-and-independence.md) §2

No measured value enters, and nothing here is an energy of a particle. No content block or status changes.

**Setting.** `P_X = (χ ⊗ 1) ∘ δ_X` for the calculus of least dimension, with its free scale set to 1. `V` is the two-dimensional strand, `p = q⁻¹`, `d = q + p`, `h = q − p`. On total spin `n/2` the value is `f(n) = q^(n+1) + p^(n+1) − q − p` (cited eigenvalues; not proved in Lean).

## 1. Aligned spins: a term for every number of strands

The `k`-strand term is the alternating sum over subsets, `T_k = Σ_j (−1)^(k−j) C(k,j) f(j)`. For `k ≥ 1`:

| Statement | Ring | Lean |
|---|---|---|
| `T_k = q(q − 1)^k + p(p − 1)^k` | any commutative ring | `top_term` |
| `q^(k+1) T_k = (q − 1)^k (q^(k+2) + (−1)^k)` | commutative ring, `qp = 1` | `top_product` |
| `T_k = 0` only if `q = 1` or `q^(k+2) = −(−1)^k` | domain, `qp = 1` | `top_term_eq_zero_iff` |
| `T_2m` is `(d − 2)^m` times `q^(m+1) + p^(m+1)`; `(d − 2)^(m+1)` divides `T_(2m+1)` | commutative ring, `qp = 1` | `top_even`, `top_odd_dvd` |

So if `q` is not a root of unity, no `T_k` vanishes, and the expansion stops at no number of strands. Near `q = 1` each further pair of strands costs one more factor `d − 2`.

## 2. Strands that are not neighbours: two versions

Let `e₁, e₂` be the Temperley–Lieb generators on three strands and `σ_i = q − e_i`. On strands 1 and 2, `P₁₂ = h²(d − e₁)`. A loop around strands 1 and 3 can pass strand 2 on either side:

`P₁₃ = σ₂ P₁₂ σ₂⁻¹` or `P₁₃' = σ₂⁻¹ P₁₂ σ₂`, with `P₁₃ − P₁₃' = h³ (e₁e₂ − e₂e₁)`.

The underlying identity for `e₁` is `over_sub_under`; it holds in any algebra over a commutative ring.

* The two have the same eigenvalues and agree on aligned spins.
* Closed up with a word whose coefficients of `e₁e₂` and `e₂e₁` are `x` and `y`, they differ by `h³ (y − x) d (d² − 1)`. This is zero for the identity and for the electron word `σ₁σ₂σ₁`, which equals its own reversal.
* For the proton word `(σ₁σ₂⁻¹)³` the difference is `−h³ d (d² − 1)(d² − 2)(d² − 4)`. In Lean, `proton_mul_comm` writes the word times `e₁e₂ − e₂e₁` in the four words `e₁, e₂, e₁e₂, e₂e₁`, and `proton_closed` evaluates that with the closed values `d², d², d, d`.
* Reversing words exchanges the two versions.

`P` on all three strands does not depend on the choice. Its split into two-strand and three-strand terms does.

## 3. What is missing

A split of the interaction into pair and three-strand terms needs a rule for the side. None was found among the definitions, named choices and owner rulings that were listed for this derivation. That is a search, not a proof that none exists.

## 4. Literature

The two versions are known. Crampé, Gaboriaud, Vinet and Zaimi, *Revisiting the Askey–Wilson algebra with the universal R-matrix of U_q(sl₂)* ([arXiv 1908.04806](https://arxiv.org/abs/1908.04806)), define two intermediate Casimirs `C₁₃⁽⁰⁾` and `C₁₃⁽¹⁾` by conjugation with the R-matrix (eqs. 16, 17) and show that they are conjugate to each other (eq. 23). They also note that the undressed `C₁₃` does not commute with the quantum group when `q ≠ 1`. For three strands `V` the centraliser is the Temperley–Lieb algebra ([arXiv 2008.04905](https://arxiv.org/abs/2008.04905), Theorem 6.2). Both papers were read through a summary of the text, not in full. The formula for `T_k` and the closed value for the proton word were not looked for beyond this short search.
