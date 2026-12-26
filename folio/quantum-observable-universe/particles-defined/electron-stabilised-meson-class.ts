import { remark } from "../../schema/builders";

export default remark({
  label: "rem:electron-stabilised-meson-class",
  title: "The electron word is conjugate to the stabilised meson, but not to its mirror",
  lean: { ref: "qou:QOU.StandardModel.PhotonVertexConjugacyGauge.electron_isConj_stabilised_meson" },
  uses: ["prop:photon-vertex-class", "prop:photon-vertex-minimal-neutral"],
  cites: ["kassel2008"],
  tags: ["electron", "meson", "braid-group", "conjugacy"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers PhotonVertexConjugacyGauge (named choices N1, N2, N26). Any group with the braid relation. Sorry-free." },
  ],
});
