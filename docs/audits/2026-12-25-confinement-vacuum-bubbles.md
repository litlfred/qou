# Confinement (S6): vacuum bubbles at the leading order

Date: 2026-12-25. Lean: `QOU/StandardModel/ColourVacuumBubbleOrder.lean`. It is sorry-free and uses only standard axioms.

On a finite lattice, ⟨W⟩ = Z_W / Z in K⟦s⟧ over any commutative ring. Z has constant term 1 (the empty surface), so it is invertible with no cluster expansion (`invOfUnit`). Let m be the order of Z_W (the minimal-surface order) and b ≥ 1 the order of Z − 1 (the cheapest closed surface).

* `coeff_div_eq_low`: below order m + b, every coefficient of ⟨W⟩ equals that of Z_W.
* `order_div`: ⟨W⟩ has order m with the minimal-surface leading coefficient. So there is **no bubble correction at the leading order**.

This settles input 3a of `2026-12-25-confinement-inputs-after-19416.md` at leading order (the finite fibres hold on a finite lattice).

**What still needs the cited cluster expansion** (Osterwalder–Seiler, Ann. Phys. 110 (1978) 440; Drouffe–Zuber, Phys. Rep. 102 (1983) §3):
1. **Uniformity in the volume.** From order m + b on, Z_W / Z contains bubbles touching the spanning surface. The statement that the disconnected ones cancel to all orders, leaving lattice-size-independent coefficients, is the polymer expansion.
2. **A nonzero radius of convergence**, uniform in the volume. Everything here is a statement about formal power series.

**Not proved here:** the value of b. On the cubic lattice the cheapest closed surface is expected to be the boundary of a unit cube (6 plaquettes, so b = 48 in twist units). The proof needs a closed-surface analogue of `CubicalMinimalSurface`.
