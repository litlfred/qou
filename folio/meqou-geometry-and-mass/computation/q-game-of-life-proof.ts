import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-game-of-life",
  title: "Proof of the properties of the $q$-Game of Life",
  uses: [
    "prop:q-game-of-life",
    "prop:toffoli-circuits-reversible-functions",
    "prop:toffoli-hadamard-universality",
    "prop:flip-amplitude-and-part",
  ],
  cites: [
    "squier1984",
    "shi2002",
    "aharonov2003",
  ],
});
