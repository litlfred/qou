import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ordered-field-strict-dual-slack-uniqueness",
  title: "Unique primal optimality under zero duality gap and strict dual slack over an ordered field",
  lean: {
    ref: "qou:QOU.MathlibInfra.unique_primal_of_strict_dual_slack",
    validation: "not_checked",
  },
  uses: [],
  cites: ["farkas1902", "kantorovich1939", "dvorak-kolmogorov2024"],
  tags: ["lp-dual", "dual-slack", "strict-complementarity", "formal-certificate"],
});
