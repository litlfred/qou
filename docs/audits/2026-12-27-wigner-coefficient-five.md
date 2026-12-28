# Does the isospin Casimir give the Wigner coefficient `[5]_q! m_e`?

Bean `qou-nvth`, block `conj:wigner-coefficient-derivation`. This follows the closed bean `qou-wg3c`, which found that the coefficient is not derived and that the paper gives several Wigner coefficients.

**Answer: no.** The block's argument starts from the trace `tr_M(T²)` on five strands. That trace is computed here, and it is far from `[5]_q!` for every real `q > 0`. No other weighting of the same blocks helps. So the coefficient has no derivation, and the only argument for it fails.

Lean: `folio/quantum-observable-universe/lean/QOU/MassTheory/IsospinCasimirTraceFive.lean`, over an (ordered) commutative ring. No measured value enters. No paper text and no scored value was changed.

## 1. The trace

Let `d = q + 1/q`. On five strands three isospins occur: 1/2 five times, 3/2 four times, 5/2 once. The Markov weight of one copy is `[2T+1]/d⁵`. The Casimir with value `T(T+1)` at `q = 1` is

    c(T) = (q^(2T+1) + q^(-2T-1) - d) / (q - 1/q)².

The result is (`trace_eq`), with `x = (d² - 2)/d`,

    tr_M(T²) = (d + 1)/(d + 2) · (1 + x + x² + x³ + x⁴).

At `q = 1` this is 15/4, five times the value 3/4 of a single strand. The quantum factorial there is 120.

By hand the same formula holds for `n` strands, with `n` terms in the sum. The reason is that the character of a spin at `q²` turns the Casimir's trace into an `n`-th power. At `q = 1` it gives `3n/4`, which is not `n!` for any `n`.

The argument in the block uses the plain value `T(T+1)` for every `q`. The result is the same: that is at most 35/4, and `[5]_q!` is at least 120.

## 2. Any other weights

For `d ≥ 2`, that is for every real `q > 0`, the three values increase with `T`, and the largest is still below `[5]_q!` (`values_le`, `top_lt`). So no weighted mean of them equals `[5]_q!` (`average_lt`). This covers every trace state, not only the Markov trace.

A quantum factorial counts the elements of the symmetric group with weights. It is the size of the algebra, and a normalised trace divides by it. This explains why a trace cannot produce it.

## 3. The paper has two Wigner scales

`rem:wigner-np-pairing` takes `[3]_q[2]_q² m_e` for the same energy. At `q = 1` that is 12, against 120. No factor `k ≥ 1` turns `[5]_q!` into it (`hook_ne`). The mass formula for light isotopes uses the first one. It enters as `min(Z,N)/A`, and since `min(Z,N) = (A - |N-Z|)/2`, the coefficient of `|N-Z|/A` in it is half of that.

Also, the block says "the Wigner term (term 9) of the mass formula". The conjecture it cites has seven terms, and none of them is a Wigner term.

## 4. Where the number came from

This is not part of any proof. At the proton value of `q`, `[5]_q! m_e` is 67.1 MeV. Until 21 November the Lean file held an axiom that this is within 3 % of a fitted 68.9 MeV. That agreement was the support for the level 5.

## 5. What the paper does derive about the Wigner energy

`prop:wigner-term-range-active-orbitals` shows that a Wigner term of bounded range needs a pair strength that follows the Fermi level. A fixed coefficient such as `[5]_q! m_e` does not have that property. So the open question is the pair strength near the Fermi level, not a quantum integer.

## 6. Proposed change, for the owner's approval

- Retire `conj:wigner-coefficient-derivation` and `prf:wigner-coefficient-derivation-sketch` to fsh-guts, with the Lean definition.
- In the introduction of the section, drop the half sentence "conditional on it, the Wigner coefficient is [5]_q! m_e".
- Optional: keep the trace of section 1 as a proposition. It is a clean closed form.

`rem:wigner-np-pairing` already says that it is an identification and not a derived result, so it can stay.

## 7. Literature

The eigenvalues of the quantum Casimir and the quantum dimensions are standard (Kassel, *Quantum Groups*; cited from memory). No search was made for the closed form of the trace.
