import { definition } from "../../schema/builders";

export default definition({
  label: "def:alpha-particle",
  title: "Alpha particle",
  tags: ["alpha-particle", "nucleus", "borromean"],
  defines: ["alpha-particle"],
  lean: { ref: "qou:QOU.StandardModel.Particles.alphaParticle", validation: "not_checked" },
  uses: ["def:deuteron"],
});
