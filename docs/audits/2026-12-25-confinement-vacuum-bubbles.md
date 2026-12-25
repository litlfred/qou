# Confinement (S6): vacuum bubbles at the leading order

Date: 2026-12-25. Lean: `QOU/StandardModel/ColourVacuumBubbleOrder.lean`. It is sorry-free and uses only standard axioms.

On a finite lattice, ⟨W⟩ = Z_W / Z in K⟦s⟧ over any commutative ring. Z has constant term 1 (the empty surface), so it is invertible with no cluster expansion (`invOfUnit`). Let m be the order of Z_W (the minimal-surface order) and b ≥ 1 the order of Z − 1 (the cheapest closed surface).

* `coeff_div_eq_low`: below order m + b, every coefficient of ⟨W⟩ equals that of Z_W.
* `order_div`: ⟨W⟩ has order m with the minimal-surface leading coefficient. So there is **no bubble correction at the leading order**.

This settles input 3a of `2026-12-25-confinement-inputs-after-19416.md` at leading order (the finite fibres hold on a finite lattice).

**What still needs the cited cluster expansion** (Osterwalder–Seiler, Ann. Phys. 110 (1978) 440; Drouffe–Zuber, Phys. Rep. 102 (1983) §3):
1. **Uniformity in the volume.** From order m + b on, Z_W / Z contains bubbles touching the spanning surface. The statement that the disconnected ones cancel to all orders, leaving lattice-size-independent coefficients, is the polymer expansion.
2. **A nonzero radius of convergence**, uniform in the volume. Everything here is a statement about formal power series.

**The value of b** (`CubicalClosedSurfaceSix.lean`): on ℤ³, every nonempty closed plaquette surface has at least 6 faces (`six_le_card`), so b ≥ 6·m₀ (`bubble_order_bound`): 48 in twist units, 12 in dimension-degree units. The unit cube attains it.
* "Closed" is used only as "every edge of a face lies in at least two faces". That holds for every coefficient ring, because a lone nonzero coefficient on an edge cannot cancel.
* So it covers ℤ/3 colour flux, where three sheets can meet on an edge and the even-degree argument fails. Two faces per edge is all the proof needs.
* Proof: the highest face extending in axis k forces a cap perpendicular to e_k at the top, and the lowest one forces another at the bottom. All three axes get two caps each.
* **Open:** the sharp bound on ℤ^d for d ≥ 4 (the 4D lattice), where this counting gives less.
