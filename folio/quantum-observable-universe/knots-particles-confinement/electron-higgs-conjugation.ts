import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electron-higgs-conjugation",
  title: "The electron word conjugates the Higgs words",
  lean: { ref: "qou:QOU.ParticleSPolyRelations.electron_figEight" },
  uses: ["def:electron-knot", "def:higgs-boson", "def:photon", "prop:lepton-ladder-relation"],
  cites: ["kassel2008"],
  tags: ["electron", "higgs", "figure-eight", "hecke-algebra", "wedderburn"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-04",
      body: "Lean, sorry-free: `QOU.ParticleSPolyRelations.electron_vtx`, `electron_figEight`, `electron_higgs`, `electron_figEight_commutator` (any commutative ring, any $h$), and `QOU.ElectronTwoOneInvolution.electron_sq`, `electron_trace` (the $(2,1)$ block, any field). Following the 2026-11-29 ruling, $4_1$ is read as the Higgs field and $\\sigma_0^8$ as the Higgs boson; these readings are ansätze.",
    },
  ],
});
