import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:quantum-peter-weyl",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration quantum_peter_weyl proves only dim V_n = n + 1, from fields of QuantumPeterWeylContext; the orthogonality (a), completeness (b) and Δ_q-eigendecomposition (c) of the matrix coefficients D^j_{mn} are not formalised." },
  ],
  lean: { ref: "qou:QOU.FluidDynamics.quantum_peter_weyl", validation: "not_checked" },
  title:
    "Quantum Peter--Weyl theorem: completeness of the $\\mathrm{SU}_q(2)$ eigenbasis",
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
  uses: [
    "prop:pawlowski-leitner-inner-product",
    "prop:q-spectral-sobolev",
  ],
  tags: [
    "peter-weyl",
    "completeness",
    "orthonormal-basis",
    "matrix-coefficients",
    "quantum-group",
    "spectral-theory",
  ],
});
