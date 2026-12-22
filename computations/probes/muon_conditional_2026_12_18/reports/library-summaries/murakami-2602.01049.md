# H. Murakami — The generalized volume conjecture for the figure-eight knot parametrized by a complex number with small imaginary part

Hitoshi Murakami, arXiv:2602.01049 (Feb 2026). Source: https://arxiv.org/abs/2602.01049

> Fair-use research summary (2026-12-18). No full text reproduced. **PDF not saved:** downloads from arxiv.org, export.arxiv.org, msp.org and ddd.uab.cat were refused by the session proxy (HTTP 403). This summary was written from a text extraction of the arXiv PDF read through the web-fetch tool (first ~100 kB of text unless noted). Statements are paraphrased with the paper's own equation numbers; check them against the PDF before use in any QOU proof.

## Main statements (Thm 1.5)
Setting: J_N = J_N(4₁; e^{ξ/N}), with ξ = a + bi, a > 0, 0 < b < π/2, ξ ∈ Γ, and Γ split by the sign of Re S(ξ)/ξ.
- **Γ₊:** J_N = √π/(2 sinh(ξ/2)·T(ξ)^{1/2}) · (N/ξ)^{1/2} · exp(S(ξ)N/ξ) · (1 + O(N⁻¹)).
- **Γ₀:** the same term + 1/Δ(e^ξ) + O(N^{−1/2}).
- **Γ₋:** J_N = 1/Δ(e^ξ) + O(N⁻²). Prop 5.8 gives the same when cosh a − cos b < 1/2.
- **Ingredients:**
  - T(ξ) = 2√((2cosh ξ + 1)(2cosh ξ − 3)), the adjoint Reidemeister torsion (§6).
  - Δ(t) = −t + 3 − t⁻¹ (Lemma 5.7).
- **Real ξ, from the introduction (earlier work):**
  - 0 < ξ < κ = arccosh(3/2): J_N → 1/Δ(e^ξ).
  - ξ = κ: growth of order N^{2/3}.
  - ξ > κ: the Γ₊ formula (Murakami–Tran 2109.04664, held).
- Note **κ = arccosh(3/2) = 2 log φ**, the cat-map entropy: cosh(2 log φ) = (φ² + φ⁻²)/2 = 3/2.

## Relevance
- QOU's q is real. At real ξ the exponent is S(ξ)/ξ, not Vol, and Vol appears only at ξ = 2πi.
- The leading power is N¹ (Vol/ħ-type), not N².
- Below the entropy threshold the answer is the *Alexander* (cyclic-cover) datum, which agrees with the N6 no-go.
- The error terms are powers of 1/N, not exp-small.

This supports the expectation that N2 gives a clean derived negative.
**Feeds:** B, N2, N6. **Not held** (Murakami–Tran 2109.04664 is held).
