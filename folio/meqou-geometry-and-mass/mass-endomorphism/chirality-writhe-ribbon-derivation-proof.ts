import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chirality-writhe-ribbon-derivation",
  title: "Proof of the first-order writhe expansion of the ribbon-framed chirality factor",
  uses: [
    "prop:chirality-writhe-ribbon-derivation",
    "meqou-foundations:thm:jones-markov-trace",
  ],
  cites: ["mathas1999", "kassel1995", "jones1987"],
});
