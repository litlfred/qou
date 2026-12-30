import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-row-content-spin-casimir",
  of: "prop:two-row-content-spin-casimir",
  title: "Proof: The content sum of a two-row shape is the quantum Casimir of the paired spin module",
  uses: ["prop:two-row-content-spin-casimir"],
  lean: { ref: "qou:QOU.Nuclear.TwoRowSpinDuality.two_row_spin_every_item" },
});
