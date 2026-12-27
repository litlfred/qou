import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-characteristic-classes-unique",
  title: "Uniqueness of quantum characteristic classes",
  lean: { ref: "qou:MathlibExt.CentralExtensionClass.obstruction_class_unique",
    validation: "not_checked",
  },
  uses: ["prop:quantum-characteristic-classes-exists"],
  proofs: ["prf:quantum-characteristic-classes-unique"],
  tags: ["uniqueness", "characteristic-classes", "cohomology"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Bean qou-dsce: lean.ref is now `obstruction_class_unique`, for central extensions of presheaves of groups on any category: independence of the lifts, of the refinement map, and of the cover and the representative cocycle. The caveat of 2026-11-29 no longer applies." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QuantumCharClasses.unique proves extensionality: two QuantumCharacteristicClass terms with equal level, obstruction space, group structure and obstruction value are equal; that cocycles from different local lifts are cohomologous, so that $\\kappa_n \\in H^2(\\mathcal{S}, \\mathcal{B})$ is well defined, is not formalised." },
  ],
});
