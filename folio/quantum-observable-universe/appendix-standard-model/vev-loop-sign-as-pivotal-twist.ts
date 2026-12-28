import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vev-loop-sign-as-pivotal-twist",
  title: "Twisting the pivotal element of the doublet by minus one gives the antisymmetric loop value with hypercharge invariance, flips every odd strand trace, and cannot separate the Higgs from the quark strand",
  lean: { ref: "qou:QOU.StandardModel.VevPivotalTwist.twisted_loop_eq_eps" },
  uses: ["prop:doublet-loop-two-closures"],
  tags: ["vev", "pivotal", "twist", "hypercharge"],
  proofs: ["prf:vev-loop-sign-as-pivotal-twist"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers VevPivotalTwist. Any commutative ring with q q^{-1} = 1. Sorry-free, no measured value." },
  ],
});
