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
    "meqou-foundations:prop:q-affine-syracuse-lift",
    "meqou-foundations:prop:q-affine-balanced-holonomy",
    "meqou-geometry-and-mass:conj:qou-obstruction-reduction",
  ],
  cites: [
    "collatz1937",
    "lagarias2010",
  ],
  tags: ["collatz", "laurent-polynomial", "syracuse", "conjecture"],
});
