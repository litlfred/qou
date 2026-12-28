import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-six-j-tetrahedral-symmetry",
  title: "Tetrahedral symmetry of the Racah sum and the face factorials",
  lean: { ref: "qou:MathlibExt.QuantumSixJ.tetra_pull",
    validation: "not_checked",
  },
  uses: ["prop:quantum-six-j-identities", "rem:tetrahedral-net-symmetry"],
  cites: ["kirillov-reshetikhin1989", "kauffman-lins1994"],
  proofs: ["prf:quantum-six-j-tetrahedral-symmetry"],
  tags: ["6j-symbols", "tetrahedral-net", "racah-sum", "symmetry", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/QuantumSixJ/TetrahedronSymmetry.lean (with QuantumSixJ/ZeroColour.lean), no sorry and no axiom. The three invariances are the three conjuncts of MathlibExt.QuantumSixJ.tetra_pull: tetraNum and tetraDen through prod_faces_pull, tetraSum through tetraSum_pull and racahSum_comp_perm (Racah.lean). The one-zero-edge sentence is singleTerm_zero_edge and singleTerm_of_zero, over Labels n; the ring-level identity behind it is MathlibExt.QuantumSixJ.racahSum_zero_edge (ZeroColour.lean; the triage's ZeroColour.racahSum_zero_edge is not a namespace). The triNum name collision flagged in the shard-7 triage is gone on this tree: triNum is declared only in TetrahedronSymmetry.lean. The block states invariance of three scalars under relabelling of vertices; nothing about the 6j symbols as operators, and no commutation, is claimed." },
  ],
});
