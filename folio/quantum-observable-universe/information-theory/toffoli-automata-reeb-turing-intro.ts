import { prose } from "../../schema/builders";

export default prose({
  label: "prose:toffoli-automata-reeb-turing-intro",
  uses: [
    "prop:toffoli-lp-stability",
    "prop:toffoli-circuits-reversible-functions",
    "prop:q-game-of-life",
    "prop:reeb-turing-completeness-classical",
  ],
});
