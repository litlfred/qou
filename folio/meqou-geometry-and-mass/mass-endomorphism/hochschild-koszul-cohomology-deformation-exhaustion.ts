import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hochschild-koszul-cohomology-deformation-exhaustion",
  title:
    "Quantum-plane Koszul--Hochschild coboundary coefficients: $d^1 \\circ d^0 = 0$, zero loci for $q > 1$ versus roots of unity, and identities for $(1 + t)^{2k}$",
  lean: {
    ref: "qou:QOU.Algebra.QOUHochschildKoszulCohomologyDeformationExhaustionBridge.hochschild_koszul_cohomology_deformation_exhaustion_package",
    validation: "leanok",
  },
  uses: [
    "prop:gb-spectral-sequence",
    "thm:anick-koszul-homological-and-cubic-braid-unification",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "gerstenhaber1963",
    "gerstenhaber1964",
    "manin1988",
    "weibel1994",
    "kassel1995",
    "loday-1998",
    "polishchuk-positselski2005",
  ],
  proofs: ["prf:hochschild-koszul-cohomology-deformation-exhaustion"],
  tags: [
    "hochschild-cohomology",
    "koszul-duality",
    "quantum-plane",
    "kunneth",
    "gerstenhaber",
    "deformation-theory",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strict linearly ordered commutative ring `R` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/Algebra/QOUHochschildKoszulCohomologyDeformationExhaustionBridge.lean` (`hochschild_koszul_cohomology_deformation_exhaustion_package`). Kept strictly particle-free in Volume IB (`mass-endomorphism`); the 85-dps numerical rigidity audit and multi-sector deformation comparison live in Volume IV (`rem:hochschild-koszul-cohomology-deformation-exhaustion-comparison`).",
    },
  ],
});
