import { definition } from "../../schema/builders";

export default definition({
  label: "def:antimuon",
  title: "Antimuon",
  tags: ["antimuon", "antiparticle", "lepton", "torus-link", "braid-word"],
  defines: ["antimuon"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.antimuonWord", validation: "not_checked" },
  uses: ["def:antiparticle", "def:muon", "def:antiparticle-mass-readout"],
});
