import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-triplet-vertex",
  of: "prop:weak-triplet-vertex",
  title: "Proof that the weak triplet has one vertex with a strand",
  uses: [
    "prop:weak-triplet-vertex",
    "meqou-foundations:prop:adjoint-triplet-two-strand-vertex",
  ],
});
