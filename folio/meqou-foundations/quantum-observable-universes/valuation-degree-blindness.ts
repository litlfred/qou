import { remark } from "../../schema/builders";

export default remark({
  label: "rem:valuation-degree-blindness",
  renamedFrom: ["rem:a-function-degree-blindness"],
  title: "The a-function gives the degree of $V_\\lambda$ but does not force its concentration",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.jetorder_valuation_cannot_force_single_degree",
    validation: "leanok",
  },
  uses: ["prop:fake-degree-euler-parity"],
  cites: ["macdonald1995"],
  tags: ["a-function", "fake-degree", "springer-correspondence", "limitative"],
});
