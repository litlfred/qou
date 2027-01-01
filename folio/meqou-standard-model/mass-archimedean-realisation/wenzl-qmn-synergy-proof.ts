import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wenzl-qmn-synergy",
  title: "Proof of the character expansion of $\\mathrm{tr}_M(T_w)$ behind the Wenzl-bridge and q-Murnaghan-Nakayama evaluation",
  uses: [
    "prop:wenzl-qmn-synergy",
    "meqou-foundations:prop:wenzl-markov-trace-weights",
    "meqou-geometry-and-mass:prop:wenzl-level-two-markov-weight-formula",
  ],
  cites: ["wenzl1988", "ram1991"],
});
