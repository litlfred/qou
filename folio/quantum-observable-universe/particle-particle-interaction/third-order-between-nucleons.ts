import { remark } from "../../schema/builders";

export default remark({
  label: "rem:third-order-between-nucleons",
  title: "Colourless nucleons feel each other in third order",
  interprets: "prop:two-nucleon-readings",
  uses: ["prop:two-nucleon-readings", "lem:commutator-second-order"],
  tags: ["nucleon-bond", "reading"],
});
