import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:q-game-of-life",
  label: "rem:q-game-of-life-interpretation",
  title: "Deterministic cellular-automaton models of Peña et al. and 't Hooft",
  uses: ["prop:q-game-of-life", "prop:flip-amplitude-and-part"],
  cites: ["pena2022", "thooft2016"],
});
