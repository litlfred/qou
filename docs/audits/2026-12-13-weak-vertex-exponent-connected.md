# Weak vertex exponent 2: connected (product) reading vs fused (composed) reading (2026-12-13)

Bean `qou-7kxf` (exponent half only; the W/Z contact range is not touched). Scope (a): nothing wired,
no Derived row, no instance of `OneSidedVertexNormalised 2`. Preregistration:
`computations/probes/weak_vertex_exponent/PREREGISTRATION.md` (committed before the Lean was run).

## Answer first

The corpus carries two readings of the factor on the two-vertex charged-current `Q`: the product
reading `(1+o)⁻²` and the composed-rapidity reading `(1+d)⁻¹`, `d = o ⊕ o`, which differ by exactly
`1 + o²` (`OneSidedVertexNormalisation.lean`). The connected h-order of PR #14068 tells them apart:

* **Two vertices, connected part** (product of the two departures; connected h-order 2): any
  one-dimensional representation (Gibbs / trivial channel) is multiplicative, so a per-vertex factor
  `f` enters as `f^k` with `k` the number of factors in the connected part. That is the product
  reading, exponent 2. Lean: `char_connected_factor`.
* **One fused vertex of weight q²** (plain h-order 1): its own per-vertex factor gives
  `f·(1+o)² = 1 + o²`, the composed-rapidity reading. Lean: `fused_factor_eq_composed`.

So **exponent 2 is equivalent to reading the charged-current process as the connected part of two
vertices rather than one fused vertex.** The four-fermion (ψ⁴) product W(0,1)·W(1,2) of PR #14068 has
connected order 2 and plain order 1, so under the connected reading the exponent is 2. This matches
the standard Fermi contact amplitude, G_F/√2 = g²/(8M_W²): one coupling per vertex, two vertices.

## What is and is not established

* Proved (sorry-free, generic ring, `lean -DautoImplicit=false -s 65536` exit 0, axioms at most
  propext/choice/Quot.sound): `char_connected_factor`, `fused_factor_eq_composed`, `product_factor`
  in `QOU/Nuclear/WeakVertexExponentConnected.lean`.
* Still a hypothesis: that each weak vertex carries the factor "symmetric average over right weight"
  `1/(1+o)` at all. Granting it, the exponent is the connected vertex count; the file does not grant it.
  `TwoVertexOneSided` keeps no instance and stays Conditional.
* Not addressed: the W/Z contact range (the other half of `qou-7kxf`).

## Literature

E. Fermi, Z. Phys. 88 (1934) 161; Peskin–Schroeder, *An Introduction to QFT*, ch. 20–21 (W exchange to
Fermi contact, G_F/√2 = g²/8M_W²). From memory; not re-fetched (arxiv.org blocked, not in `library/`).
