import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-rank-from-z16-anomaly",
  title: "Five is the least chiral strand count free of the Z/16 anomaly, so colour has rank three",
  lean: { ref: "qou:QOU.StandardModel.ColourRankZ16Chirality.isLeast_five" },
  uses: ["prop:odd-strands-force-chirality", "prop:transcription-fibre-rank-two", "prop:weyl-fermion-count-mod-sixteen"],
  tags: ["appendix", "standard-model", "colour", "anomaly", "z16", "named-choice"],
  proofs: ["prf:colour-rank-from-z16-anomaly"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers ColourRankZ16Chirality (named choices N34, N35). Integer arithmetic. That a Weyl fermion of Z/4 charge 1 generates the Z/16 anomaly group of Spin x_{Z/2} Z/4 is cited (Garcia-Etxebarria-Montero, JHEP 08 (2019) 003; Hsieh arXiv:1808.02881), not formalised. Minimality of n is the remaining input. Sorry-free." },
  ],
});
