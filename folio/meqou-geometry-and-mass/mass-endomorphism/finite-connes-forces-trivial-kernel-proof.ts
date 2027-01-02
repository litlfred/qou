import { proof } from "../../schema/builders";

export default proof({
  label: "prf:finite-connes-forces-trivial-kernel",
  title: "Proof that a finite Connes distance forces a trivial kernel",
  uses: [
    "cor:finite-connes-forces-trivial-kernel",
    "prop:gram-degeneracy-blocks-connes",
  ],
});
