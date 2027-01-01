import { prose } from "../../schema/builders";

export default prose({
  label: "prose:toffoli-automata-reeb-turing-intro",
  uses: [
    "prop:toffoli-lp-stability",
    "prop:flip-amplitude-and-part",
    "prop:toffoli-circuits-reversible-functions",
    "prop:q-game-of-life",
    "meqou-geometry-and-mass:prop:reeb-turing-completeness-classical",
  ],
});
