import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-coordinate-rings-noetherian",
  title: "Quantum affine spaces, quantum matrices and $\\mathcal{O}_q(\\mathrm{SL}_n)$ are Noetherian over a Noetherian ring",
  lean: { ref: "qou:QuantumMatrix.isNoetherianRing",
    validation: "not_checked",
  },
  cites: ["artin-schelter-tate1991", "klimyk-schmudgen1997"],
  proofs: ["prf:quantum-coordinate-rings-noetherian"],
  tags: ["quantum-group", "noetherian", "g-algebra", "quantum-matrices", "quantum-affine-space"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for two MathlibExt Lean modules with no block (bean qou-9ckr, epic qou-qm2d; merges the mathlibext shard 6 W6 and shard 7 W7 proposals). Modules: lean/MathlibExt/QuantumMatrixNoetherian.lean and lean/MathlibExt/QuantumSpaceNoetherian.lean, no sorry and no axiom. Part 1 is GAlgebra.isNoetherianRing_of_qcomm (left) and GAlgebra.isNoetherianRing_op_of_qcomm (right), with the quantum affine space as QuantumSpace.isNoetherianRing and QuantumSpace.isNoetherianRing_op. Part 2 is QuantumMatrix.isNoetherianRing (the lean.ref) and QuantumMatrix.isNoetherianRing_op for O_q(M_n), QuantumSL.isNoetherianRing and QuantumSL.isNoetherianRing_op for O_q(SL_n). Both rest on GAlgebra.isNoetherianRing (lean/MathlibExt/GAlgebraNoetherian.lean), the route of prop:uq-sl2-noetherian." },
  ],
});
