import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Errata",
  label: "chap:errata",
  sections: [
    section({
      title: "List of errata",
      label: "sec:errata-list",
      blocks: [
        "errata-list",
      ],
    }),
  ],
});
