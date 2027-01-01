import { definition } from "../../schema/builders";

export default definition({
  label: "def:w-boson",
  title: "W boson",
  tags: ["w-boson", "boson", "torus-link", "braid-word", "charged-current"],
  defines: ["w-boson"],
  lean: { ref: "qou:QOU.StandardModel.WeakTripletVertex.vertex", validation: "not_checked" },
  uses: ["meqou-foundations:prop:adjoint-triplet-two-strand-vertex", "def:nuclear-isospin", "def:antiparticle", "ident:electroweak-higgs-torus-link-triplet"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 ~14:00Z (relayed by swarm manager #2), verbatim \"A Approve (Recommended)\" (\"Lands on a green check, with the text shown in the chat. No number moves.\"), bean qou-brv4: on a left-handed quark the vertex acts on F through ι of def:nuclear-isospin. It does not say that ι commutes with crossings, and uniqueness of the vertex on F is not claimed." },
  ],
});
