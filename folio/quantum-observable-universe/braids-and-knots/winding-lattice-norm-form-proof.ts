import { proof } from "../../schema/builders";

export default proof({
  label: "prf:winding-lattice-norm-form",
  of: "prop:winding-lattice-norm-form",
  title: "Proof of the norm-form identity and the unit norms",
  uses: ["prop:winding-lattice-norm-form"],
  lean: { ref: "qou:QOU.QBeta.WindingLatticeNormForm.winding_lorentz_form" },
});
