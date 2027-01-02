import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-mixing-bidoublet",
  title: "Proof of the $W$ and $Z$ masses on the Higgs bidoublet",
  uses: ["prop:weak-mixing-bidoublet", "meqou-foundations:prop:adjoint-triplet-two-strand-vertex"],
});
