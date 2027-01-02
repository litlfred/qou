import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-six-j-q-racah",
  title: "Quantum $6j$ symbols are $q$-Racah polynomials",
  proofs: ["prf:quantum-six-j-q-racah"],
  lean: {
    ref: "qou:MathlibExt.QuantumSixJ.quantum_sixJ_qRacah",
    validation: "leanok",
  },
  uses: ["prop:quantum-six-j-identities", "meqou-foundations:tbl:braid-operation-dispersion-table-data"],
  cites: ["kirillov-reshetikhin1989", "koekoek-lesky-swarttouw2010", "taylor-woodward2005"],
  tags: ["6j-symbols", "askey-scheme", "three-term-recurrence", "recoupling"],
});
