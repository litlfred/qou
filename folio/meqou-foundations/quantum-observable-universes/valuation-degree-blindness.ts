import { remark } from "../../schema/builders";

export default remark({
  label: "rem:valuation-degree-blindness",
  title: "Bottom-degree valuations and total dimensions do not determine graded Euler characteristics",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.jetorder_valuation_cannot_force_single_degree",
    validation: "leanok",
  },
  uses: ["prop:fake-degree-euler-parity"],
  cites: ["macdonald1995"],
  tags: ["a-function", "fake-degree", "limitative"],
});
