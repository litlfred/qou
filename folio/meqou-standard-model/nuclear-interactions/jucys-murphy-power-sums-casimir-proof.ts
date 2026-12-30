import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jucys-murphy-power-sums-casimir",
  of: "prop:jucys-murphy-power-sums-casimir",
  title: "Proof: Power sums of the Jucys–Murphy eigenvalues and the isospin Casimir",
  uses: ["prop:jucys-murphy-power-sums-casimir"],
  lean: { ref: "qou:QOU.Nuclear.SpectralDualityTransfer.jucys_murphy_power_sums_every_item" },
});
