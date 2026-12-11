import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-game-of-life",
  title: "Proof of the quantum Game of Life (q-GoL) as a Toffoli-defined aether automaton",
  uses: ["prop:q-game-of-life", "prop:toffoli-hadamard-universality", "rem:toffoli-q-and"],
  cites: [
    "squier1984",
    "bennett1973",
    "toffoli1980",
    "fredkin1982",
    "shi2002",
    "aharonov2003",
  ],
  lean: { ref: "qou:QOU.Information.qGameOfLife_reversible_and_well_defined" },
});
