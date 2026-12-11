# Colour k ≥ 2: the cut through an octet (mixed-shape) cable

Date: 2026-12-11. Owner prompt: "continue" (after the colour-k cable chart, PR #13461).
Lean: `QOU/MassTheory/MTower/CableOctetCut.lean`. Pure algebra over a commutative ring; no
measured value, no fitting, no division.

## Gap

`CableTransferCut.transfer_cut` (#13227 era) cuts a trace through a cable that carries a
`d × d` block, given genuine matrix units of that block in the cable window. Their existence on
the braided tower was left open ("not constructed on the braided tower here"). `KaroubiTLDecomp`
shows that sl₂ cables split into one-row Jones–Wenzl pieces, so the only mixed shape that matters
for colour is the sl₃ octet `(2,1)` on three strands.

## Literature

The `(2,1)` block of the Hecke algebra `H₃(q)` and its matrix units are classical: Hoefsmit's
seminormal form, and Wenzl, "Hecke algebras of type Aₙ and subfactors" (Invent. Math. 92, 1988),
which builds the idempotents from the tower. Over a field with `[2][3] ≠ 0` nothing here is new
in kind. What this note adds is that the identities hold over any commutative ring containing `q`
and `q⁻¹`, with the block size `[3]! = [2][3]` kept as a scalar, and that they plug into the
tower-level transfer cut.

## Results (all proved, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`)

| Lean | Statement |
|---|---|
| `quasi_transfer_cut` | transfer law for quasi units `e_ik e_lm = δ_kl c e_im`, multiplied by `c⁵` |
| `ev_mul`, `window_eq_ev` | the three-strand window is spanned by `1, a, b, ab, ba, aba`; products on coefficients |
| `u_ij_kl` (16) | `E_ij E_kl = δ_jk [2][3] E_il` |
| `octet_full`, `octet_min` | block fullness and minimality of `E₀₀`, with explicit `μ(v)` |
| `octet_cut` | `c⁵ tr(x E₀₀ y) tr(E₀₀) = c⁵ Σ_{k<2} tr(x E₀ₖ) tr(Eₖ₀ y)`, `c = [2][3]` |

The units, with `[2] = q + q⁻¹` and `[3] = q² + 1 + q⁻²`:

- `E₀₀ = [2] + q[2]·a − q⁻²·b − q⁻¹·ab − q⁻¹·ba − aba`
- `E₁₁ = [2] − q⁻¹[2]·a + q²·b − q·ab − q·ba + aba`
- `E₀₁ = [3]·(b + q·ab − q⁻¹·ba − aba)`
- `E₁₀ = b − q⁻¹·ab + q·ba − aba`

They were found with exact sympy arithmetic (central idempotent `1 − e₊ − e₋`, `a`-eigenspace
split, off-diagonals through `b`), and every identity was checked modulo `q q⁻¹ = 1` before the
Lean certificates were generated.

## Reading

A chain glued through octet cables is a product of `2 × 2` transfer matrices
`M_jk = tr(E_j0 · x · E'_0k)` with explicit entries, which replaces the scalar cut that fails
for mixed shapes (`CentreChartVsTrace.scalar_cut_fails_mixed`). Over a ring where `[2][3]` is a
non-zero-divisor the `c⁵` cancels.

## Not done

- Nothing is wired into production compute.
- Shapes past three strands (for example `(3,1)`, `(2,2)` for k ≥ 3 cables) would need the same
  construction in `H₄`; the six-word calculus does not cover them.
