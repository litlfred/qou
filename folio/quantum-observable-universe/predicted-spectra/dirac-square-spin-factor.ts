import { proposition } from "../../schema/builders";

/**
 * g_s = 2 and g_l = 1 as the two coefficients of the square of a Clifford Dirac operator
 * with a curved connection. Owner card 2026-12-15 (step C), bean qou-ktne.
 */
export default proposition({
  label: "prop:dirac-square-spin-factor",
  title: "Spin couples to curvature with factor two, orbital motion with factor one",
  lean: {
    ref: "qou:QOU.Observations.TwistedCellDirac.spin_orbit_factors",
    validation: "not_checked",
  },
  uses: ["prop:curved-hodge-dirac-square", "prop:zeeman-lande-spin-half"],
  cites: ["dirac1928", "lichnerowicz1963"],
  tags: ["dirac", "g-factor", "spin", "curvature", "zeeman", "classical-recovery"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Lean `QOU.Observations.TwistedCellDirac` (sorry-free): `clifford_term`, `dirac_sq_clifford`, `dirac_sq_spin`, `orbital_cross_term`, bundled in `spin_orbit_factors`. Holds in any ring: no complex numbers, no inner product, no value. The reading of F as the magnetic field and of the scale 1/(2m) is not part of the statement." },
  ],
});
