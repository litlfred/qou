import { definition } from "../../schema/builders";

export default definition({
  label: "def:collatz-contact-boundary",
  title: "Orbit $[2]_q$-contact average and heuristic contact locus",
  lean: {
    ref: "qou:QOU.Core.collatz_contact_boundary",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:thm:q-affine-convergence",
    "meqou-foundations:def:skein-two-q-adic-valuation",
  ],
  tags: ["collatz", "contact-boundary", "valuation", "orbit-average"],
});
