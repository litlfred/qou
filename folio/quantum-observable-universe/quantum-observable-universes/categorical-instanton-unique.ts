import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-instanton-unique",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalInstanton.unique_up_to_gauge proves only that two instantons with equal connection, curvature and Hodge involution are equal; gauge equivalence of instantons of equal charge and the parametrisation of M_k^inst by H⁴ are not formalised." },
  ],
  title: "Uniqueness of categorical instantons (moduli)",
  lean: { ref: "qou:QOU.CategoricalInstanton.unique_up_to_gauge",
    validation: "not_checked",
  },
  uses: ["prop:categorical-instanton-exists"],
  proofs: ["prf:categorical-instanton-unique"],
  tags: ["uniqueness", "instanton", "moduli"],
});
