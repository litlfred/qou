import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes-knot-eigenbasis",
  title: "Proof of knot eigenbasis completeness for a Descartes universe",
  uses: [
    "cor:descartes-knot-eigenbasis",
    "prop:knot-eigenbasis-complete",
    "cor:descartes-braid-structure",
    "thm:jones-markov-trace",
  ],
});
