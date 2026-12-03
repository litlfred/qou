import { definition } from "../../schema/builders";

export default definition({
  label: "def:antiparticle",
  title: "Antiparticle",
  tags: ["antiparticle", "crossing-reversal", "chirality"],
  defines: ["antiparticle"],
  lean: { ref: "qou:QOU.StandardModel.Particles.antiparticle", validation: "not_checked" },
  uses: ["def:positron-knot"],
});
