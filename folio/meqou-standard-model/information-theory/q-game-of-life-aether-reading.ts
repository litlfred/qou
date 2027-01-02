import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-game-of-life-aether-reading",
  interprets: "meqou-geometry-and-mass:prop:q-game-of-life",
  title: "The $q$-Game of Life on the brane",
  uses: [
    "meqou-geometry-and-mass:prop:q-game-of-life",
    "meqou-geometry-and-mass:prop:toffoli-lp-stability",
    "meqou-foundations:def:information-speed-of-light",
  ],
  tags: ["q-GoL", "bandwidth", "brane", "planck-time"],
});
