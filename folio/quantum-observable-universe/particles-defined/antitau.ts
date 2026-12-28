import { definition } from "../../schema/builders";

export default definition({
  label: "def:antitau",
  title: "Antitau",
  tags: ["antitau", "antiparticle", "lepton", "torus-link", "braid-word"],
  defines: ["antitau"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.antitauWord", validation: "not_checked" },
  uses: ["def:antiparticle", "def:tau-lepton", "def:antiparticle-mass-readout"],
});
