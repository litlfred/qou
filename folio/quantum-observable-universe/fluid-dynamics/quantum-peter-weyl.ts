import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:quantum-peter-weyl",
  renamedFrom: ["thm:quantum-peter-weyl"],
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "Open; tracked by bean qou-gq26 (prove or refute)." },
    { kind: "caveat", date: "2026-12-08", body: "No Lean declaration states this conjecture. `QOU.FluidDynamics.quantum_peter_weyl` returns dim V_n = n + 1 from fields of `QuantumPeterWeylContext`, so it is not referenced here; the twisted orthogonality (a), completeness (b) and Δ_q-eigendecomposition (c) are not formalised." },
  ],
  title:
    "Quantum Peter--Weyl theorem: completeness of the $\\mathrm{SU}_q(2)$ eigenbasis",
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
  uses: [
    "prop:pawlowski-leitner-inner-product",
    "conj:q-spectral-sobolev",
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
