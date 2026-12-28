import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-candidates-fail-self-conjugacy-tests",
  title: "Neither Higgs candidate word passes both the two component test and the zero linking sum test, and even two strand torus words change linking sum under the mirror",
  lean: { ref: "qou:QOU.StandardModel.HiggsSelfConjugacyTest.no_torus_or_fig8_passes_both" },
  uses: ["def:antiparticle"],
  tags: ["higgs", "self-conjugate", "linking-number", "no-go"],
  proofs: ["prf:higgs-candidates-fail-self-conjugacy-tests"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HiggsSelfConjugacyTest. Words and permutations; also covers HiggsCPSymmetryTypes. Sorry-free, no measured value." },
  ],
});
