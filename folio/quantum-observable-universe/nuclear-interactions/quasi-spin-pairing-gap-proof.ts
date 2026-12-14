import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quasi-spin-pairing-gap",
  title: "Proof that the odd–even pairing gap is $G\\Omega/2$ at every filling",
  uses: ["prop:quasi-spin-pairing-gap", "lem:quasi-spin-seniority-energy"],
  lean: {
    ref: "qou:QOU.Nuclear.QuasiSpinSeniorityStaggering.quasi_spin_pairing_gap_package",
  },
});
