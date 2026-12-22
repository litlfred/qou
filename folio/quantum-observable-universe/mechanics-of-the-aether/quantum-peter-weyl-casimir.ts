import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:quantum-peter-weyl-casimir",
  title: "The $SU_q(2)$ matrix coefficients are $\\Delta_q$-eigenfunctions with the $q$-Casimir eigenvalue",
  tracking: ["qou-gq26"],
  uses: ["prop:quantum-peter-weyl", "conj:q-spectral-sobolev"],
  cites: ["klimyk-schmudgen1997"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Split from part (c) of the former conj:quantum-peter-weyl when parts (a) and (b) became the cited prop:quantum-peter-weyl (owner card \"All six as proposed\", 2026-12-15; issue #14952). Statement unchanged; it waits on one definition of Δ_q. Tracked by qou-gq26." },
  ],
  tags: ["peter-weyl", "casimir", "spectral-theory", "quantum-group"],
});
