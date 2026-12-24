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
    section({
      title: "Formalised errata",
      label: "sec:errata-formalised",
      blocks: [
        "erratum-e2-6-lean",
        "erratum-e2-7-lean",
        "erratum-e4-2-lean",
        "erratum-e5-9-lean",
        "erratum-e6-8-lean",
        "erratum-e6-18-lean",
        "erratum-e6-28-lean",
        "erratum-e6-29-lean",
        "erratum-e6-30-lean",
      ],
    }),
  ],
});
