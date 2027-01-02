import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Open Questions on Nuclei",
  label: "chap:nuclear-questions",
  sections: [
    section({
      title: "Strand counts that do not split",
      label: "sec:algebraic-primality",
      blocks: [
        "nuclear-questions-intro",
        "algebraic-primality",
        "algebraic-primality-remark",
        "n-equals-1-vacuous-magic",
        "n-equals-1-vacuous-magic-proof",
      ],
    }),
    section({
      title: "A phase for beta decay",
      label: "sec:beta-decay-phase",
      blocks: [
        "beta-decay-phase-intro",
        "q-beta-cos-resummation",
        "q-beta-cos-resummation-proof",
        "q-beta-eigenphase-hecke-obstruction",
        "q-beta-eigenphase-hecke-obstruction-proof",
        "three-strands-turn-by-every-angle",
        "three-strands-turn-by-every-angle-proof",
        "q-beta-transfer-eigenphase",
      ],
    }),
  ],
});
