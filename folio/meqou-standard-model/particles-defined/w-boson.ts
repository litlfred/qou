import { definition } from "../../schema/builders";

export default definition({
  label: "def:w-boson",
  title: "W boson",
  tags: ["w-boson", "boson", "torus-link", "braid-word", "charged-current"],
  defines: ["w-boson"],
  lean: { ref: "qou:QOU.StandardModel.WeakTripletVertex.vertex", validation: "not_checked" },
  uses: ["prop:weak-triplet-vertex", "def:nuclear-isospin", "def:antiparticle", "ident:electroweak-higgs-torus-link-triplet"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Proposed sentence (bean qou-brv4), not yet approved by the owner: on a left-handed quark the vertex acts on F through ι of def:nuclear-isospin. It does not say that ι commutes with crossings, and uniqueness of the vertex on F is not claimed." },
  ],
});
