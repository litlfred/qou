import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:q-casimir-exists",
  label: "rem:q-casimir-eigenvalue",
  title: "The eigenvalue of the $q$-Casimir on $V_j$",
  uses: ["prop:q-casimir-exists"],
  cites: ["kassel1995"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement of prop:q-casimir-exists (owner standing rule 2026-12-11, rule 3: unproved trailing claims become a remark): the eigenvalue [j]_q[j+1]_q on V_j and the general-ground-ring reading, which the Lean does not formalise. Bean qou-n2un.",
    },
  ],
  tags: ["casimir", "quantum-group"],
});
