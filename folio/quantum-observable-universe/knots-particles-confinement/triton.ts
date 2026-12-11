import { definition } from "../../schema/builders";

export default definition({
  label: "def:triton",
  title: "Triton",
  tags: ["triton", "nucleus", "borromean"],
  defines: ["triton"],
  lean: { ref: "qou:QOU.StandardModel.Particles.triton", validation: "not_checked" },
  uses: ["def:deuteron"],
});
