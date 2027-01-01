import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sl4-fundamental-quartet-zero-weight-closure",
  renamedFrom: ["prop:quartet-singlet-closure"],
  title: "Zero-weight subset closure and $\\mu_4$-centre obstruction for four-weight fundamental quartets",
  lean: {
    ref: "qou:QOU.Nuclear.QuartetSingletClosure.closes_iff_complete_quartet"
  },
  uses: ["meqou-foundations:cor:vacuum-ring"],
  proofs: ["prf:sl4-fundamental-quartet-zero-weight-closure"],
  tags: ["quartet-closure", "weight-sum", "centre-action", "vacuum-ring"],
});
