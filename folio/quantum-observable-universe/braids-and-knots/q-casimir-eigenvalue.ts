import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:q-casimir-exists",
  label: "rem:q-casimir-eigenvalue",
  title: "The eigenvalue of the $q$-Casimir on $V_j$",
  uses: ["prop:q-casimir-exists", "prop:q-casimir-unique", "prop:q-casimir-centre"],
  cites: ["kassel1995"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Now proved in Lean. Over any commutative ring in which $q$ and $q - q^{-1}$ are units, $C_q$ acts on a highest-weight module of highest weight $2j$ as $[j]_q [j+1]_q$: `QWt.casimir_highest_even`, `MathlibExt/QuantumCasimirEigenvalue.lean`. Over $\\mathbb{Q}(q)$ the modules $V_j$ exist and satisfy the relations used for `QCasimir`: `exists_QCasimir_eigenvalue`, `braids-and-knots/q-casimir.lean`.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement of prop:q-casimir-exists (owner standing rule 2026-12-11, rule 3: unproved trailing claims become a remark): the eigenvalue [j]_q[j+1]_q on V_j and the general-ground-ring reading, which the Lean does not formalise. Bean qou-n2un.",
    },
  ],
  tags: ["casimir", "quantum-group"],
});
