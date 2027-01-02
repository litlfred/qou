import { remark } from "../../schema/builders";

export default remark({
  label: "rem:periodic-table-demand",
  interprets: "prop:demand-stability",
  title:
    "The valley of stability is the demand-minimizing locus in $(Z, N)$-space",
  lean: {
    ref: "qou:QOU.PeriodicTableDemand.PeriodicTableDemand",
    validation: "not_checked",
  },
  tags: [
    "periodic-table",
    "valley-of-stability",
    "demand",
    "magic-numbers",
    "conjecture",
    "nuclear-physics",
  ],
  uses: [
    "prop:demand-stability",
    "meqou-geometry-and-mass:prop:nuclear-groebner-reduction",
    "meqou-geometry-and-mass:prop:nuclear-chamber-groebner-basis",
    "meqou-geometry-and-mass:def:lp-confined",
  ],
});
