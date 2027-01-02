import { prose } from "../../schema/builders";

export default prose({
  label: "prose:toffoli-automata-reeb-turing-intro",
  uses: [
    "meqou-geometry-and-mass:prop:toffoli-lp-stability",
    "meqou-geometry-and-mass:prop:flip-amplitude-and-part",
    "meqou-geometry-and-mass:prop:toffoli-circuits-reversible-functions",
    "meqou-geometry-and-mass:prop:q-game-of-life",
    "meqou-geometry-and-mass:prop:reeb-turing-completeness-classical",
  ],
});
