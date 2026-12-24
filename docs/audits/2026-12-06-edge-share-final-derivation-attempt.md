# Edge-share exponent: final derivation attempt (negative, scope a, nothing wired)

Preregistered first with a fixed stop rule: `computations/probes/edge_share_final_attempt/PREREGISTRATION.md`. Probe and witness in the same directory (sympy exact, mpf 40 dps; no AME input, identities only). Issue 12492. Follows PR 12425 (Lean class `OneCellEdgeShareRule`, Conditional row already wired).

## Literature first
The 15 uploads (Sondow, Guillera, Hasse, Artin, Perez-Marco, Marichal-Zenaidi, Waldschmidt, De Micheli-Viano, Beauduin, David, Sorce) concern Gamma/zeta values, products, modular flow; none states a cell-count share rule. Marichal-Zenaidi (Bohr-Mollerup for higher-order convexity) is the only one with a possible hook (C3). Twelve earlier corpus audits on this exponent were re-read (Markov property, cycle rank, state sum, closing handle, cell principle, Y-Delta, impedance, one-cell rule).

## Results
**C1, parity of the framing residue (exact).** The closing-handle audit left a residue: the production weight is the disc value times q^2. Sympy: z_D / tau(e) = q^2 exactly, equivalently z_D [2] = q^2. A 3-crossing triangle boundary has odd writhe, and the owner's unsigned-holonomy ruling gives q per crossing, i.e. an odd power (q^3 or q), never q^2: z_D/(tau(e) q^3) = 1/q and z_D/(tau(e) q) = q. So a kink-count framing does not supply the residue. The residue is z_D [2], which is the Markov stabilisation value again (one fresh crossing gives z_D, PR 12264): the assumption restated, not derived.

**C2, classical-limit exponent.** Writing the bulk share as z_D^x with z_D^x = 1/2 gives x(q) = ln 2 / ln(1/z_D(q)), x(1) = 1, x(q0) = 1.414877. That is sqrt 2 to 4.7e-4. It is a definition of x, q-dependent, so cannot equal sqrt 2 identically; one of 321 simple constants (a/b with b <= 12, sqrt n for n <= 10) falls in the window, which is not unlikely by chance. Treated as numerology (selection against the target), not used.

**C3, Bohr-Mollerup.** A log-convex interpolation in the cell count exists for the step z_D -> 1/2 -> 1/2 (log differences -0.20, 0, 0), but its uniqueness comes from the data being interpolated. It restates the inputs and derives no jump.

## Verdict and stop rule
Stop rule triggered: no derivation of the jump or the exponent from corpus identities. Scope (a): this excludes kink-count framing and uniform classical-limit interpolation, not the 2-handle idea in general. The Conditional row `binding_one_cell_edge_share` with its compiled Lean class stays as the only wiring (mean 2.91 %, weighted 2.14 %). Parked as open gap; the sharpest remaining statement: what object supplies the factor z_D [2] (= q^2) for a triangle that closes a cycle, and why the bulk switch is at two cells.
