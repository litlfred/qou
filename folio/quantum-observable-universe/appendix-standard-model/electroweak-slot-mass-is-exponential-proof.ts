import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electroweak-slot-mass-is-exponential",
  of: "prop:electroweak-slot-mass-is-exponential",
  title: "Proof of the electroweak slot polynomial obeys a three-term recurrence and is a Laurent monomial pair in q, so slot masses grow exponentially in the slot index",
  lean: { ref: "qou:QOU.StandardModel.WZMassLaurent.twoP_rec" },
  uses: ["prop:electroweak-slot-mass-is-exponential"],
});
