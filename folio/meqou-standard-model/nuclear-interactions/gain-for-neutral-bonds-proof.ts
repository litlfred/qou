import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gain-for-neutral-bonds",
  of: "prop:gain-for-neutral-bonds",
  title: "Counting each bond from both ends",
  lean: { ref: "qou:QOU.Nuclear.BondPairsStrands.one_bond_each" },
  uses: ["prop:gain-for-neutral-bonds"],
});
