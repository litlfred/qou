import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Introduction",
  label: "chap:fl-introduction",
  sections: [
    section({
      title: "Introduction",
      label: "sec:fl-introduction",
      blocks: ["fl-introduction", "fl-acknowledgements"],
    }),
  ],
});
