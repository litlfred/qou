import { proposition } from "../../schema/builders";

/**
 * g_s = 2 and g_l = 1 as the two coefficients of the square of a Clifford Dirac operator
 * with a curved connection. Owner card 2026-12-15 (step C), bean qou-ktne.
 */
export default proposition({
  label: "prop:dirac-square-spin-factor",
  title: "One Dirac square couples the field to spin with factor two and to orbital motion with factor one",
  lean: {
    ref: "qou:QOU.Observations.PauliSpinFactor.g_factor_statement",
    validation: "not_checked",
  },
  uses: ["meqou-standard-model:prop:curved-hodge-dirac-square", "prop:zeeman-lande-spin-half"],
  cites: ["dirac1928", "lichnerowicz1963"],
  tags: ["dirac", "g-factor", "spin", "curvature", "zeeman", "classical-recovery"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Lean `QOU.Observations.PauliSpinFactor` (sorry-free): `cov_curvature`, `L_algebra`, `spin_algebra`, `pauli_square`, `orbital_cross`, `kinetic_expansion`, bundled in `g_factor_statement`; it uses `QOU.Observations.TwistedCellDirac.dirac_sq_clifford`. Holds in any algebra over a commutative ring in which 2 is a unit: no complex numbers, no inner product, no value. Restated after the 2026-12-15 independent review, which found that the earlier form put the 2 in through the definition of the spin generators and never tied the spin and orbital terms to one operator." },
    { kind: "status", date: "2026-12-15", body: "The physical reading (c = -i hbar, the charge, and the factor 1/(2m)) is not part of the statement; it is the step that turns the two coefficients into g_l = 1 and g_s = 2." },
  ],
});
