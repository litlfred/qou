import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tau-t26-koide-ladder",
  title: "For the ruled tau word the two lepton ladder steps share the factor q to the 6 minus 1, and the doublet part vanishes at q = 1",
  lean: { ref: "qou:QOU.StandardModel.T26.KoideSkein.tau6_skein_steps_and_singlet_collapse" },
  uses: ["def:mass-identity", "prop:koide-fibre-generation-weight"],
  tags: ["koide", "tau-lepton", "lepton-ladder", "torus-knot"],
  proofs: ["prf:tau-t26-koide-ladder"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers T26KoideSkein (namespace QOU.StandardModel.T26.KoideSkein; the T(2,6) analogue of the C0 section of KoideSingletDoubletEquipartition). Commutative ring. Only the tau mass is computed from the mass identity here; the cleared electron and muon masses are the module definitions. Sorry-free, no measured value." },
  ],
});
