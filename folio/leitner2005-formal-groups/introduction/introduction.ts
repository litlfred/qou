import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Introduction",
  label: "chap:introduction",
  sections: [
    section({
      title: "The setting",
      label: "sec:intro-setting",
      blocks: [
        "intro-setting",
        "intro-one-geometric",
        "main-equivalence",
        "main-equivalence-proof",
        "intro-coordinates",
      ],
    }),
    section({
      title: "The algebraic structures",
      label: "sec:intro-algebra",
      blocks: [
        "abelian-p-lie",
        "intro-distributions",
        "intro-skewed-bracket",
        "intro-strong-multiplicativity",
      ],
    }),
  ],
});
