import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lepton-layers-on-bring-handle",
  title: "The lepton layers read on a handle of Bring's surface",
  tags: ["electron", "muon", "tau", "punctured-torus-bundle", "brings-surface", "reading"],
  interprets: "prop:lepton-connector-monodromy",
  uses: [
    "prop:lepton-connector-monodromy",
    "meqou-foundations:def:brings-surface",
    "meqou-geometry-and-mass:rem:bring-systole-torus-skein",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Bean qou-brv0. Text shown to the owner and approved on a card, 2027-01-01, verbatim: \"A Approve (Recommended)\". Owner, 2027-01-01, coordinator session, verbatim: \"A draft the handle remark as a reading.\" (option A: a remark marked as a reading, no new definition, text shown first). That the surface contains an embedded torus with one hole, spanned by two simple loops that cross once, is proved in Lean on the pentagon map (PR #22486, QOU/BringsSurface/BringEmbeddedHandle.lean); the word of the loop is the element of smallest trace 2+5phi. That these loops are the two shortest geodesics rests on the cited identification of the surface group and on trace-to-length; given that, shortest geodesics are simple and two of them cross at most once (classical), which agrees with the floating-point count (beans/notes/qou-brv0-systole-handle.js: 36 of 120 images cross once). The layering and the traces are those of prop:lepton-connector-monodromy." },
  ],
});
