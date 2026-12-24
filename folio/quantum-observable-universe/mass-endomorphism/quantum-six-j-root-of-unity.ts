import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-six-j-root-of-unity",
  title: "Pentagon and orthogonality of the quantum $6j$ symbols at a root of unity",
  proofs: ["prf:quantum-six-j-root-of-unity"],
  lean: {
    ref: "qou:MathlibExt.QuantumSixJ.quantum_sixJ_identities_root",
    validation: "leanok",
  },
  uses: ["prop:quantum-six-j-identities"],
  cites: ["kauffman-lins1994", "kirillov-reshetikhin1989"],
  tags: ["6j-symbols", "pentagon", "root-of-unity", "recoupling"],
});
