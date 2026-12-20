# pV = N T for bound knots: formalised first (2026-12-12)

Scope (a), Conditional only, nothing wired, no measured input. Lean: `QOU/FluidDynamics/BoundKnotGasLaw.lean` (lean-direct exit 0, axioms propext/choice/Quot.sound, no sorry, generic CommRing).

## Literature first
- Virial equation of state and Mayer cluster expansion (e.g. McQuarrie, Statistical Mechanics, ch. 12-13; Mayer 1937): P V = N k T (1 + B2 N/V + ...), B2 from pair Boltzmann factors. Van der Waals as the mean-field bound form. Not in the repo, cited by locator.
- Corpus: `quantum-ideal-gas-law(-proof).md` (free knots, P_q V_q = N T_q, T_q = ħ_q), `quantum-pressure-remark.md` (boundary term not constructed), Ursell/Mayer audit `2026-09-12-ursell-partition-function-for-b3.md` (b3 = -phi^T_3, lattice gas with interface-letter weights mu_e), Gibbs vertex weights q^-cost.

## Statement (proved)
Z(V) = V^N * W(V), W the bond (Gibbs) factor. Pressure defined by P Z = T V Z' (no log, no division). Then
V Z' = N Z + V^N (V W')   i.e.   P V = N T + T Delta,  Delta = V W'/W.
Free knots: W constant, Delta = 0 (corpus law). `bound_law`, `free_gas`.

## Conjecture (class, no instance)
`BoundStateZeroPressure`: a bound state at zero external pressure has V W' = -N W at its equilibrium volume, so the binding term cancels the ideal term exactly. That volume is the bond length of `BondLengthIsPressure` (BondLengthFromPressure.lean). Open: W(V) from the corpus Gibbs weights is not constructed (this is the same missing volume-dependent boundary term as in quantum-pressure-remark.md); the virial B2 would be the first Mayer coefficient of that W.

## Pieces needed
Frobenius-pairing pressure (boundary term), fibre knot-capacity volume V_q, Gibbs weights q^-cost for W, T_q = ħ_q. None of the bond factors is derived here.
