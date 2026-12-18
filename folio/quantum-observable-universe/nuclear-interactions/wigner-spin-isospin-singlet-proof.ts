import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wigner-spin-isospin-singlet",
  of: "prop:wigner-spin-isospin-singlet",
  title: "Proof of the four-nucleon spin-isospin singlet",
  uses: ["prop:wigner-spin-isospin-singlet"],
  lean: { ref: "qou:QOU.BraidsAndKnots.wigner_spin_isospin_singlet" },
});
