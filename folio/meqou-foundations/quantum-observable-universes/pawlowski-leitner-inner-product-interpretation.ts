import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pawlowski-leitner-inner-product-interpretation",
  title: "Physical reading of the intertwiner inner product",
  interprets: "prop:pawlowski-leitner-inner-product",
  uses: [
    "prop:pawlowski-leitner-inner-product",
    "prop:pawlowski-leitner-basis",
  ],
  tags: ["inner-product", "intertwiner", "pawlowski-leitner", "interpretation"],
});
