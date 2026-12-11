import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:pion-half-figure-eight",
  label: "rem:pion-half-figure-eight-phases",
  title: "Eigenvalue phases of $\\rho(\\beta_6) = \\rho(\\sigma_1\\sigma_2^{-1})$ for real $q$, and the meson word",
  uses: ["prop:pion-half-figure-eight"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement and proof of prop:pion-half-figure-eight (owner standing rule 2026-12-11, rule 3): the real-q phase analysis (complex roots for h^2 < 1, phase pi for h^2 >= 1) and the note that beta_6 is not the meson word are not proved in Lean. The phase analysis is the quadratic formula applied to the proved characteristic polynomial; the meson remark only uses the eigenvalues q, -q^{-1} of sigma_1.",
    },
  ],
  tags: ["figure-eight", "eigenvalue-phase", "meson"],
});
