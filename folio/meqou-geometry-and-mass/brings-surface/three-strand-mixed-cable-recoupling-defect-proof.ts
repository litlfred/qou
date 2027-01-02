import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-strand-mixed-cable-recoupling-defect",
  title: "Proof of prop:three-strand-mixed-cable-recoupling-defect",
  proves: "prop:three-strand-mixed-cable-recoupling-defect",
  tags: ["temperley-lieb", "recoupling", "three-strand", "multiplicativity-defect"],
  lean: { ref: "qou:QOU.StandardModel.N18Recoupling.mixed_cable_every_item", validation: "leanok" },
  uses: ["prop:three-strand-mixed-cable-recoupling-defect"],
});
