import { proof } from "../../schema/builders";

export default proof({
  label: "prf:positive-full-twist-braid-minimality",
  title: "Proof of prop:positive-full-twist-braid-minimality",
  proves: "prop:positive-full-twist-braid-minimality",
  uses: ["prop:positive-full-twist-braid-minimality", "def:polygonal-link-type", "prop:markov-theorem"],
  cites: ["franks1987", "morton1986", "freyd-etal1985", "przytycki-traczyk1987"],
  tags: ["braid-index", "crossing-number", "full-twist", "skein-relation", "torus-links"],
});
