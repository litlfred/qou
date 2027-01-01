import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:isospin-loop-on-the-nucleon-sectors",
  title: "The isospin loop acts by [2]² and 1 on the nucleon sectors",
  lean: { ref: "qou:QOU.QBeta.WeakCurrentInsertedTrace.J_w" },
  proofs: ["prf:isospin-loop-on-the-nucleon-sectors"],
  uses: ["def:sector-labelled-mass", "def:nuclear-isospin", "prop:added-strand-keeps-the-sector-ratio", "meqou-foundations:prop:quantum-schur-weyl-duality"],
  tags: ["isospin", "nucleon", "hecke-algebra", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-v1a8, nucleon sectors cluster). Lean, sorry-free, in `WeakCurrentInsertedTrace`: `J_w` and `J_perp` (b), `trace_J_V3A`, `trace_J_V3B` (c for the word V^3 on the two sectors), `J_eq`, `w_dot_w`; `QValueNoCurrentInsertion.J_comm_Ap1` and its siblings say that J commutes with the letters. There J is defined as 1 + w w^T; that it is the loop of E and F (a), and (c) for a general braid, are on paper and were checked with explicit 8 by 8 matrices. Naming the loop is not a change of the decay functional (named choice N33)." },
  ],
});
