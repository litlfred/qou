import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:categorical-reeb-exists",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration categorical_reeb_exists proves existence of a Reeb structure on the given forms by the zero witness; uniqueness, and the constraint that ξ is the torus generator, are not formalised." },
  ],
  title: "Existence of the categorical Reeb derivation",
  lean: { ref: "qou:QOU.categorical_reeb_exists",
    validation: "not_checked",
  },
  uses: ["def:categorical-reeb"],
  proofs: ["prf:categorical-reeb-exists"],
  tags: ["existence", "reeb", "derivation"],
});
