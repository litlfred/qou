import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:smearing-simplicial-volume",
  title: "Smearing bounds the simplicial seminorm of a top class from above",
  lean: {
    ref: "qou:MathlibExt.Smearing.Straight.mul_gromovNorm_le",
  },
  uses: [],
  proofs: ["prf:smearing-simplicial-volume"],
  cites: ["thurston1978", "gromov1982"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "The construction of the smeared cycle (weights of tuples, finiteness, cycle condition, total weight) is formalised over any commutative ring, for any additive function on subsets of $G$ that is invariant under both translations (`MathlibExt/Smearing/Smear`). Only the comparison of norms uses real numbers. That a unimodular Haar measure exists on $\\mathrm{SL}_2(\\mathbb{C})$ is `isMulRightInvariant_SL2`.",
    },
  ],
  tags: ["simplicial-volume", "smearing", "haar-measure", "bounded-cohomology"],
});
