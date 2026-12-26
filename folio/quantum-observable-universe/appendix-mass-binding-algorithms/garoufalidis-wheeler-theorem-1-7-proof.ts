import { proof } from "../../schema/builders";

export default proof({
  label: "prf:garoufalidis-wheeler-theorem-1-7",
  title: "Proof: Garoufalidis–Wheeler Theorem 1.7 for the figure-eight module",
  uses: [
    "prop:garoufalidis-wheeler-theorem-1-7",
    "prop:garoufalidis-wheeler-modularity-on-generators",
  ],
});
