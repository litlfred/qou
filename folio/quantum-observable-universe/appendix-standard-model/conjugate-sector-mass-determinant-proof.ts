import { proof } from "../../schema/builders";

export default proof({
  label: "prf:conjugate-sector-mass-determinant",
  of: "prop:conjugate-sector-mass-determinant",
  title: "Proof of on every three-strand braid the sector masses of opposite weight differ by a power of q, so the conjugate-sector mass determinants have nonnegative product",
  lean: { ref: "qou:QOU.StandardModel.ConjugateSectorMass.sect_one" },
  uses: ["prop:conjugate-sector-mass-determinant"],
});
