# Colour k ≥ 2: four-strand mixed shapes (3,1) and (2,2)

Date: 2026-12-11. Owner: "merege. continue." Follows the octet cut (PR #13580).
Lean: `QOU/MassTheory/MTower/CableH4Cut.lean`. Exact check:
`computations/probes/mtower/h4_block_quasi_units.py`. No measured value, no fitting, no division.

## Literature

The minimal idempotents of the Hecke algebra `H_n(q)` come from the Jucys–Murphy elements
`J_{k+1} = g_k J_k g_k` (Dipper–James; Ram, "Seminormal representations of Weyl groups and
Iwahori–Hecke algebras", Proc. LMS 75, 1997; Wenzl 1988). For a standard tableau `T` the
product of `(J_k − q^{2c})` over the other addable contents at step `k` is a quasi-idempotent.
Over a field all of this is classical. What is new here is that the whole construction runs over
a commutative ring, and that it plugs into the tower transfer cut.

## Proved in Lean (no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`)

- `ev24_mul`: the four-strand window, written as `H₃·{1, c, cb, cba}`, multiplies on 24
  coefficients.
- `rescaled_quad` and `window_eq_ev24`: on any braided Markov tower, the window at `n` is spanned
  by the 24 words in `G = q g`. All coefficients are polynomials in `q`.
- `comm_window`: an element that commutes with the crossings commutes with the window.
- `rowcol_cut`: from row and column quasi units, a central block element and minimality, we get
  `κ¹² tr(x E y) tr(E) = κ¹² Σ_k tr(x r_k) tr(l_k y)`.

## Checked in exact arithmetic (not yet in Lean)

| Shape | Block scalar `κ` (up to `±q^m`) | Units |
|---|---|---|
| (2,2) | `[2]³[3]` | `r₁ = E·b·F₁`, `l₁ = F₁·b·E` |
| (3,1) | `[2][3][4]` | chain `E → c → F₁ → b → F₂` |

In the `G = q g` basis the generator also checked these properties: the block element
`Σ l_k r_k` commutes with `G₀, G₁, G₂`, and `E y E = μ(y) E` holds for a symbolic `y`.

## Not done

- Lean certificates for the H₄ unit identities. Plain `ring` on the 24-coordinate identities ran
  for more than 10 minutes on one shape. A kernel-checked polynomial certificate (reflection on
  integer coefficient lists) is the likely route.
- Nothing is wired into compute.
