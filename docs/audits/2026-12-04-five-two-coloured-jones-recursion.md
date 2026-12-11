# The 5₂ coloured Jones recursion, proved at every q ≠ 0 (2026-12-04)

Lean: [`BraidKnotOctonion/AJFiveTwoAnnihilation.lean`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/AJFiveTwoAnnihilation.lean), sorry-free, axioms `propext, Classical.choice, Quot.sound` only.
Exact check: [`computations/probes/five_two_recursion/verify_recursion.py`](../../computations/probes/five_two_recursion/verify_recursion.py).
Model: the 4₁ telescope in `BraidKnotOctonion/AJFigureEightAnnihilation.lean`.

## Literature first

- Masbaum, *Skein-theoretical derivation of some formulas of Habiro*, AGT 3 (2003), Thm 3.2: cyclotomic expansion of twist knots `K_p` as a double sum. Cited, not proved here.
- Garoufalidis–Sun, *The non-commutative A-polynomial of twist knots*, JKTR 19 (2010): existence and computation of the inhomogeneous recursion for `K_p` by creative telescoping. This file re-derives the `p = 2` case independently and proves it in Lean.
- Cooper–Culler–Gillet–Long–Shalen tables: A-polynomial of 5₂, used only as the comparison target of the `q = 1` check.
- Ohtsuki, *On the asymptotic expansion of the Kashaev invariant of the 5₂ knot* (library `ki52`, `104171-qt-83`): the asymptotic statement kept as an axiom in `FiveTwoOhtsukiBridge.lean`.

## Statement in words (semantic equivalent of the Lean)

Let `K` be any field and `q ∈ K`, `q ≠ 0` (a root of unity is allowed). Put
`u_n = ∑_{k=0}^{n} q^{k²+k} [n,k]_q`, `h_n = qⁿ u_n`, and
`J_N = ∑_{n<N} h_n ∏_{j=1}^{n} (1 − q^{N+j})(1 − q^{j−N})`.

1. (`masbaumU_rec`) `u_{n+2} = (1 + q − q^{n+2} + q^{2n+4}) u_{n+1} − q(1 − q^{n+1}) u_n` in every commutative ring.
2. (`fiveTwoOperator_annihilates`) For every `N ≥ 0`, with `x = q^N`,
   `a₀(x) J_N + a₁(x) J_{N+1} + a₂(x) J_{N+2} + a₃(x) J_{N+3} = rhs(x)`, where
   - `a₀ = −x⁷q⁹(x−1)(xq²−1)(xq²+1)(x²q⁵−1)`
   - `a₁ = x²q⁵(xq−1)²(xq+1)(x²q⁵−1)(x⁵q⁶ − 2x⁴q⁵ − x³q⁵ − x³q² + x²q⁴ − x²q³ − x²q² + x²q + xq − 1)`
   - `a₂ = −q(xq²−1)²(xq²+1)(x²q−1)(x⁵q⁹ − x⁴q⁷ − x³q⁷ + x³q⁶ + x³q⁵ − x³q⁴ + x²q⁵ + x²q² + 2xq² − 1)`
   - `a₃ = −(xq−1)(xq+1)(xq³−1)(x²q−1)`
   - `rhs = −x²q⁴(xq+1)(xq²+1)(x²q−1)(x²q³−1)(x²q⁵−1)`.
3. (`fiveTwoOperator_specializes`) At `q = 1`, `x = M²`, `∑ a_j L^j = −(M−1)³(M+1)³(M²+1)² · A_{5₂}(L, M)` with
   `A_{5₂} = L³ + (M¹⁰ − M⁸ + 2M⁴ + 2M² − 1)L² − (M¹⁴ − 2M¹² − 2M¹⁰ + M⁶ − M⁴)L + M¹⁴` (AJ property).
4. (`coloredJones52_qholonomic`) the tower is q-holonomic with this explicit nontrivial witness.

`J_N` is Masbaum's expansion of the 5₂ coloured Jones polynomial once `f_n = u_n` (check [I] of the script, an identity of rational functions for `n ≤ 8`; this is the q-binomial form of Masbaum's `p = 2` coefficient). At `q = e^{2πi/N}` it is the Kashaev invariant in the normalisation of `computations/probes/five_two_exact_jet/kashaev_masbaum.py`.

## How the proof works

The certificate is `G(n) = x · R_n(x) · W(x, qⁿ, h_n, h_{n+1})` with
`R_n = ∏_{j<n}(1 − x⁻¹q^{j−2})(1 − xq^{j+1})` and `W` a Laurent polynomial carrying the factor
`κ'(x) = (qx+1)(qx²−1)(q²x+1)(q³x²−1)(q⁵x²−1)`. The rational Zeilberger certificate has poles at
`x = 1, q⁻¹, q⁻², q⁻³`; these are exactly the six extra roots built into `R_n`, so the only divisions
left are by powers of `q` and `x`. That is why the theorem needs no genericity hypothesis and holds at roots
of unity. `G(0) = −rhs` and `G(N+3) = 0` at `x = q^N` (a factor of `R_{N+3}` is `1 − q^{−N}q^{N}`), so the sum
telescopes. The local identity splits into `n ≤ 2` (explicit) and `n = m+3`, where all four colour shifts and
`R_{m+3}` share two core products and the rest is one Laurent-polynomial identity.

## What this does not settle

A linear recursion fixes its formal solutions only up to a factor `c(ħ)` independent of the colour, so it cannot
pin the Ohtsuki coefficients `κ_i` (they are that normalisation at `u = 0`). Taken route (standing rule, card
closed Dec 4): pin `κ_i` by formal Gaussian integration at the 5₂ saddle. `OhtsukiAsymptotic` is unchanged by
this PR.
