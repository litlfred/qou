import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-six-j-identities",
  title: "Pentagon and orthogonality of the quantum $6j$ symbols",
  proofs: ["prf:quantum-six-j-identities"],
  lean: {
    ref: "qou:MathlibExt.QuantumSixJ.quantum_sixJ_identities",
    validation: "leanok",
  },
  uses: ["rem:pentagon-pachner-moebius", "rem:tetrahedral-net-symmetry"],
  cites: ["kirillov-reshetikhin1989", "kauffman-lins1994"],
  tags: ["6j-symbols", "pentagon", "recoupling", "tetrahedral-net"],
});
