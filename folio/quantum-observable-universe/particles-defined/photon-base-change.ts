import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-base-change",
  title: "The photon is natural in the algebra and the ring, with universal colour weights",
  lean: { ref: "qou:QOU.Photon.photon_baseChange" },
  uses: ["def:photon"],
  tags: ["photon", "base-change", "universal-property"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers PhotonBase.  Sorry-free." },
  ],
});
