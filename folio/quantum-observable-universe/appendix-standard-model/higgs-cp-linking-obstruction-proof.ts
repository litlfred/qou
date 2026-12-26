import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-cp-linking-obstruction",
  of: "prop:higgs-cp-linking-obstruction",
  title: "Proof of the mirror negates the linking number, so every T(2,n) carrier and the electron fail P and CP, while the belted word is conjugate to its mirror",
  lean: { ref: "qou:QOU.StandardModel.HiggsCPSymmetryTypes.belted_conj_mirror_artin" },
  uses: ["prop:higgs-cp-linking-obstruction"],
});
