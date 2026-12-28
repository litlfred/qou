import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-exterior-algebra-free",
  title: "The quantum exterior algebra of $R^n \\otimes R^m$ is free of rank $2^{nm}$",
  lean: { ref: "qou:MathlibExt.QuantumExterior.finrank_qExt",
    validation: "not_checked",
  },
  uses: ["prop:quantum-skew-howe-duality"],
  cites: ["cautis-kamnitzer-morrison2014"],
  proofs: ["prf:quantum-exterior-algebra-free"],
  tags: ["quantum-exterior-algebra", "howe-duality", "flatness", "quantum-group", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/QuantumExterior/Flat.lean (on QuantumExterior/Relations.lean), no sorry and no axiom. The rank 2^{nm} is MathlibExt.QuantumExterior.finrank_qExt (R nontrivial); freeness and finiteness for every R are the instances in Flat.lean, from free_step and free_col. The column step is mulEquiv (Relations.lean), the transpose is transpose, the one-generator case oneEquiv. The q = 1 sentence is the def toExterior in QuantumExterior/Specialization.lean (an algebra isomorphism), which Flat.lean does not import." },
  ],
});
