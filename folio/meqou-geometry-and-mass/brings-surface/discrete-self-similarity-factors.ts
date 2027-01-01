import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:discrete-self-similarity-factors",
  title: "The scaling factors of a discretely self-similar field",
  lean: { ref: "qou:QOU.FluidDynamics.discrete_self_similarity_factors" },
  proofs: ["prf:discrete-self-similarity-factors"],
  uses: ["def:leray-profile"],
  cites: ["necas-ruzicka-sverak1996"],
  tags: ["self-similarity", "leray-profile", "scaling-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "lean.ref is discrete_self_similarity_factors (bean qou-tcat), one theorem for (a) and (b)." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `BackwardDSS` (`mul`, `pow`, `of_mul_eq_one`), `dss_escapes_nrs` (`selfSimilar_iff_all_periods`, `dss_not_selfSimilar_of_nonconstant`, `selfSimilar_isDSS`). The exclusion theorem is cited and not formalised here." },
  ],
});
