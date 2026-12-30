import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-game-of-life",
  title: "Proof of the quantum Game of Life (q-GoL) as a Toffoli-defined aether automaton",
  uses: [
    "prop:q-game-of-life",
    "prop:toffoli-circuits-reversible-functions",
    "meqou-geometry-and-mass:prop:toffoli-hadamard-universality",
    "prop:flip-amplitude-and-part",
  ],
  cites: [
    "squier1984",
    "shi2002",
    "aharonov2003",
  ],
  lean: { ref: "qou:QOU.Information.GameOfLife.q_game_of_life_every_item" },
});
