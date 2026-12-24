import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Errata",
  label: "chap:errata",
  sections: [
    section({
      title: "List of errata",
      label: "sec:errata-list",
      blocks: ["errata-list"],
    }),
    section({
      title: "Formalised errata",
      label: "sec:errata-formalised",
      blocks: ["erratum-e3-1-lean", "erratum-e4-1-lean", "erratum-e4-2-lean", "erratum-e5-2-lean", "erratum-e5-3-lean", "erratum-e5-4-lean"],
    }),
  ],
});
