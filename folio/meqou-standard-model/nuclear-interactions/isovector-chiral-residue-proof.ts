import { proof } from "../../schema/builders";

export default proof({
  label: "prf:isovector-chiral-residue",
  title: "Proof of the isovector mirror slope from the chiral weight",
  uses: ["prop:isovector-chiral-residue", "prop:mirror-baseline-cancellation", "meqou-foundations:prop:partition-content-zero-stratified-split"],
});
