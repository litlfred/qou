import { definition } from "../../schema/builders";

export default definition({
  label: "def:helion",
  title: "Helion",
  tags: ["helion", "nucleus", "borromean"],
  defines: ["helion"],
  lean: { ref: "qou:QOU.StandardModel.Particles.helion", validation: "not_checked" },
  uses: ["def:deuteron"],
});
