import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-game-of-life",
  title: "Proof of the quantum Game of Life (q-GoL) as a Toffoli-defined aether automaton",
  uses: [
    "prop:q-game-of-life",
    "prop:toffoli-circuits-reversible-functions",
    "prop:toffoli-hadamard-universality",
    "rem:toffoli-q-and",
  ],
  cites: [
    "squier1984",
    "shi2002",
    "aharonov2003",
  ],
});
