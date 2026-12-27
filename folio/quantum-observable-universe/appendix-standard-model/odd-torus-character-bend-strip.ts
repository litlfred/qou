import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:odd-torus-character-bend-strip",
  title: "The characters of three odd torus knots bend by less than 25/21",
  lean: { ref: "qou:QOU.EightfoldWay.TauHeckeChainHiggsT28LevelAndPhaseInvariance.h2_lepton_character_bend_lt_25_over_21" },
  proofs: ["prf:odd-torus-character-bend-strip"],
  uses: ["prose:sm-params-lepton-masses"],
  cites: ["codata2022"],
  tags: ["standard-model", "lepton", "hecke-algebra", "character", "mass-ratio", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 9). Covers the character part of Section 1 of TauHeckeChainHiggsT28LevelAndPhaseInvariance. Sorry-free; CommRing, strictly ordered where a sign is claimed." },
  ],
});
