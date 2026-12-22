import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:degree-max-plus-homomorphism",
  title: "The degree is a max-plus homomorphism on positive leading coefficients",
  lean: {
    ref: "qou:QOU.LeastAction.DegreeMaxPlus.natDegree_sum_of_pos",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:degree-max-plus-homomorphism"],
  tags: ["least-action", "tropical", "dequantisation", "degree", "provable"],
});
