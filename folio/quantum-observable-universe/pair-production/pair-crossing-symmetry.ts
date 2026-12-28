import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pair-crossing-symmetry",
  title: "Crossing symmetry and the order of two photons",
  interprets: "prop:pair-absorption",
  uses: ["prop:pair-absorption", "prop:pair-carries-product"],
  cites: ["peskin-schroeder1995"],
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
});
