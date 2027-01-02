import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-collatz",
  title: "The $q$-Collatz conjecture on domain-stable Laurent polynomials",
  tracking: ["qcz7"],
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
    "lagarias1985",
  ],
  tags: ["collatz", "laurent-polynomial", "syracuse", "conjecture"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-02",
      body: "Added the equivalent form (parity sequences, x = 1 + q) by owner card tap 2027-01-02 22:05:10Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMHZ83tibsKM3FtoTq5bQKMu, option 'Yes, all ten, four PRs'. The statement is unchanged and stays open. Search script: project files ten-stalled-conjectures-2027-01-02/qc.py.",
    },
  ],
});
