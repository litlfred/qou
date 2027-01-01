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
    { kind: "status", date: "2027-01-01", body: "Bean qou-brv0. Text shown to the owner and approved on a card, 2027-01-01, verbatim: \"A Approve (Recommended)\". Owner, 2027-01-01, coordinator session, verbatim: \"A draft the handle remark as a reading.\" (option A: a remark marked as a reading, no new definition, text shown first). That the two geodesics are simple and cross once, so that the torus is embedded, is a floating-point count (beans/notes/qou-brv0-systole-handle.js on the beans branch: the shortest geodesic has no self-crossing and 36 of its 120 images under S_5 cross it once); a Lean proof is in progress. The layering and the traces are those of prop:lepton-connector-monodromy." },
  ],
});
