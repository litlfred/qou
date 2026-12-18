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
    "quantum-observable-universe:rem:aether-gm-torsion",
    "quantum-observable-universe:def:reeb-bundle",
    "quantum-observable-universe:prop:q-syracuse-lift",
    "quantum-observable-universe:prop:balanced-holonomy-exclusion",
    "quantum-observable-universe:conj:qou-obstruction-reduction",
  ],
  cites: [
    "collatz1937",
    "lagarias2010",
    "aaronsonwigderson2009",
    "grochow2017",
    "razborovrudich1997",
  ],
  tags: ["collatz", "laurent-polynomial", "syracuse", "conjecture"],
});
