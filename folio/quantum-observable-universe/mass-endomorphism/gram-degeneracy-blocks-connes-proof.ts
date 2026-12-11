import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gram-degeneracy-blocks-connes",
  title: "Proof that a Lipschitz seminorm with a separating kernel has no finite Connes supremum",
  uses: [
    "prop:gram-degeneracy-blocks-connes",
    "prop:markov-gram-star-positive",
    "cor:finite-connes-forces-trivial-kernel",
  ],
  cites: ["rieffel1999"],
});
