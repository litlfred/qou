import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-characteristic-classes-unique",
  title: "Uniqueness of quantum characteristic classes",
  lean: { ref: "qou:MathlibExt.FibredGerbe.CentralExtension.obstructionClass_wellDefined",
    validation: "not_checked",
  },
  uses: ["prop:quantum-characteristic-classes-exists"],
  proofs: ["prf:quantum-characteristic-classes-unique"],
  tags: ["uniqueness", "characteristic-classes", "cohomology"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Bean qou-dsce: lean.ref is now `obstructionClass_wellDefined` (`lean/MathlibExt/FibredGerbe/ClassUnique.lean`), for central extensions of gerbes on a site with a final object, with the gerbes as categories fibred in groupoids. It rests on `cechClass_eq` of `MathlibExt/FibredGerbe/Obstruction.lean` (Yekutieli 2010, Lemma 4.12). The caveat of 2026-11-29 no longer applies." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QuantumCharClasses.unique proves extensionality: two QuantumCharacteristicClass terms with equal level, obstruction space, group structure and obstruction value are equal; that cocycles from different local lifts are cohomologous, so that $\\kappa_n \\in H^2(\\mathcal{S}, \\mathcal{B})$ is well defined, is not formalised." },
  ],
});
