import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-peter-weyl",
  proofs: ["prf:quantum-peter-weyl-sketch"],
  renamedFrom: ["thm:quantum-peter-weyl", "conj:quantum-peter-weyl"],
  provedIn: { cite: "woronowicz1987", locator: "Thm. 5.7" },
  tracking: ["qou-gq26"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Now a cited result (owner card \"All six as proposed\", 2026-12-15; issue #14952): parts (a) twisted orthogonality and (b) completeness are Woronowicz 1987, Thm 5.7 (the generalised Peter–Weyl orthogonality relations, cited by this locator in later literature; the orthogonality weight is now indexed by the row index m, as unitarity requires — the earlier text had the column index) with the coefficient algebra dense by construction; Klimyk–Schmüdgen 1997 Ch. 11 for SU_q(2). Part (c) moved unchanged to conj:quantum-peter-weyl-casimir, which needs a definition of Δ_q. Lean formalisation of the cited result tracked by bean qou-gq26." },
    { kind: "note", date: "2026-12-08", body: "Open; tracked by bean qou-gq26 (prove or refute)." },
    { kind: "caveat", date: "2026-12-08", body: "No Lean declaration states this conjecture. `QOU.FluidDynamics.quantum_peter_weyl` returns dim V_n = n + 1 from fields of `QuantumPeterWeylContext`, so it is not referenced here; the twisted orthogonality (a), completeness (b) and Δ_q-eigendecomposition (c) are not formalised." },
  ],
  title:
    "Quantum Peter--Weyl theorem for $\\mathrm{SU}_q(2)$: twisted orthogonality and completeness",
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
