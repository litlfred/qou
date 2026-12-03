# Triple-collision residues by the eigenvalue route (P2 condition (c), n ≥ 4)

**Date:** 2026-12-03 · **Owner choice:** option A on the route card (see `docs/coordination/owner-rulings.md`).
**Lean:** [`QOU/MassTheory/TripleCollisionResidueConstant.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/TripleCollisionResidueConstant.lean), sorry-free, axioms `propext, Classical.choice, Quot.sound`.

## What was open

P2 of Bridge A (audit `2026-11-15-bridge-a2-lagrangian-kz.md`) needs condition (c): the residue of
the `n`-body connection along `z_i = z_j` has no pole when a third point arrives. For `n ≥ 4` in the
matrix case this was open. `BridgeAP2Regular` replaced it by a modelling input (log poles over the
whole collision compactification) plus a citation that is not in Lean (Deligne, Hodge II; Arnold).

## What is proved

| Statement | Lean |
|---|---|
| If `dR = [R, η]` then `d tr(R^m) = 0` for every `m` | `der_trace_pow_eq_zero` |
| For `R = α + βP`, `P² = 1`, `dim² ≠ (tr P)²`: constant `tr R`, `tr R²` give `dα = dβ = 0` (characteristic zero) | `der_coeffs_zero` |
| A `𝔤𝔩_N`-equivariant pair residue on `V ⊗ V` that is transported along the diagonal is `α + βP` with `α, β` killed by `d` | `pairResidue_der_zero_of_transport` |
| Pair-local residue `R = X ⊗ 1`, transported along every direction of the diagonal, no new constants: `R = (a + bP) ⊗ 1` with `a, b` constants | `pairResidue_const_of_pairLocal` |

The last theorem is condition (c) in a stronger form: the residue is constant along the diagonal,
so it cannot have a pole at a triple collision.

## What is assumed

1. **Transport equation** `∂_y R = [R, η|_H]`. It is the `dy ∧ dx / x` part of flatness near a
   generic point of the diagonal. Written in the file docstring; not formalised (the polar-part
   bookkeeping on `Conf_n`). Standard (Deligne 1970, Ch. II §3).
2. **Pair-locality** (`PairLocalResidue`, a class with no instance). The residue acts only on the
   two colliding factors and commutes with the diagonal `𝔤𝔩_N`. The derivation of P3
   (`LagrangianKZ.schurWeyl_two`) already uses this; it is now one named input instead of being
   implicit.
3. **No new constants** on the diagonal (true for rational functions on a connected diagonal).

## What is still missing

* Without pair-locality the eigenvalues are still constant, but a residue could move inside a
  conjugacy class. That general matrix case stays open.
* Reeb invariance (b) is still needed to exclude a polynomial part of the form (item 2 of the
  open list: pole order of the twist logarithm `B`).
* No empirical input enters. Nothing scored moves: the downstream conjugacy to Jimbo and the trace
  were already proved.

## Novelty (judgement)

Both ingredients are standard (residue transport; Schur–Weyl). Their combination as a replacement
for the compactification input is new to the corpus; no prior statement of it was found by grep of
`folio/`, `docs/`, `computations/` (the beans mount was not available in this session).

## Item 2: the polynomial part, without Reeb invariance

With constant residues, partial fractions leave `Σ M_ij dlog(z_i − z_j) + θ` with `θ` a polynomial
1-form. P2 removed `θ` with Reeb invariance (b), whose justification ran through a twist logarithm
`B` with uncontrolled pole order. [`LogPoleAtInfinityPolynomialForm.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/LogPoleAtInfinityPolynomialForm.lean)
removes `θ` instead with a log pole at infinity (part of "regular singular", already in the
modelling input of `BridgeAP2Regular` §2):

| Statement | Lean |
|---|---|
| `p(1/w) = w·r(w)` for `w ≠ 0` (log pole of `p(s) ds` at `s = ∞`) forces `p = 0` | `eq_zero_of_logPole_at_infinity` |
| A polynomial 1-form with that log pole along every line is zero | `form_eq_zero_of_logPole_on_lines` |

Sorry-free; axioms `propext, Classical.choice, Quot.sound`. Regularity at infinity is assumed, not
proved. B and its pole order are no longer needed for P2.
