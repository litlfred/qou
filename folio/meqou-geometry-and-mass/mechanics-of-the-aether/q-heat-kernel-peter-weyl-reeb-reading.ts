import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-heat-kernel-peter-weyl-reeb-reading",
  interprets: "prop:q-heat-kernel-peter-weyl",
  title: "The Reeb reading of the content-Casimir eigenvalue",
  uses: ["prop:q-heat-kernel-peter-weyl", "meqou-foundations:def:q-step", "meqou-foundations:rem:q-laplacian-expansion"],
  cites: ["drinfeld1990", "kohno1987"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): None of this is formalised. | (proved in Lean, `fullTwistB_succ_eq_mul_jmRawB`)" },
    { kind: "status", date: "2026-12-11", body: "Split from prop:q-heat-kernel-peter-weyl by the result-completeness drain (standing rule 2026-12-11, item 3): the identification of full twists with Reeb holonomy (assumed pending a proof in the old proof's scope note), the q -> 1 limit, the finite-step reading, the weight-1 argument for the Reeb part of Delta_q and the spatial eigenvalue were stated with the proposition but are not formalised." },
  ],
  tags: ["q-heat-equation", "reeb-flow", "jucys-murphy", "interpretation"],
});
