import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Interactions on the Exceptional Divisor",
  label: "chap:exceptional-divisor-framing",
  sections: [
    section({
      title: "Vertex operators and the exceptional divisor",
      label: "sec:exceptional-divisor-framing",
      blocks: [
        "exceptional-divisor-framing-intro",
        "vertex-is-exceptional-divisor",
        "vertex-localisation-model-scope",
      ],
    }),
  ],
});
