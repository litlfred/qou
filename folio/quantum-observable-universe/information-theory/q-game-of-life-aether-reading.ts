import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-game-of-life-aether-reading",
  interprets: "prop:q-game-of-life",
  title: "The $q$-Game of Life on the brane",
  uses: [
    "prop:q-game-of-life",
    "prop:toffoli-lp-stability",
    "def:information-speed-of-light",
  ],
  tags: ["q-GoL", "bandwidth", "brane", "planck-time"],
});
