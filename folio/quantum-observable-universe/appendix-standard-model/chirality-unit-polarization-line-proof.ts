import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chirality-unit-polarization-line",
  of: "prop:chirality-unit-polarization-line",
  title: "Proof that choosing the chirality unit is choosing the left-handed polarization line",
  uses: ["prop:chirality-unit-polarization-line"],
  lean: { ref: "qou:QOU.Tetraplectic.hopf_eigen_line" },
});
