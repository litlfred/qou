import { definition } from "../../schema/builders";

export default definition({
  label: "def:deuteron",
  title: "Deuteron",
  tags: ["deuteron", "nucleus", "borromean"],
  defines: ["deuteron"],
  lean: { ref: "qou:QOU.StandardModel.Particles.deuteron", validation: "not_checked" },
  uses: ["def:categorical-proton", "def:categorical-neutron"],
});
