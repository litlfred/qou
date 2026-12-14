import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-characteristic-classes-unique",
  title: "Uniqueness of quantum characteristic classes",
  lean: { ref: "qou:QOU.QuantumCharClasses.defect_cohomologous",
    validation: "not_checked",
  },
  uses: ["prop:quantum-characteristic-classes-exists"],
  proofs: ["prf:quantum-characteristic-classes-unique"],
  tags: ["uniqueness", "characteristic-classes", "cohomology"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QuantumCharClasses.unique proves extensionality: two QuantumCharacteristicClass terms with equal level, obstruction space, group structure and obstruction value are equal; that cocycles from different local lifts are cohomologous, so that $\\kappa_n \\in H^2(\\mathcal{S}, \\mathcal{B})$ is well defined, is not formalised." },
  ],
});
