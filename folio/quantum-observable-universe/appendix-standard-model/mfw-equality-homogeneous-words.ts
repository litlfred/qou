import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mfw-equality-homogeneous-words",
  title: "For a homogeneous braid word the top z-coefficient of a Markov trace on a Hecke tower is Cromwell's product of column factors",
  lean: { ref: "qou:QOU.StandardModel.MFWBraidedTraceDegree.homogeneous_top" },
  uses: ["prop:markov-trace-keeps-both-channels"],
  cites: ["cromwell1989", "morton1986", "franks1987"],
  tags: ["morton-franks-williams", "markov-trace", "homogeneous-braid", "hecke-algebra"],
  proofs: ["prf:mfw-equality-homogeneous-words"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers MFWHomogeneousColumns (namespace MFWBraidedTraceDegree). Commutative ring, filtered, with a leading-coefficient map to any commutative ring. . Sorry-free, no measured value." },
  ],
});
