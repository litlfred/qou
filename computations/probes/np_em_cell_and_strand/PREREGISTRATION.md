# Pre-registration: nucleon cell size and strand self-energy in the n − p EM term

**Date:** 2026-12-03 · **Issue:** #11082 · **Beans:** `qou-tcl1`, `qou-tcl3`
**Builds on:** #10962 (H-cell, `SharedCellCoulomb`), #11052 (total density, factor 3/2),
#10974 (self-energy needs a strand size), #11056 (the unit is α·m_π; only lengths are open).

Committed before the probe. Disclosure: rough mental arithmetic for N1 and S2 was done while
choosing the candidates (N1·T ≈ −0.61 MeV, S2 at c = q₀² ≈ −0.65 MeV). The candidates below were
fixed by geometry before that, and none is dropped or added on account of it.

## Candidates

**Nucleon cell (radius `R_N` of the nucleon's charge, same 0s shape factor as now).**
* **N0 (H-cell, as on main).** `R_N = R_cell = c·λ̄_π`, the volume per nucleon.
* **N1 (FCC contact ball).** On the corpus FCC lattice (bond `d`, volume per site `d³/√2`,
  `FccContinuumPressureRadius`) the nucleon is the ball of radius `d/2` touching its 12
  neighbours. Then `R_N = η^{1/3}·R_cell`, `η = π/(3√2)` (FCC packing fraction). Model
  hypothesis: "a nucleon is the contact ball of its lattice site". The nucleus Coulomb term is
  unchanged (it uses the volume law).

**Strand charge.**
* **S0 (P)** point strands, own-cloud energy booked to the strand: self:pair integral ratio ρ = 0.
* **S1 (T)** strand cloud = nucleon cloud (H-cell Hartree): ρ = 1.
* **S2 (contact balls inside the nucleon).** Three equal uniform balls touching each other and
  the nucleon sphere: strand radius `r_s = (2√3 − 3)·R_N`, centres `2r_s` apart. Non-overlapping
  uniform balls interact as points, so `I_pair = 1/(2r_s)`, `I_self = 6/(5r_s)`, ρ = 12/5,
  independent of size. Same hypothesis as N1 one level down.

## Predictions (P1–P6)

* **P1** Geometry, exact: `(d/2)³·(4π/3) / (d³/√2) = π/(3√2)`; `(2√3 − 3)(1 + 2/√3) = 1`.
* **P2** N1 multiplies every c-free n − p EM ratio by `η^{-1/3} = 1.1053…` (to 1e-40).
* **P3** S2 charge factor (n − p, unordered pairs + ½ self): pairs −1/3·I_pair, self −1/3·½·I_self;
  `E = −(11/30)·αħc/r_s`.
* **P4** All six cells of the grid are c-free when expressed as a ratio to ³He − ³H.
* **P5** Comparison only: the N1 rows are more negative than the N0 rows; at least one cell of
  the grid lands in the literature band −0.58 … −1.30 MeV.
* **P6** Comparison only: every grid cell makes the total m_n − m_p with the strong cell
  `2E₀ ln q₀` = 0.8735 MeV *smaller* than #11052's 0.323 MeV or equal to it, so none closes the
  n − p break; the strong energy unit stays the bottleneck.

## What would count as derived

Nothing in this grid is derived: N1 and S2 rest on a contact (touching-ball) hypothesis that the
corpus does not force. A scope (b) statement is made only where an invariant (sign, ordering)
decides it. The choice between cells must not be made by which lands closer to data.
