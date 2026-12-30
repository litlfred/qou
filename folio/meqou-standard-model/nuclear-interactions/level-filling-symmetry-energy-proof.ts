import { proof } from "../../schema/builders";

export default proof({
  label: "prf:level-filling-symmetry-energy",
  of: "prop:level-filling-symmetry-energy",
  title: "Proof: Symmetry energy and odd–even term of filled levels",
  uses: ["prop:level-filling-symmetry-energy"],
  lean: { ref: "qou:QOU.Nuclear.LevelFilling.level_filling_every_item" },
});
