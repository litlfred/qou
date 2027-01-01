import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-triplet-quadratic-extension",
  of: "prop:weak-triplet-quadratic-extension",
  title: "Proof of the weak triplet on the quadratic extension",
  uses: [
    "prop:weak-triplet-quadratic-extension",
    "meqou-foundations:prop:adjoint-triplet-quadratic-extension",
  ],
});
