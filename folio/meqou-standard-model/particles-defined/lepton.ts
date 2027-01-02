import { definition } from "../../schema/builders";

export default definition({
  label: "def:lepton",
  title: "Lepton",
  tags: ["lepton", "braid-word", "generation"],
  defines: ["lepton"],
  lean: { ref: "qou:QOU.StandardModel.Particles.Lepton", validation: "not_checked" },
  uses: ["def:electron-knot", "def:muon", "def:tau-lepton", "def:neutrino-knot", "def:antiparticle"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"On V, charge kept apart (Recommended)\": the writhe, linking number and winding of a lepton word are counted on V." },
  ],
});
