import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:q-game-of-life",
  label: "rem:q-game-of-life-interpretation",
  title: "Deterministic cellular-automaton models of Peña et al. and 't Hooft",
  uses: ["meqou-geometry-and-mass:prop:q-game-of-life", "meqou-geometry-and-mass:prop:flip-amplitude-and-part"],
  cites: ["pena2022", "thooft2016"],
});
