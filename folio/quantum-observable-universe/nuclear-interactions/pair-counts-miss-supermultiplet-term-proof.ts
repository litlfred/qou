import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-counts-miss-supermultiplet-term",
  of: "prop:pair-counts-miss-supermultiplet-term",
  title: "Proof: An energy that counts like and unlike pairs cannot give the linear term of the Wigner supermultiplet energy",
  uses: ["prop:pair-counts-miss-supermultiplet-term"],
  lean: { ref: "qou:QOU.Nuclear.PairClassEnergyRing.pairClass_not_su4_even" },
});
