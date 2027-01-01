import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-collatz",
  title: "The $q$-Collatz conjecture on domain-stable Laurent polynomials",
  tracking: ["qou-4atn", "qou-btil", "qou-4ocd"],
  lean: {
    ref: "qou:QOU.Observations.collatz_syracuse_lift",
    validation: "not_checked",
  },
  uses: [
    "sec:collatz-intro",
    "rem:collatz-substrate-and-kummer-clearance",
    "meqou-geometry-and-mass:rem:aether-gm-torsion",
    "meqou-foundations:def:reeb-bundle",
    "meqou-annexes:prop:q-syracuse-lift",
    "meqou-annexes:prop:balanced-holonomy-exclusion",
    "meqou-geometry-and-mass:prop:qou-obstruction-reduction",
  ],
  cites: [
    "collatz1937",
    "lagarias2010",
  ],
  tags: ["collatz", "laurent-polynomial", "syracuse", "conjecture"],
});
