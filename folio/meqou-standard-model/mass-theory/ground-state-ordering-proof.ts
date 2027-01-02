import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ground-state-ordering",
  title: "Proof that the interleaved ordering does not minimise the dilogarithm volume",
  uses: [
    "prop:ground-state-ordering",
    "prop:beta-decay-transfer-matrix",
    "def:typed-crossing-operator",
    "meqou-foundations:thm:jones-markov-trace",
  ],
});
