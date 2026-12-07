import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:motivic-perpetual-obstruction-euler",
  title:
    "Motivic perpetual obstruction, Euler form: $\\chi^{\\mathrm{mot}}_A$ is non-trivial at every finite place $p \\nmid \\chi(A)$",
  tags: ["motivic-galois", "perpetuity", "yekutieli", "kummer-tower", "frobenius"],
  uses: [
    "def:motivic-galois-character",
    "rem:kummer-tower",
    "thm:motivic-perpetual-obstruction",
    "thm:qu-to-qou",
  ],
  cites: ["yekutieli2010"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "The statement of thm:motivic-perpetual-obstruction before 2026-12-07, kept here in its original wording with its sketch relabelled as a heuristic (owner: \"Fix all as proposed\", 2026-12-07). " +
        "Not proved: the Lean (`motivic_perpetual_obstruction_frobenius`) takes the trace-growth bound as a hypothesis and does not relate the Frobenius trace to $\\chi(A)$, so neither the exceptional set $\\{p \\mid \\chi(A)\\}$ nor the Galois-cohomology clause is derived.",
    },
  ],
});
