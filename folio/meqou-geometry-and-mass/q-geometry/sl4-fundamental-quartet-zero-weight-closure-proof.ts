import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sl4-fundamental-quartet-zero-weight-closure",
  title: "Proof of prop:sl4-fundamental-quartet-zero-weight-closure",
  proves: "prop:sl4-fundamental-quartet-zero-weight-closure",
  tags: ["quartet-closure", "weight-sum", "centre-action", "vacuum-ring"],
  lean: { ref: "qou:QOU.Nuclear.QuartetSingletClosure.closes_iff_complete_quartet" },
  uses: ["prop:sl4-fundamental-quartet-zero-weight-closure"],
});
