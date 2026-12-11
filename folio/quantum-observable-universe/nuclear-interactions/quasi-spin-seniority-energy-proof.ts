import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quasi-spin-seniority-energy",
  title: "Proof of Racah's seniority energy from the quasi-spin relations",
  uses: ["lem:quasi-spin-seniority-energy"],
  lean: {
    ref: "qou:QOU.Nuclear.QuasiSpinSeniorityStaggering.pairing_eigen",
  },
});
