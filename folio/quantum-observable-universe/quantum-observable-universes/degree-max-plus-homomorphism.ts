import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:degree-max-plus-homomorphism",
  title: "The degree is a max-plus homomorphism on positive leading coefficients",
  lean: {
    ref: "qou:QOU.LeastAction.DegreeMaxPlus.degree_max_plus_homomorphism_cone",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:degree-max-plus-homomorphism"],
  tags: ["least-action", "tropical", "dequantisation", "degree", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-tnpg. lean.ref now names one theorem that states every item; no sorry, standard axioms only." },
  ],
});
