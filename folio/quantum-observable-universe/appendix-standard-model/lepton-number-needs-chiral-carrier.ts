import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lepton-number-needs-chiral-carrier",
  title: "Lepton number cannot live on an amphichiral carrier",
  lean: { ref: "qou:QOU.StandardModel.mirror_must_move_the_carrier" },
  uses: ["rem:lepton-number-categorical-properties", "prop:lepton-number-from-quark-blindness"],
  tags: ["appendix", "standard-model", "lepton-number", "chirality", "mirror"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers LeptonNumberCarrierChirality. Abstract statement about an involution; the carrier table it discusses uses an older electron carrier. Sorry-free." },
  ],
});
