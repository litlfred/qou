import { chapter, section } from "../../schema/builders";

export default chapter({
  tabLabel: "I",
  title: "Introduction",
  label: "chap:plk-intro",
  sections: [
    section({
      title: "Scope",
      label: "sec:plk-scope",
      blocks: [
        "plk-intro",
      ],
    }),
  ],
});
