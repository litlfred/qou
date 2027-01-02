import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ordered-field-strict-dual-slack-uniqueness",
  title: "Unique primal optimality under zero duality gap and strict dual slack over an ordered field",
  lean: {
    ref: "qou:QOU.MathlibInfra.unique_primal_of_strict_dual_slack",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:ordered-field-strict-dual-slack-uniqueness"],
  cites: ["farkas1902", "kantorovich1939", "dvorak-kolmogorov2024"],
  tags: ["lp-dual", "dual-slack", "strict-complementarity", "formal-certificate"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Mathematical uniqueness theorem extracted from Annex F (`alg:rationalized-dual-slack-certificate`) with its complete proof (`prf:ordered-field-strict-dual-slack-uniqueness`); `theorem` kind is justified by the explicit proof and Lean declaration `QOU.MathlibInfra.unique_primal_of_strict_dual_slack` (`validation: \"not_checked\"` preserved from source). The Annex F block remains an `algorithm` specifying the solver-external certification procedure and cites this theorem without duplicating `lean.ref`.",
    },
  ],
});
